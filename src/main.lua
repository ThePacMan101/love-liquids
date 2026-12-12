local love = require "love"
local G = {}
local phys = love.physics
local graphics = love.graphics
local window = love.window

function love.load()
    graphics.setBackgroundColor(0.10,0.15,0.15)

    G.window = {}
    G.window.width,G.window.height = graphics.getDimensions()
    graphics.setNewFont(40)
    phys.setMeter(5)
    G.world = phys.newWorld(0,9.81*5,true)

    G.objs = {}
    G.objs.ground = {}
    G.objs.ground.body  = phys.newBody(
        G.world,
        G.window.width/2 ,
        G.window.height - 50/2
    )
    G.objs.ground.shape = phys.newRectangleShape(
        G.window.width,
        50
    )
    G.objs.ground.fixture = phys.newFixture(
        G.objs.ground.body,
        G.objs.ground.shape
    )

    local balls = {}
    local ball_rad  = 5
    local ball_diam = ball_rad*2
    local ball_density = 1
    for x=ball_diam , G.window.width-ball_diam , ball_diam+0.1 do
        for y=G.window.height*0.50 , G.window.height-ball_diam , ball_diam+0.1 do
            local ball = {}
            ball.body = phys.newBody(G.world,x,y,"dynamic")
            ball.shape = phys.newCircleShape(ball_rad)
            ball.fixture = phys.newFixture(ball.body,ball.shape,ball_density)
            ball.fixture:setRestitution(0.1)
            table.insert(balls,ball)
        end
    end
    G.objs.balls = balls
end

function love.draw()
    local objs = G.objs
    local ground = G.objs.ground
    graphics.setColor(0.2,0.2,0.2)
    graphics.polygon("fill",
    ground.body:getWorldPoints(ground.shape:getPoints()))
    graphics.setColor(0,0.5,1)
    for _,ball in ipairs(G.objs.balls) do
        graphics.circle("fill",
        ball.body:getX(),ball.body:getY(),ball.shape:getRadius())
    end
end

function love.update(dt)
    G.world:update(dt)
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
