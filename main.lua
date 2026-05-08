
local Level = require "level"
local Human = require "obj.human"

local g = love.graphics
local random = math.random

local level = Level:new()

function love.load()
end

function love.update(dt)
	level:update(dt)
end

function love.draw()
	level:draw()
end

function love.keypressed(key)
	if key == "space" then
		local human = Human:new(random(0, 600), random(0, 400))
		level:instanceCreate(human)
	end
end

