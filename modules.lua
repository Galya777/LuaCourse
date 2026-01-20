--[[ 
    module: lua file that returns a single table when called
    package: collection of modules
 ]]

local mod = require("example") -- imports the example.lua module we created
-- mod will replace sample, so the benifit of the above method is that you don't need to
-- know the name of the table being returned
print(mod.say_hi())
print(mod.say_hi("Jack"))
print(mod.sum(20, 70))

-- THE BELOW IS THE SECOND WAY TO USE A CUSTOM MODULE
local success, sample = pcall(require, "example")
if not success then
    print("Error loading module 'example': " .. tostring(sample))
else
    -- Ensure say_hi function exists
    if type(sample.say_hi) ~= "function" then
        print("Error: 'say_hi' is not a function in the module")
    else
        -- Use a loop for multiple calls to improve maintainability
        local names = {nil, "Jack"}
        for _, name in ipairs(names) do
            local result = sample.say_hi(name)
            print(result)
        end
    end
end
print(sample.sum(20, 70))