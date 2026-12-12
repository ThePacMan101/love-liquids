local love = require "love"
local G = {}

function love.load()
    G.window = {}
    G.window.width,G.window.height = love.graphics.getDimensions()
    G.ball_radius = 5
    G.balls = {}
    for x=G.ball_radius*2,
        G.window.width - G.ball_radius*2,
        G.ball_radius*2+0.1 do
            for y=G.window.height*0.50,
                G.window.height-G.ball_radius*2,
                G.ball_radius*2+0.1 do
                    table.insert(G.balls, {x=x,y=y} )
            end
    end
    love.graphics.setNewFont(40)
    love.graphics.setBackgroundColor(0,0,0)
end

function love.draw()
    love.graphics.setColor(0,128,255)
    for _,ball in ipairs(G.balls) do
        love.graphics.circle("fill",ball.x,ball.y,G.ball_radius)
    end
end

function love.update(dt)
end

function love.mousepressed(x,y,button,istouch)
end

function love.mousereleased(x,y,button,istouch)
end

function love.keypressed(key)
    if key == "q" or key == "escape" then
        love.event.quit()
    end
end

function love.focus(f)
end

function love.quit()
end
