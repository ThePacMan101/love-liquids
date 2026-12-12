local love = require "love"

function love.load()
    CAT = love.graphics.newImage("imgs/cat.png")
    imgwid, imghei = CAT:getDimensions()
    WID , HEI = love.graphics.getDimensions()
    imgx,imgy = 100, 100
    NUM = 0
    wow_ctr = 0
    game_paused = false
    print_wow = false
    love.graphics.setNewFont(40)
    love.graphics.setBackgroundColor(0,0,0)
    nicecat_text_x = 400
    nicecat_text_y = 300
end

function love.draw()
    love.graphics.draw(CAT,imgx,imgy)
    local r,g,b = love.graphics.getColor()
    if game_paused then
            love.graphics.setColor(128,128,128)
            love.graphics.print("PAUSED",WID/2,HEI/2)
        end
    love.graphics.setColor(255,0,0)
    love.graphics.print("Nice cat!",nicecat_text_x,nicecat_text_y)
    love.graphics.setColor(r,g,b)
    love.graphics.print(tostring(NUM),10,10)
    if print_wow then
        love.graphics.print("WOW!",100,100)
    end
end

function love.update(dt)
    if game_paused then
        return
    end
    NUM = NUM + 1*dt
    if     love.keyboard.isDown("up") then
        NUM = NUM + 100*dt
    elseif love.keyboard.isDown("down") then
        NUM = NUM - 100*dt
    end

    if print_wow then
        wow_ctr += dt
        if wow_ctr >= 0.5 then
            wow_ctr = 0
            print_wow = false
        end
    end
end

function love.mousepressed(x,y,button,istouch)
    if button == 1 then
        imgx = x - imgwid/2
        imgy = y - imghei/2
    end
end

function love.mousereleased(x,y,button,istouch)
    if button == 1 then
        print_wow = true
    end
end

function love.keypressed(key)
    if     key == "w" then
        nicecat_text_y = nicecat_text_y - 10
    elseif key == "a" then
        nicecat_text_x = nicecat_text_x + 10
    elseif key == "s" then
        nicecat_text_y = nicecat_text_y + 10
    elseif key == "d" then
        nicecat_text_x = nicecat_text_x - 10
    end

end

function love.focus(f)
    if not f then
        game_paused = true
        print("LOST FOCUS")
    else
        game_paused = false
        print("GAINED FOCUS")
    end
end

function love.quit()
  print("Thanks for playing! Come back soon!")
end
