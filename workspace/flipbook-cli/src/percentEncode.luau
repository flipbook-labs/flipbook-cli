local function percentEncode(value: string): string
	local encoded: { string } = {}
	for index = 1, #value do
		local character = value:sub(index, index)
		if character:match("^[%w%-%._~]$") then
			table.insert(encoded, character)
		else
			table.insert(encoded, string.format("%%%02X", value:byte(index)))
		end
	end
	return table.concat(encoded)
end

return percentEncode
