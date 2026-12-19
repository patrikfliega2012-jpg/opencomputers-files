local component = require("component")

-- QUANTUM LABS LOBBY PROJECTOR
local h = component.proxy("5a0ec37e-c29f-421b-a765-9ba9c120e63f")

-- SETTINGS
local startX = 0
local baseY = 2
local z = 0

local GREEN = 0x00FF00

-- FONT: 3 x 7 pixels
local font = {
    Q = {
        "111",
        "101",
        "101",
        "101",
        "111",
        "001",
        "011"
    },
    U = {
        "101",
        "101",
        "101",
        "101",
        "101",
        "101",
        "111"
    },
    A = {
        "010",
        "101",
        "101",
        "111",
        "101",
        "101",
        "101"
    },
    N = {
        "101",
        "111",
        "111",
        "111",
        "111",
        "111",
        "101"
    },
    T = {
        "111",
        "010",
        "010",
        "010",
        "010",
        "010",
        "010"
    },
    M = {
        "101",
        "111",
        "111",
        "101",
        "101",
        "101",
        "101"
    },
    L = {
        "100",
        "100",
        "100",
        "100",
        "100",
        "100",
        "111"
    },
    B = {
        "110",
        "101",
        "101",
        "110",
        "101",
        "101",
        "110"
    },
    S = {
        "011",
        "100",
        "100",
        "010",
        "001",
        "001",
        "110"
    }
}

-- PREPARE PROJECTOR
h.clear()
h.setScale(1)
h.setPaletteColor(1, GREEN)

-- DRAW LOGO
local message = "QUANTUM LABS"
local cursor = startX

for i = 1, #message do
    local character = message:sub(i, i)

    if character == " " then
        cursor = cursor + 4
    else
        local glyph = font[character]

        if glyph then
            for row = 1, 7 do
                for col = 1, 3 do
                    if glyph[row]:sub(col, col) == "1" then
                        local x = cursor + col - 1
                        local y = baseY + 7 - row

                        h.set(x, y, z, 1)
                    end
                end
            end
        end

        cursor = cursor + 4
    end
end

print("QUANTUM LABS hologram displayed.")
