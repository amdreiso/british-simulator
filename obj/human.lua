
local Instance = require "obj.instance"

local Human = setmetatable({}, Instance)
Human.__index = Human

function Human:new(x, y)
	local obj = Instance.new(self, x, y)

	obj.name = "human"
	obj.hitbox.width = 10

	return obj
end

function Human:update(dt)
	self.x = self.x + math.random(-1, 1)
	self.y = self.y + math.random(-1, 1)
end

return Human

