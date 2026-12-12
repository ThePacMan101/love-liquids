local love = require "love"

function love.load()
    CAT = love.graphics.newImage("imgs/cat.png")
    WID , HEI = love.graphics.getDimensions()
    NUM = 0
    love.graphics.setNewFont(40)
    love.graphics.setBackgroundColor(0,0,0)
end

function love.draw()
    love.graphics.draw(CAT,100,100)
    love.graphics.print("Nice cat!",400,300)
    love.graphics.print(tostring(NUM),10,10)
end

function love.update(dt)
    if     love.keyboard.isDown("up") then
        NUM = NUM + 100*dt
    elseif love.keyboard.isDown("down") then
        NUM = NUM - 100*dt
    end
end
