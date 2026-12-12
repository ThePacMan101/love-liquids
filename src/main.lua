local love = require "love"
local G = {}
local phys = love.physics
local graphics = love.graphics
local window = love.window

function love.load()
    graphics.setBackgroundColor(0.10,0.15,0.15)

    G.window = {}
    G.window.width,G.window.height = graphics.getDimensions()
    G.window.x , G.window.y = window.getPosition()
    G.window.dx, G.window.dy = 0 , 0
    G.window.acc_x, G.window.acc_y = 0 , 0

    graphics.setNewFont(20)
    phys.setMeter(5)
    G.world = phys.newWorld(0,9.81*5,true)

    G.objs = {}
    local ground = {}
    ground.body  = phys.newBody(
        G.world,
        G.window.width/2 ,
        G.window.height - 50/2
    )
    ground.shape = phys.newRectangleShape(
        G.window.width,
        50
    )
    ground.fixture = phys.newFixture(
        ground.body,
        ground.shape
    )

    local rwall = {}
    rwall.body  = phys.newBody(
        G.world,
        G.window.width - 4/2 ,
        G.window.height/2
    )
    rwall.shape = phys.newRectangleShape(
        4,
        G.window.height
    )
    rwall.fixture = phys.newFixture(
        rwall.body,
        rwall.shape
    )

    local lwall = {}
    lwall.body  = phys.newBody(
        G.world,
        4/2 ,
        G.window.height/2
    )
    lwall.shape = phys.newRectangleShape(
        4,
        G.window.height
    )
    lwall.fixture = phys.newFixture(
        lwall.body,
        lwall.shape
    )

    local ceil = {}
    ceil.body  = phys.newBody(
        G.world,
        G.window.width/2 ,
        4/2
    )
    ceil.shape = phys.newRectangleShape(
        G.window.width,
        4
    )
    ceil.fixture = phys.newFixture(
        ceil.body,
        ceil.shape
    )

    local balls = {}
    local ball_rad  = 10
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

    G.objs.ground = ground
    G.objs.left_wall = lwall
    G.objs.right_wall = rwall
    G.objs.ceilling = ceil
    G.objs.balls = balls
    G.ball_rad = ball_rad
    local ball_volume = (4/3) * math.pi * ball_rad^3
    G.ball_mass = ball_density * ball_volume
end

function love.draw()
    local objs   = G.objs
    local ground = objs.ground
    local lwall  = objs.left_wall
    local rwall  = objs.right_wall
    local ceil   = objs.ceilling
    graphics.setColor(0.2,0.2,0.2)

    graphics.polygon("fill",
    ground.body:getWorldPoints(ground.shape:getPoints()))

    graphics.polygon("fill",
    lwall.body:getWorldPoints(lwall.shape:getPoints()))

    graphics.polygon("fill",
    rwall.body:getWorldPoints(rwall.shape:getPoints()))

    graphics.polygon("fill",
    ceil.body:getWorldPoints(ceil.shape:getPoints()))

    graphics.setColor(0,0.5,1)
    for _,ball in ipairs(G.objs.balls) do
        graphics.circle("fill",
        ball.body:getX(),ball.body:getY(),ball.shape:getRadius())
    end

    love.graphics.print(string.format("acc x: %f",G.window.acc_x),0,0)
    love.graphics.print(string.format("acc y: %f",G.window.acc_y),0,20)
end

function love.update(dt)
    G.world:update(dt)
    local old_x,old_y = G.window.x , G.window.y
    local new_x,new_y = window.getPosition()
    local old_dx,old_dy = G.window.dx , G.window.dy
    local new_dx,new_dy = (new_x-old_x) / dt , (new_y-old_y) / dt

    local acc_x , acc_y = (new_dx-old_dx) / dt , (new_dy-old_dy) / dt

    G.window.acc_x , G.window.acc_y = acc_x , acc_y
    G.window.dx , G.window.dy = new_dx , new_dy
    G.window.x , G.window.y   = new_x , new_y

    -- local fx = (-acc_x * G.ball_mass)/100
    -- local fy = (-acc_y * G.ball_mass)/100

    G.world:setGravity(-acc_x * G.ball_mass, 9.81*5 - acc_y * G.ball_mass)
    -- if math.abs(fx) > 0.01 or math.abs(fy) > 0.01 then
    --     for _,ball in ipairs(G.objs.balls) do
    --         ball.body:applyForce(G.window.acc_x , G.window.acc_y)
    --     end
    -- end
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
