local test = require("@std/test")

local roundedRectPath = require("@root/roundedRectPath")

test.suite("roundedRectPath", function(suite)
	suite:case("starts each side where the corner curve ends", function(assert)
		local path = roundedRectPath(10, 20, 100, 32, 6)
		local first = path[1]

		assert.eq(first.op, "M")
		if first.op ~= "Z" then
			assert.eq(first.x, 16)
			assert.eq(first.y, 20)
		end
	end)

	suite:case("limits the corner radius to half the shorter side", function(assert)
		local path = roundedRectPath(0, 0, 100, 10, 40)
		local first = path[1]

		assert.neq(first.op, "Z")
		if first.op ~= "Z" then
			assert.eq(first.x, 5)
		end
	end)

	suite:case("traces the counterclockwise outline from the top right", function(assert)
		local path = roundedRectPath(0, 0, 100, 32, 6, true)
		local first = path[1]
		local second = path[2]

		assert.neq(first.op, "Z")
		assert.neq(second.op, "Z")
		if first.op ~= "Z" and second.op ~= "Z" then
			assert.eq(first.x, 94)
			assert.eq(second.x, 6)
		end
	end)
end)
