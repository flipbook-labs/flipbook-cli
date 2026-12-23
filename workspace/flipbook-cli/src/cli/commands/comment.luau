local cli = require("@lpm/batteries@v1.0.1-nightly.20261219/cli")
local fs = require("@std/fs")
local json = require("@std/json")
local process = require("@std/process")

local buttonAssets = require("@root/buttonAssets")
local getPlaceIdByNameAsync = require("@root/requests/getPlaceIdByNameAsync")
local getPublishedFrom = require("@root/getPublishedFrom")
local getUniverseThumbnailAsync = require("@root/requests/getUniverseThumbnailAsync")
local githubRequest = require("@root/requests/githubRequest")
local previewButtons = require("@root/previewButtons")
local storybookPreviewComment = require("@root/storybookPreviewComment")
local types = require("@root/cli/types")

local PR_COMMENT_MARKER = "<!-- flipbook-pr-preview -->"

local title = "comment"
local summary = "Post or update the storybook preview comment on a pull request."

local parser = cli.parser()

parser:add("pr", "option", {
	help = "Pull request number to comment on.",
	required = true,
})
parser:add("universe-id", "option", {
	help = "Universe the preview place lives in.",
	required = true,
})
parser:add("place-name", "option", {
	help = "Name of the deployed preview place. Resolved to a place ID to build the link.",
	required = true,
})
parser:add("launch-data", "option", {
	help = "JSON object to include as launch data in the preview link.",
})
parser:add("comment-template", "option", {
	help = "Optional Markdown template for the preview comment.",
})
parser:add("assets-dir", "option", {
	help = `Folder in the repository that holds the buttons from \`flipbook-cli generate\`. Defaults to {previewButtons.DEFAULT_ASSETS_DIR}.`,
})
parser:add("api-key", "option", {
	help = "Roblox API key (Can also be supplied by the ROBLOX_API_KEY env var)",
})
parser:add("github-token", "option", {
	help = "GitHub token (Can also be supplied by the GITHUB_TOKEN env var)",
})
parser:add("github-repository", "option", {
	help = "owner/repo (Can also be supplied by the GITHUB_REPOSITORY env var)",
})
parser:add("help", "flag", {
	help = "Show this help message",
})

-- Custom templates without a button placeholder skip the button lookup, and
-- its log line about falling back to text links.
local function usesButtons(template: string?): boolean
	return template == nil
		or template:find("{{launchButton}}", 1, true) ~= nil
		or template:find("{{experienceButton}}", 1, true) ~= nil
end

--[[
	Lists the files in the assets folder on the default branch. A 404 means the
	folder isn't there yet, which `findBaseUrl` reports as missing buttons. Any
	other failure, such as a token without contents access, is raised so the log
	names it.
]]
local function listAssetsAsync(repo: string, assetsDir: string, ref: string, githubToken: string): { string }
	local dir = buttonAssets.encodePath(buttonAssets.normalizeDir(assetsDir))
	local ok, entries = pcall(function()
		return githubRequest(
			`https://api.github.com/repos/{repo}/contents/{dir}?ref={buttonAssets.encodePath(ref)}`,
			{ token = githubToken }
		)
	end)
	if not ok then
		if tostring(entries):find("(404)", 1, true) then
			return {}
		end
		error(entries, 0)
	end

	local files: { string } = {}
	if type(entries) == "table" then
		for _, entry in entries :: { unknown } do
			if type(entry) == "table" then
				local name = (entry :: { name: unknown }).name
				if type(name) == "string" then
					table.insert(files, name)
				end
			end
		end
	end
	return files
end

