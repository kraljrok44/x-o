--!nocheck
-- Minimal stand-in for Roblox's Vector3 so Movement.lua can run under plain `luau`.
local mt = {}
mt.__index = function(t, k)
	if k == "Magnitude" then return math.sqrt(t.X * t.X + t.Y * t.Y + t.Z * t.Z) end
	return mt[k]
end
local function V(x, y, z) return setmetatable({ X = x, Y = y, Z = z }, mt) end
mt.__add = function(a, b) return V(a.X + b.X, a.Y + b.Y, a.Z + b.Z) end
mt.__sub = function(a, b) return V(a.X - b.X, a.Y - b.Y, a.Z - b.Z) end
mt.__mul = function(a, b)
	if type(a) == "number" then return V(a * b.X, a * b.Y, a * b.Z) end
	return V(a.X * b, a.Y * b, a.Z * b)
end
mt.__unm = function(a) return V(-a.X, -a.Y, -a.Z) end
function mt.Dot(a, b) return a.X * b.X + a.Y * b.Y + a.Z * b.Z end
function mt.Cross(a, b) return V(a.Y * b.Z - a.Z * b.Y, a.Z * b.X - a.X * b.Z, a.X * b.Y - a.Y * b.X) end

return { new = V }
