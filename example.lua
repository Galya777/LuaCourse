-- This is an example module

local sample = {} -- sample table to be returned

function sample.sum(num1, num2) -- defines a method on the sample table
    return num1 + num2
end

function sample.say_hi(name) -- say_hi will be added to the sample table
    name = name or "" -- same as say_hi(name="") in other languages (lua don't have default parameters)

    return "Hi " .. name .. "!"
end

return sample -- returns the table and all it's functions