local component = require("component")
local h = component.proxy("5a0ec37e-c29f-421b-a765-9ba9c120e63f")

-- QUANTUM LABS HOLOGRAM
local GREEN = 0x00FF00
local Z = 48

-- POSITION
local START_X = 3
local TOP_Y = 10
local BOTTOM_Y = 10

-- 5x7 FONT
local font = {
    Q = {
        "01110",
        "10001",
        "10001",
        "10001",
        "10101",
        "10010",
        "01101"
    },
    U = {
        "10001",
        "10001",
        "10001",
        "10001",
        "10001",
        "10001",
        "01110"
    },
    A = {
        "01110",
        "10001",
        "10001",
        "11111",
        "10001",
        "10001",
        "10001"
    },
    N = {
        "10001",
        "11001",
        "11001",
        "10101",
        "10011",
        "10011",
        "10001"
    },
    T = {
        "11111",
        "00100",
        "00100",
        "00100",
        "00100",
        "00100",
        "00100"
    },
    M = {
        "10001",
        "11011",
        "10101",
        "10101",
        "10001",
        "10001",
        "10001"
    },
    L = {
        "10000",
        "10000",
        "10000",
        "10000",
        "10000",
        "10000",
        "11111"
    },
    B = {
        "11110",
        "10001",
        "10001",
        "11110",
        "10001",
        "10001",
        "11110"
    },
    S = {
        "01111",
        "10000",
        "10000",
        "01110",
        "00001",
        "00001",
        "11110"
    }
}

-- DRAW FUNCTION
local function drawText(message, startX, baseY)
    local cursor = startX

    for i = 1, #message do
        local character = message:sub(i, i)
        local glyph = font[character]

        if glyph then
            for row = 1, 7 do
                for col = 1, 5 do
                    if glyph[row]:sub(col, col) == "1" then
                        local x = cursor + col - 1
                        local y = baseY + 7 - row

                        h.set(x, y, Z, 1)
                    end
                end
            end
        end

        cursor = cursor + 6
    end
end

-- INITIALIZE
h.clear()
h.setScale(1)
h.setPaletteColor(1, GREEN)

-- TOP LINE
drawText("QUANTUM", START_X, TOP_Y)

-- BOTTOM LINE
drawText("LABS", START_X + 18, BOTTOM_Y)

print("QUANTUM LABS HOLOGRAM ONLINE")
print("QUANTUM LABS - Display complete.")
