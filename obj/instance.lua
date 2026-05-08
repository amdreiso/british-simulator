
local _f = require "lib.fovy"

local Instance = {}
Instance.__index = Instance

function Instance:new(x, y)
	local obj = setmetatable({}, self)

	obj.name = "instance"
	obj.x = x or 0
	obj.y = y or 0
	obj.hitbox = _f.dim(16, 16)

	return obj
end

function Instance:update(dt)
end

function Instance:setPosition(x, y)
	self.x = x
	self.y = y
end

function Instance:draw()
	local w, h = self.hitbox.width, self.hitbox.height
	love.graphics.rectangle("line", self.x - w / 2, self.y - h / 2, self.hitbox.width, self.hitbox.height)
end

return Instance

