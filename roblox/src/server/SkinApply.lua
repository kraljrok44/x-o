--!nocheck
-- Applies a skin to a character: body colours plus blocky hair, hat and cape parts welded on, so every
-- player in the server sees it (the changes happen on the server).
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Skin = require(ReplicatedStorage.Shared.Skin)

local SkinApply = {}

local TAG = "SkinDecor"

local function addPart(character, parent, size, offset, color, material)
	local p = Instance.new("Part")
	p.Name = TAG
	p.Size = size
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.Massless = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.CFrame = parent.CFrame * offset
	local w = Instance.new("WeldConstraint")
	w.Part0 = parent
	w.Part1 = p
	w.Parent = p
	p.Parent = character
	return p
end

local function clearDecor(character)
	for _, c in ipairs(character:GetChildren()) do
		if c.Name == TAG then
			c:Destroy()
		end
	end
end

-- hair and hats are built from boxes sized for the standard R15 head (about 1.2 studs)
local function decorate(character, head, torso, skin)
	local hair = Skin.color(Skin.HAIR, skin.hairColor)
	local hs = skin.hairStyle
	-- Roblox faces -Z, so "back" is +Z in the head's local space
	if hs >= 2 then
		addPart(character, head, Vector3.new(1.35, 0.3, 1.35), CFrame.new(0, 0.7, 0), hair)
		addPart(character, head, Vector3.new(1.35, 0.9, 0.3), CFrame.new(0, 0.2, 0.55), hair)
		addPart(character, head, Vector3.new(0.3, 0.5, 1.0), CFrame.new(0.55, 0.4, 0), hair)
		addPart(character, head, Vector3.new(0.3, 0.5, 1.0), CFrame.new(-0.55, 0.4, 0), hair)
	end
	if hs == 3 then
		addPart(character, head, Vector3.new(1.35, 1.2, 0.3), CFrame.new(0, -0.1, 0.62), hair)
	end
	if hs == 4 then
		for i = -2, 2 do
			addPart(character, head, Vector3.new(0.25, 0.4 + (if i % 2 == 0 then 0.3 else 0), 0.25), CFrame.new(i * 0.26, 0.95, (i % 2) * 0.2), hair)
		end
	end
	local hatColor = Skin.color(Skin.CLOTHES, skin.hatColor)
	local gold = Color3.fromRGB(255, 210, 63)
	local hat = skin.hat
	if hat == 2 then -- cap
		addPart(character, head, Vector3.new(1.4, 0.45, 1.4), CFrame.new(0, 0.78, 0), hatColor)
		addPart(character, head, Vector3.new(1.4, 0.1, 0.7), CFrame.new(0, 0.6, -0.9), hatColor)
	elseif hat == 3 then -- beanie
		addPart(character, head, Vector3.new(1.4, 0.6, 1.4), CFrame.new(0, 0.82, 0), hatColor)
		addPart(character, head, Vector3.new(0.35, 0.3, 0.35), CFrame.new(0, 1.25, 0), hatColor)
	elseif hat == 4 then -- crown
		addPart(character, head, Vector3.new(1.4, 0.25, 1.4), CFrame.new(0, 0.72, 0), gold, Enum.Material.Metal)
		for _, o in ipairs({ { -0.5, -0.5 }, { 0.5, -0.5 }, { -0.5, 0.5 }, { 0.5, 0.5 }, { 0, -0.6 }, { 0, 0.6 } }) do
			addPart(character, head, Vector3.new(0.25, 0.4, 0.25), CFrame.new(o[1], 1.0, o[2]), gold, Enum.Material.Metal)
		end
	elseif hat == 5 then -- top hat
		addPart(character, head, Vector3.new(2.0, 0.1, 2.0), CFrame.new(0, 0.65, 0), hatColor)
		addPart(character, head, Vector3.new(1.2, 1.0, 1.2), CFrame.new(0, 1.2, 0), hatColor)
		addPart(character, head, Vector3.new(1.22, 0.2, 1.22), CFrame.new(0, 0.85, 0), Color3.fromRGB(30, 30, 30))
	end
	if skin.cape and torso then
		addPart(character, torso, Vector3.new(1.8, 2.4, 0.15), CFrame.new(0, -0.1, 0.62) * CFrame.Angles(math.rad(6), 0, 0), Skin.color(Skin.CLOTHES, skin.capeColor))
	end
end

function SkinApply.apply(character, rawSkin)
	local skin = Skin.clean(rawSkin)
	local humanoid = character:WaitForChild("Humanoid", 10)
	if not humanoid then
		return
	end
	local desc = Instance.new("HumanoidDescription")
	local tone = Skin.color(Skin.TONES, skin.tone)
	local shirt = Skin.color(Skin.CLOTHES, skin.shirt)
	local pants = Skin.color(Skin.CLOTHES, skin.pants)
	desc.HeadColor = tone
	desc.TorsoColor = shirt
	desc.LeftArmColor = shirt
	desc.RightArmColor = shirt
	desc.LeftLegColor = pants
	desc.RightLegColor = pants
	-- an empty description also removes the player's own clothes and accessories: everybody is blocky
	local ok = pcall(function()
		humanoid:ApplyDescription(desc)
	end)
	if not ok then
		return
	end
	local shoes = Skin.color(Skin.CLOTHES, skin.shoes)
	for _, name in ipairs({ "LeftFoot", "RightFoot" }) do
		local foot = character:FindFirstChild(name)
		if foot then
			foot.Color = shoes
		end
	end
	for _, name in ipairs({ "LeftHand", "RightHand" }) do
		local hand = character:FindFirstChild(name)
		if hand then
			hand.Color = tone
		end
	end
	clearDecor(character)
	local head = character:FindFirstChild("Head")
	local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
	if head then
		decorate(character, head, torso, skin)
	end
end

return SkinApply
