--!nocheck
-- Source-style surf movement (air strafing, ramp sliding). Port of surf/shared/movement.js:
-- the same constants (Source units scaled by K studs per unit) and the same order of steps, so
-- the course was verified with the original simulation. Pure maths + a `trace` callback, no Roblox
-- instances, which keeps it testable outside Studio.
--
--   local m = Movement.new(trace, startCenter)   -- trace(from, to) -> fraction (0..1), normal | nil
--   Movement.step(m, {fwd = 1, side = -1, jump = false, look = Vector3}, dt)
--   m.pos (hull centre, studs), m.vel, m.onGround, m.mode

local Movement = {}

local K = 0.075 -- studs per Source unit (a 72 unit tall player is 5.4 studs)
Movement.K = K
local P = {
	gravity = 800 * K,
	friction = 4,
	stopSpeed = 75 * K,
	accelerate = 6.5,
	airAccelerate = 150,
	airWishCap = 30 * K,
	maxSpeed = 260 * K,
	forwardSpeed = 450 * K,
	sideSpeed = 450 * K,
	jumpImpulse = 302 * K,
	maxVelocity = 3500 * K,
	stepSize = 18 * K,
	groundNormalY = 0.7,
	nonJumpVelocity = 140 * K,
	bumps = 4,
	maxClipPlanes = 5,
	groundCheck = 2 * K,
}
Movement.Params = P
Movement.HULL = Vector3.new(32 * K, 72 * K, 32 * K) -- width, height, depth of the player box
Movement.MODE = { WALKING = 0, AIRBORNE = 1, SURFING = 2 }

local ZERO = Vector3.new(0, 0, 0)

local function clipVelocity(v, n, overbounce)
	local backoff = v:Dot(n) * overbounce
	local out = v - n * backoff
	local adjust = out:Dot(n)
	if adjust < 0 then
		out = out - n * adjust
	end
	return out
end

local function horizontalSpeed(v)
	return math.sqrt(v.X * v.X + v.Z * v.Z)
end

local function applyFriction(vel, dt)
	local speed = horizontalSpeed(vel)
	if speed < 0.1 * K then
		return Vector3.new(0, vel.Y, 0)
	end
	local control = if speed < P.stopSpeed then P.stopSpeed else speed
	local ns = math.max(0, speed - control * P.friction * dt) / speed
	return Vector3.new(vel.X * ns, vel.Y, vel.Z * ns)
end

local function accelerate(vel, wishdir, wishspeed, accel, dt)
	local add = wishspeed - vel:Dot(wishdir)
	if add <= 0 then
		return vel
	end
	local as = math.min(accel * wishspeed * dt, add)
	return vel + wishdir * as
end

local function airAccelerate(vel, wishdir, wishspeed, accel, dt)
	local wishspd = math.min(wishspeed, P.airWishCap)
	local add = wishspd - vel:Dot(wishdir)
	if add <= 0 then
		return vel
	end
	local as = math.min(accel * wishspeed * dt, add)
	return vel + wishdir * as
end

local function clampVelocity(v)
	local m = P.maxVelocity
	return Vector3.new(math.clamp(v.X, -m, m), math.clamp(v.Y, -m, m), math.clamp(v.Z, -m, m))
end

-- ------------------------------------------------------------------ collision-aware moves

local function tryPlayerMove(s, dt)
	local planes = {}
	local origVel = s.vel
	local primal = s.vel
	local timeLeft = dt
	local allFraction = 0
	for _ = 1, P.bumps do
		local v = s.vel
		if v.X == 0 and v.Y == 0 and v.Z == 0 then
			break
		end
		local goal = s.pos + v * timeLeft
		local fraction, normal = s.trace(s.pos, goal)
		allFraction += fraction
		if fraction > 0 then
			s.pos = s.pos + (goal - s.pos) * fraction
			origVel = s.vel
			table.clear(planes)
		end
		if fraction >= 1 or not normal then
			break
		end
		local n = normal
		if n.Y > 0 and n.Y < P.groundNormalY then
			s.surfContact = true
			s.surfNormal = n
		end
		timeLeft -= timeLeft * fraction
		if #planes >= P.maxClipPlanes then
			s.vel = ZERO
			break
		end
		table.insert(planes, n)
		if #planes == 1 and not s.onGround then
			s.vel = clipVelocity(origVel, planes[1], 1)
			origVel = s.vel
		else
			local i = 1
			while i <= #planes do
				s.vel = clipVelocity(origVel, planes[i], 1)
				local ok = true
				for j = 1, #planes do
					if j ~= i and s.vel:Dot(planes[j]) < 0 then
						ok = false
						break
					end
				end
				if ok then
					break
				end
				i += 1
			end
			if i > #planes then
				if #planes ~= 2 then
					s.vel = ZERO
					break
				end
				local dir = planes[1]:Cross(planes[2])
				local dl = dir.Magnitude
				if dl > 1e-6 then
					dir = dir * (1 / dl)
				end
				s.vel = dir * dir:Dot(s.vel)
			end
			if s.vel:Dot(primal) <= 0 then
				s.vel = ZERO
				break
			end
		end
	end
	if allFraction == 0 then
		s.vel = ZERO
	end
end

