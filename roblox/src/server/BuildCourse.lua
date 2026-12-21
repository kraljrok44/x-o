--!nocheck
-- Builds the course out of Parts at server start. Everything lives in workspace.Course so the client
-- movement code can cast against just that folder.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Course = require(ReplicatedStorage.Shared.Course)

local function part(parent, name, size, cframe, color, material)
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored = true
	p.Size = size
	p.CFrame = cframe
	p.Color = color
	p.Material = material
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = parent
	return p
end

return function()
	local old = workspace:FindFirstChild("Course")
	if old then
		old:Destroy()
	end
	local folder = Instance.new("Folder")
	folder.Name = "Course"
	folder.Parent = workspace

	local P = Course.platform
	local platform = part(
		folder, "StartPlatform",
		Vector3.new(P.x1 - P.x0, 4, P.z1 - P.z0),
		CFrame.new((P.x0 + P.x1) / 2, P.top - 2, (P.z0 + P.z1) / 2),
		Color3.fromRGB(98, 160, 72), Enum.Material.Grass
	)
	-- low walls so nobody walks off the back or the sides by accident
	local wallColor = Color3.fromRGB(120, 120, 124)
	part(folder, "WallBack", Vector3.new(2, 10, P.z1 - P.z0), CFrame.new(P.x0 - 1, P.top + 5, (P.z0 + P.z1) / 2), wallColor, Enum.Material.Cobblestone)
	part(folder, "WallLeft", Vector3.new(P.x1 - P.x0, 10, 2), CFrame.new((P.x0 + P.x1) / 2, P.top + 5, P.z0 - 1), wallColor, Enum.Material.Cobblestone)
	part(folder, "WallRight", Vector3.new(P.x1 - P.x0, 10, 2), CFrame.new((P.x0 + P.x1) / 2, P.top + 5, P.z1 + 1), wallColor, Enum.Material.Cobblestone)

	local t = math.rad(Course.tiltDeg)
	local W, L, thick = Course.slopeWidth, Course.length, Course.thick
	for i, s in ipairs(Course.sections) do
		-- the high edge is (x0, topY, zHigh); the slope falls toward dir * Z
		local hz, hy = s.dir * W * math.cos(t), -W * math.sin(t)
		local ny, nz = math.cos(t), s.dir * math.sin(t) -- surface normal (y, z)
		local cx, cy, cz = s.x0 + L / 2, s.topY + hy / 2 - ny * thick / 2, s.zHigh + hz / 2 - nz * thick / 2
		local shade = 150 + (i % 2) * 24
		local ramp = part(
			folder, "Ramp" .. i, Vector3.new(L, thick, W),
			CFrame.new(cx, cy, cz) * CFrame.Angles(s.dir * t, 0, 0),
			Color3.fromRGB(shade, 120, 230), Enum.Material.Slate
		)
		ramp.Friction = 0
	end

	local F = Course.finish
	local finish = part(
		folder, "FinishPad", Vector3.new(F.x1 - F.x0, 4, F.z1 - F.z0),
		CFrame.new((F.x0 + F.x1) / 2, F.top - 2, (F.z0 + F.z1) / 2),
		Color3.fromRGB(255, 210, 63), Enum.Material.Neon
	)
	local sign = part(
		folder, "FinishSign", Vector3.new(F.x1 - F.x0, 14, 2),
		CFrame.new((F.x0 + F.x1) / 2, F.top + 7, F.z1 - 1), Color3.fromRGB(40, 40, 46), Enum.Material.SmoothPlastic
	)
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.Parent = sign
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = "FINISH"
	label.TextScaled = true
	label.Font = Enum.Font.Code
	label.TextColor3 = Color3.fromRGB(255, 210, 63)
	label.Parent = gui

	local spawn = Instance.new("SpawnLocation")
	spawn.Name = "Spawn"
	spawn.Anchored = true
	spawn.Neutral = true
	spawn.Duration = 0
	spawn.Transparency = 1
	spawn.CanCollide = false
	spawn.Size = Vector3.new(6, 1, 6)
	spawn.Position = Vector3.new(Course.spawn.X, P.top + 0.5, Course.spawn.Z)
	spawn.Parent = folder

	-- the course is the only thing in the world: a sky colour instead of the default baseplate
	local lighting = game:GetService("Lighting")
	lighting.ClockTime = 14
	lighting.Ambient = Color3.fromRGB(120, 120, 130)
	return folder, platform, finish
end
