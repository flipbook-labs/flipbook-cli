local FlipbookBatteries = require("@lpm/flipbook-batteries@v0.14.0")
local cli = require("@root/cli")

FlipbookBatteries.dotenv()

cli.run({ ... })
