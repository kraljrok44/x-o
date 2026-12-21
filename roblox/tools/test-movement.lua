--!nocheck
-- Runs src/shared/Movement.lua outside Roblox (plain `luau`): a mock Vector3, a swept-box trace against
-- the course planes (tools/_planes.lua, written by gen-test-data.mjs) and the same surf bot as
-- check-course.mjs. The bot must finish the course and never get stuck.

local Vector3 = require("./mock_vector3")
local V = Vector3.new
local Movement = require("./_movement_test")
local brushes = require("./_planes")
local H = Movement.HULL
local hx, hy, hz = H.X / 2, H.Y / 2, H.Z / 2
local EPS = 0.03125 * Movement.K

-- swept box against convex plane sets (Quake-style plane expansion)
local function trace(from, to)
	local d = to - from
	local best, bestN = 1, nil
	for _, planes in ipairs(brushes) do
		local enter, leave, clip = -1, 1, nil
		local startOut, skip = false, false
		for _, p in ipairs(planes) do
			local dist = p[4] + math.abs(p[1]) * hx + math.abs(p[2]) * hy + math.abs(p[3]) * hz
			local d1 = p[1] * from.X + p[2] * from.Y + p[3] * from.Z - dist
			local d2 = p[1] * to.X + p[2] * to.Y + p[3] * to.Z - dist
			if d1 > 0 then startOut = true end
			if d1 > 0 and (d2 >= EPS or d2 >= d1 - 1e-6) then skip = true break end
			if not (d1 <= 0 and d2 <= 0) then
				if d1 > d2 then
					local f = (d1 - EPS) / (d1 - d2)
					if f > enter then enter, clip = f, p end
				else
					local f = (d1 + EPS) / (d1 - d2)
					if f < leave then leave = f end
				end
			end
		end
		if not skip and startOut and enter < leave and enter > -1 and enter < best then
			best, bestN = math.max(0, enter), V(clip[1], clip[2], clip[3])
		end
	end
	return best, bestN
end

local C = { sections = {
	{ x0 = 0, dir = 1, zTarget = -25 }, { x0 = 214, dir = 1, zTarget = 20 },
	{ x0 = 428, dir = -1, zTarget = 45 }, { x0 = 642, dir = 1, zTarget = 15 } }, finishX = 856, finishTop = 60 }

local s = Movement.new(trace, V(-80, 303 - 0.2 + 0.0, -30))
local dt = 0.01
local finished, maxSpeed, t = false, 0, 0
local look = V(1, 0, 0)
for i = 1, 12000 do
	t = i * dt
	local xs, zr = s.pos.X, s.pos.Z
	local sec
	for _, q in ipairs(C.sections) do if xs >= q.x0 - 10 then sec = q end end
	local vzr = s.vel.Z
	local side = 0
	if sec then
		local v = vzr * sec.dir
		local want = math.max(-8, math.min(30, (sec.zTarget - zr) * sec.dir * 1.5))
		if v > want then side = -sec.dir end
	end
	local onPlatform = s.onGround and xs < 0
	if onPlatform then side = 0 end
	Movement.step(s, { fwd = onPlatform and 1 or 0, side = side, jump = false, look = look }, dt)
	maxSpeed = math.max(maxSpeed, math.sqrt(s.vel.X ^ 2 + s.vel.Z ^ 2))
	if s.pos.X > C.finishX and s.pos.Y < C.finishTop + 5 then finished = true break end
	if s.pos.Y < C.finishTop - 40 then break end
end
print(string.format("t=%.2f x=%.0f y=%.0f z=%.0f maxSpeed=%.0f finished=%s", t, s.pos.X, s.pos.Y, s.pos.Z, maxSpeed, tostring(finished)))
assert(finished, "bot did not reach the finish")
print("OK")
