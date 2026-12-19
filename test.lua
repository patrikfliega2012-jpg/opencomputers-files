local h = require("component").proxy("5a0ec37e-c29f-421b-a765-9ba9c120e63f")

for k, v in pairs(h) do
    print(k, type(v))
end
