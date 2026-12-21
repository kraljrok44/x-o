--!nocheck
-- Custom first-person movement: the Humanoid is switched off and the Source-style surf movement
-- (src/shared/Movement.lua) drives the character. The client owns its character, so the position is
-- replicated to everybody by Roblox as usual.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Movement = require(ReplicatedStorage.Shared.Movement)
local Course = require(ReplicatedStorage.Shared.Course)
local Remotes = ReplicatedStorage:WaitForChild("Remotes")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local courseFolder = workspace:WaitForChild("Course")

player.CameraMode = Enum.CameraMode.LockFirstPerson
player.CameraMinZoomDistance = 0.5
player.CameraMaxZoomDistance = 0.5

local K = Movement.K
local HULL = Movement.HULL
local SKIN = 0.05 -- studs kept between the hull and a surface
local hullHalfY = HULL.Y / 2

local castParams = RaycastParams.new()
castParams.FilterType = Enum.RaycastFilterType.Include
castParams.FilterDescendantsInstances = { courseFolder }
local overlapParams = OverlapParams.new()
overlapParams.FilterType = Enum.RaycastFilterType.Include
overlapParams.FilterDescendantsInstances = { courseFolder }

local function trace(from, to)
	local delta = to - from
	local len = delta.Magnitude
	if len < 1e-5 then
		return 1, nil
	end
	local result = workspace:Blockcast(CFrame.new(from), HULL, delta, castParams)
	if not result then
		return 1, nil
	end
	local f = (result.Distance - SKIN) / len
	if f >= 1 then
		return 1, nil
	end
	return math.max(0, f), result.Normal
end

local state, character, humanoid, root, feetOffset
local spawnCenter = Vector3.new(Course.spawn.X, Course.platform.top + hullHalfY + 0.05, Course.spawn.Z)

local function setupCharacter(char)
	character = char
	humanoid = char:WaitForChild("Humanoid")
	root = char:WaitForChild("HumanoidRootPart")
	humanoid.PlatformStand = true
	humanoid.AutoRotate = false
	-- distance from the hull's centre to the root part, so the feet stand on the surface
	feetOffset = humanoid.HipHeight + root.Size.Y / 2 - hullHalfY
	state = Movement.new(trace, spawnCenter)
	state.look = Vector3.new(1, 0, 0)
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") then
			d.CanCollide = false
		end
	end
end

if player.Character then
	setupCharacter(player.Character)
end
player.CharacterAdded:Connect(setupCharacter)

local function toSpawn()
	state.pos = spawnCenter
	state.vel = Vector3.new(0, 0, 0)
	state.onGround = false
	Remotes.Restart:FireServer()
end

local function down(key)
	return UserInputService:IsKeyDown(key)
end

UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.R and state then
		toSpawn()
	end
end)

local STEP = 1 / 100
local acc = 0

RunService:BindToRenderStep("SurfMovement", Enum.RenderPriority.Character.Value + 1, function(dt)
	if not (state and root and root.Parent and humanoid and humanoid.Health > 0) then
		return
	end
	-- the Humanoid re-enables collisions on some parts: keep the main ones off
	for _, n in ipairs({ "HumanoidRootPart", "UpperTorso", "LowerTorso", "Head", "Torso" }) do
		local p = character:FindFirstChild(n)
		if p then
			p.CanCollide = false
		end
	end
	local lookVec = camera.CFrame.LookVector
	local input = {
		fwd = (if down(Enum.KeyCode.W) then 1 else 0) - (if down(Enum.KeyCode.S) then 1 else 0),
		side = (if down(Enum.KeyCode.D) then 1 else 0) - (if down(Enum.KeyCode.A) then 1 else 0),
		jump = down(Enum.KeyCode.Space),
		look = lookVec,
	}
	-- if the hull ever starts inside a surface (shape casts ignore what they start in), lift it out
	if #workspace:GetPartBoundsInBox(CFrame.new(state.pos), HULL - Vector3.new(0.2, 0.2, 0.2), overlapParams) > 0 then
		state.pos = state.pos + Vector3.new(0, 0.6, 0)
		state.vel = Vector3.new(state.vel.X, math.max(state.vel.Y, 0), state.vel.Z)
	end
	acc = math.min(acc + dt, 0.1)
	while acc >= STEP do
		acc -= STEP
		Movement.step(state, input, STEP)
	end
	if state.pos.Y < Course.finish.top - 60 then
		toSpawn()
	end
	local pos = Vector3.new(state.pos.X, state.pos.Y + feetOffset, state.pos.Z)
	local flat = Vector3.new(lookVec.X, 0, lookVec.Z)
	if flat.Magnitude > 1e-3 then
		root.CFrame = CFrame.lookAt(pos, pos + flat)
	else
		root.CFrame = CFrame.new(pos)
	end
	root.AssemblyLinearVelocity = state.vel
	root.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	player:SetAttribute("SurfSpeed", math.sqrt(state.vel.X ^ 2 + state.vel.Z ^ 2) / K) -- Source units/s for the HUD
end)
