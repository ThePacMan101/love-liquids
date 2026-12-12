
local ffi = require "ffi"

if ffi.os ~= "Window" then
    ffi.cdef "int setenv(const char*, const char*, int);"
    ffi.C.setenv("SDL_VIDEO_DRIVER", "x11", 1)
    ffi.C.setenv("SDL_VIDEODRIVER", "x11", 1)
end

function love.conf(t) end
