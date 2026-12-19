local component = require("component")
local h = component.proxy("5a0ec37e-c29f-421b-a765-9ba9c120e63f")

local GREEN = 0x00FF00
local START_X = 1
local BASE_Y = 9
local Z = 48

local font = {
    Q = {"1110","1001","1001","1001","1011","1010","0111"},
    U = {"1001","1001","1001","1001","1001","1001","0110"},
    A = {"0110","1001","1001","1111","1001","1001","1001"},
    N = {"1001","1101","1101","1011","1011","1001","1001"},
    T = {"1111","0110","0110","0110","0110","0110","0110"},
    M = {"1001","1111","1111","1001","1001","1001","1001"},
    L = {"1000","1000","1000","1000","1000","1000","1111"},
    B = {"1110","1001","1001","1110","1001","1001","1110"},
    S = {"0111","1000","1000","0110","0001","0001","1110"}
}

h.clear()
h.setScale(1)
h.setPaletteColor(1, GREEN)

local message = "QUANTUM LABS"
local cursor = START_X

for i = 1, #message do
    local character = message:sub(i, i)

    if character == " " then
        cursor = cursor + 2
    else
        local glyph = font[character]

        if glyph then
            for row = 1, 7 do
                for col = 1, 4 do
                    if glyph[row]:sub(col, col) == "1" then
                        h.set(cursor + col - 1, BASE_Y + 7 - row, Z, 1)
                    end
                end
            end
        end

        cursor = cursor + 5
    end
end

print("QUANTUM LABS loaded.")