local function categorize(s)
	local wasGround = s.onGround
	if s.vel.Y > P.nonJumpVelocity then
		s.onGround = false
		return wasGround
	end
	local down = s.pos + Vector3.new(0, -P.groundCheck, 0)
	local fraction, normal = s.trace(s.pos, down)
	if fraction >= 1 or not normal or normal.Y < P.groundNormalY then
		s.onGround = false
		if normal and fraction < 1 and normal.Y > 0 then
			s.surfContact = true
			s.surfNormal = normal
		end
	else
		s.onGround = true
		s.pos = s.pos + (down - s.pos) * fraction
	end
	return wasGround
end

local function stayOnGround(s)
	local up = s.pos + Vector3.new(0, 2 * K, 0)
	local f1 = s.trace(s.pos, up)
	local start = s.pos + (up - s.pos) * f1
	local goal = Vector3.new(s.pos.X, s.pos.Y - P.stepSize, s.pos.Z)
	local f, n = s.trace(start, goal)
	if f > 0 and f < 1 and n and n.Y >= P.groundNormalY then
		local landed = start + (goal - start) * f
		if math.abs(s.pos.Y - landed.Y) > 0.03 * K then
			s.pos = landed
		end
	end
end

local function stepMove(s, dt)
	local startPos, startVel = s.pos, s.vel
	tryPlayerMove(s, dt)
	local downPos, downVel = s.pos, s.vel
	s.pos, s.vel = startPos, startVel
	local upGoal = startPos + Vector3.new(0, P.stepSize, 0)
	local fu = s.trace(startPos, upGoal)
	local lifted = startPos + (upGoal - startPos) * fu
	s.pos = lifted
	tryPlayerMove(s, dt)
	local dnGoal = s.pos + Vector3.new(0, -(P.stepSize + (lifted.Y - startPos.Y)), 0)
	local fd, dn = s.trace(s.pos, dnGoal)
	s.pos = s.pos + (dnGoal - s.pos) * fd
	if not dn or dn.Y < P.groundNormalY or fd >= 1 then
		s.pos, s.vel = downPos, downVel
		return
	end
	local upPos = s.pos
	local dDown = (downPos.X - startPos.X) ^ 2 + (downPos.Z - startPos.Z) ^ 2
	local dUp = (upPos.X - startPos.X) ^ 2 + (upPos.Z - startPos.Z) ^ 2
	if dDown > dUp then
		s.pos, s.vel = downPos, downVel
	else
		s.vel = Vector3.new(s.vel.X, downVel.Y, s.vel.Z)
	end
end

-- ------------------------------------------------------------------ wish direction

local function wishMove(input)
	local look = input.look
	local fx, fz = look.X, look.Z
	local fl = math.sqrt(fx * fx + fz * fz)
	if fl < 1e-6 then
		return ZERO, 0
	end
	fx, fz = fx / fl, fz / fl
	local rx, rz = -fz, fx -- right = forward x up
	local fm = math.clamp(input.fwd or 0, -1, 1) * P.forwardSpeed
	local sm = math.clamp(input.side or 0, -1, 1) * P.sideSpeed
	local wx, wz = fx * fm + rx * sm, fz * fm + rz * sm
	local ws = math.sqrt(wx * wx + wz * wz)
	local dir = if ws > 1e-6 then Vector3.new(wx / ws, 0, wz / ws) else ZERO
	return dir, math.min(ws, P.maxSpeed)
end

-- ------------------------------------------------------------------ public

function Movement.new(trace, center)
	return {
		trace = trace,
		pos = center,
		vel = ZERO,
		onGround = false,
		jumpHeld = false,
		surfContact = false,
		surfNormal = nil,
		mode = Movement.MODE.AIRBORNE,
	}
end

--- One physics step. input: { fwd, side, jump, look }
function Movement.step(s, input, dt)
	s.surfContact = false
	s.vel = s.vel - Vector3.new(0, P.gravity * 0.5 * dt, 0)
	s.vel = clampVelocity(s.vel)
	if input.jump then
		if s.onGround then -- auto bunny hop: holding jump re-jumps on landing
			s.vel = Vector3.new(s.vel.X, P.jumpImpulse, s.vel.Z)
			s.onGround = false
		end
	end
	if s.onGround then
		s.vel = Vector3.new(s.vel.X, 0, s.vel.Z)
		s.vel = applyFriction(s.vel, dt)
	end
	s.vel = clampVelocity(s.vel)

	local dir, speed = wishMove(input)
	if s.onGround then
		s.vel = Vector3.new(s.vel.X, 0, s.vel.Z)
		s.vel = accelerate(s.vel, dir, speed, P.accelerate, dt)
		s.vel = Vector3.new(s.vel.X, 0, s.vel.Z)
		if horizontalSpeed(s.vel) < 1 * K then
			s.vel = ZERO
		else
			local dest = s.pos + Vector3.new(s.vel.X * dt, 0, s.vel.Z * dt)
			local f = s.trace(s.pos, dest)
			if f >= 1 then
				s.pos = dest
				stayOnGround(s)
			else
				stepMove(s, dt)
				stayOnGround(s)
			end
		end
	else
		s.vel = airAccelerate(s.vel, dir, speed, P.airAccelerate, dt)
		tryPlayerMove(s, dt)
	end

	local was = categorize(s)
	s.vel = clampVelocity(s.vel)
	if not s.onGround then
		s.vel = s.vel - Vector3.new(0, P.gravity * 0.5 * dt, 0)
	else
		s.vel = Vector3.new(s.vel.X, 0, s.vel.Z)
	end
	s.mode = if s.onGround then Movement.MODE.WALKING elseif s.surfContact then Movement.MODE.SURFING else Movement.MODE.AIRBORNE
	return was
end

return Movement