-- Looks up the button images on the default branch. When the comment can't
-- show them, it says why in the log and the comment falls back to text links.
local function findButtonsBaseUrlAsync(repo: string, assetsDir: string, githubToken: string): string?
	local ok, baseUrl, reason = pcall(function(): (string?, string?)
		local info =
			json.asObject(githubRequest(`https://api.github.com/repos/{repo}`, { token = githubToken }) :: json.Value)
		local defaultBranch = if info and type(info.default_branch) == "string"
			then info.default_branch
			else error("Repository response is missing default_branch", 0)
		local repository: buttonAssets.Repository = {
			name = repo,
			defaultBranch = defaultBranch,
			private = info ~= nil and info.private == true,
		}
		local files = if repository.private then {} else listAssetsAsync(repo, assetsDir, defaultBranch, githubToken)
		return buttonAssets.findBaseUrl(repository, assetsDir, files)
	end)

	if not ok then
		print(`Showing text links instead of buttons because looking them up failed: {baseUrl}`)
		return nil
	end
	if not baseUrl then
		print(`Showing text links instead of buttons because {reason}.`)
	end
	return baseUrl
end

local function readFile(filePath: string): string?
	local ok, contents = pcall(fs.readFileToString, filePath)
	return if ok then contents else nil
end

local function run()
	local prNumber = assert(tonumber(parser:get("pr")), "--pr must be a number")
	local universeId = assert(tonumber(parser:get("universe-id")), "--universe-id must be a number")
	local placeName = parser:get("place-name") :: string
	local launchData = parser:get("launch-data")
	local commentTemplate = parser:get("comment-template")
	local assetsDir = parser:get("assets-dir") or previewButtons.DEFAULT_ASSETS_DIR
	local apiKey = assert(
		parser:get("api-key") or process.env.ROBLOX_API_KEY,
		"An Open Cloud API key is required, use --api-key or the ROBLOX_API_KEY env var to supply it"
	)
	local githubToken = assert(
		parser:get("github-token") or process.env.GITHUB_TOKEN,
		"A GitHub token is required, use --github-token or the GITHUB_TOKEN env var to supply it"
	)
	local repo = assert(
		parser:get("github-repository") or process.env.GITHUB_REPOSITORY,
		"A GitHub repository (owner/repo) is required, use --github-repository or the GITHUB_REPOSITORY env var"
	)

	local targetPlaceId = assert(
		getPlaceIdByNameAsync(universeId, placeName, apiKey),
		`Could not find a place named "{placeName}" in universe {universeId}`
	)

	local body = `{PR_COMMENT_MARKER}\n{storybookPreviewComment({
		buttonsBaseUrl = if usesButtons(commentTemplate)
			then findButtonsBaseUrlAsync(repo, assetsDir, githubToken)
			else nil,
		placeId = targetPlaceId,
		launchData = launchData,
		publishedFrom = getPublishedFrom(repo, process.env, readFile),
		template = commentTemplate,
		thumbnailUrl = getUniverseThumbnailAsync(universeId),
	})}`

	local existingId: number? = nil
	local page = 1
	while not existingId do
		local rawComments = githubRequest(
			`https://api.github.com/repos/{repo}/issues/{prNumber}/comments?per_page=100&page={page}`,
			{ token = githubToken }
		)
		if type(rawComments) ~= "table" then
			break
		end
		local comments = rawComments :: { unknown }
		for _, item in comments do
			if type(item) == "table" then
				local comment = item :: { body: unknown, id: unknown }
				if
					type(comment.body) == "string"
					and comment.body:find(PR_COMMENT_MARKER, 1, true)
					and type(comment.id) == "number"
				then
					existingId = comment.id
					break
				end
			end
		end
		if #comments < 100 then
			break
		end
		page += 1
	end

	local payload = json.serialize({ body = body })
	if existingId then
		githubRequest(`https://api.github.com/repos/{repo}/issues/comments/{existingId}`, {
			token = githubToken,
			method = "PATCH",
			body = payload,
		})
		print(`Updated storybook preview comment on PR #{prNumber} (comment {existingId}).`)
	else
		githubRequest(`https://api.github.com/repos/{repo}/issues/{prNumber}/comments`, {
			token = githubToken,
			method = "POST",
			body = payload,
		})
		print(`Posted storybook preview comment on PR #{prNumber}.`)
	end
end

local command: types.Command = {
	run = run,
	title = title,
	summary = summary,
	parser = parser,
}

return command
