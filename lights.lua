local component = require("component")
local redstone = component.redstone

local SIDE = 2

print("QUANTUM LABS LIGHTING ONLINE")

-- Lights ON
redstone.setOutput(SIDE, 15)

-- Keep lights on while program runs
while true do
    os.sleep(1)
end
