local love = require "love"


-- local love_functions
-- love_functions = function(m,ident)
--     ident = ident or 0
--     m = m or love
--     local function doident()
--         io.write(string.rep(" ",ident))
--     end
--     for k,v in pairs(m) do
--         doident()
--         if type(v) == "table" then
--             print(k..": ")
--             love_functions(v,ident+2)
--         else
--             print(k,v)
--         end
--     end
-- end

function love.load()
    CAT = love.graphics.newImage("imgs/cat.png")
    WID , HEI = love.graphics.getDimensions()
    love.graphics.setNewFont(40)
    love.graphics.setBackgroundColor(0,0,0)
end

function love.draw()
    love.graphics.draw(CAT,100,100)
    love.graphics.print("Nice cat!",400,300)
end


