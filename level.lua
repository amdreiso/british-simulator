
local Level = {}
Level.__index = Level

function Level:new()
	local obj = setmetatable({}, Level)

	obj.instances = {}

	return obj
end

function Level:update(dt)
	for _, inst in ipairs(self.instances) do
		inst:update(dt)
	end
end

function Level:draw()
	for _, inst in ipairs(self.instances) do
		inst:draw()
	end
end

function Level:instanceCreate(inst)
	table.insert(self.instances, inst)
end

return Level

