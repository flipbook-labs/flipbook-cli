local test = require("@std/test")

local buildButtonLayers = require("@root/buildButtonLayers")
local buttonDrawing = require("@root/buttonDrawing")
local getButtonFont = require("@root/getButtonFont")
local types = require("@root/types")

type ButtonSpec = types.ButtonSpec

local PALETTE = { fill = "#ffffff", border = "#000000", text = "#000000" }
local COLOR_MODE = { light = PALETTE, dark = PALETTE }

local PLAIN_SPEC: ButtonSpec = {
	name = "join",
	label = "Join preview",
	colorMode = COLOR_MODE,
}

test.suite("buildButtonLayers", function(suite)
	local font = getButtonFont()
	local metrics = buttonDrawing.metrics

	suite:case("sizes the button to its label and padding on a whole pixel", function(assert)
		local layers = buildButtonLayers(font, PLAIN_SPEC, metrics)

		assert.eq(layers.height, metrics.height)
		assert.eq(layers.width, math.floor(layers.width))
		assert.eq(layers.width > metrics.paddingX * 2, true)
		assert.eq(#layers.icons, 0)
	end)

	suite:case("widens the button for each icon", function(assert)
		local plain = buildButtonLayers(font, PLAIN_SPEC, metrics)
		local leading = buildButtonLayers(font, {
			name = "join",
			label = "Join preview",
			leadingIcon = "play",
			colorMode = COLOR_MODE,
		}, metrics)
		local both = buildButtonLayers(font, {
			name = "join",
			label = "Join preview",
			leadingIcon = "play",
			trailingIcon = "external",
			colorMode = COLOR_MODE,
		}, metrics)
		local iconSpan = metrics.iconSize + metrics.iconGap

		assert.eq(leading.width - plain.width <= iconSpan + 1, true)
		assert.eq(leading.width - plain.width >= iconSpan - 1, true)
		assert.eq(both.width > leading.width, true)
		assert.eq(#leading.icons > 0, true)
	end)

	suite:case("starts the label after a leading icon", function(assert)
		local plain = buildButtonLayers(font, PLAIN_SPEC, metrics)
		local leading = buildButtonLayers(font, {
			name = "join",
			label = "Join preview",
			leadingIcon = "play",
			colorMode = COLOR_MODE,
		}, metrics)
		local plainStart = plain.text[1]
		local leadingStart = leading.text[1]
		assert.neq(plainStart.op, "Z")
		assert.neq(leadingStart.op, "Z")
		if plainStart.op ~= "Z" and leadingStart.op ~= "Z" then
			assert.eq(leadingStart.x - plainStart.x, metrics.iconSize + metrics.iconGap)
		end
	end)

	suite:case("places a trailing icon after the label", function(assert)
		local layers = buildButtonLayers(font, {
			name = "join",
			label = "Join preview",
			trailingIcon = "external",
			colorMode = COLOR_MODE,
		}, metrics)
		local maxTextX = 0
		for _, command in layers.text do
			if command.op ~= "Z" then
				maxTextX = math.max(maxTextX, command.x)
			end
		end
		local minIconX = math.huge
		for _, command in layers.icons do
			if command.op ~= "Z" then
				minIconX = math.min(minIconX, command.x)
			end
		end

		assert.eq(minIconX > maxTextX, true)
	end)
end)
