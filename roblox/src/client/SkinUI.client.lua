--!nocheck
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Skin = require(ReplicatedStorage.Shared.Skin)
local Remotes = ReplicatedStorage:WaitForChild("Remotes")
local SetSkin = Remotes:WaitForChild("SetSkin")
local SkinState = Remotes:WaitForChild("SkinState")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "SkinUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local current = Skin.clean(Skin.DEFAULT)

local button = Instance.new("TextButton")
button.Size = UDim2.fromOffset(120, 36)
button.Position = UDim2.new(0, 12, 0, 12)
button.Text = "SKIN (K)"
button.Font = Enum.Font.Code
button.TextSize = 18
button.TextColor3 = Color3.new(1, 1, 1)
button.BackgroundColor3 = Color3.fromRGB(110, 110, 110)
button.Parent = gui

local panel = Instance.new("ScrollingFrame")
panel.Size = UDim2.fromOffset(330, 420)
panel.Position = UDim2.new(0, 12, 0, 56)
panel.BackgroundColor3 = Color3.fromRGB(40, 40, 44)
panel.BackgroundTransparency = 0.1
panel.CanvasSize = UDim2.fromOffset(0, 0)
panel.AutomaticCanvasSize = Enum.AutomaticSize.Y
panel.ScrollBarThickness = 6
panel.Visible = false
panel.Parent = gui
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 4)
layout.Parent = panel
local pad = Instance.new("UIPadding")
pad.PaddingLeft, pad.PaddingTop, pad.PaddingRight = UDim.new(0, 8), UDim.new(0, 8), UDim.new(0, 8)
pad.Parent = panel

local order = 0
local function nextOrder()
	order += 1
	return order
end

local function heading(text)
	local l = Instance.new("TextLabel")
	l.BackgroundTransparency = 1
	l.Size = UDim2.new(1, 0, 0, 20)
	l.Text = text
	l.Font = Enum.Font.Code
	l.TextSize = 16
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextColor3 = Color3.fromRGB(230, 230, 230)
	l.LayoutOrder = nextOrder()
	l.Parent = panel
end

local function commit()
	SetSkin:FireServer(current)
end

local function row(height)
	local f = Instance.new("Frame")
	f.BackgroundTransparency = 1
	f.Size = UDim2.new(1, 0, 0, height)
	f.LayoutOrder = nextOrder()
	f.Parent = panel
	local g = Instance.new("UIGridLayout")
	g.CellSize = UDim2.fromOffset(32, 28)
	g.CellPadding = UDim2.fromOffset(4, 4)
	g.Parent = f
	return f
end

local refreshers = {}

local function swatches(title, key, palette)
	heading(title)
	local rows = math.ceil(#palette / 8)
	local f = row(rows * 32)
	local buttons = {}
	for i, hex in ipairs(palette) do
		local b = Instance.new("TextButton")
		b.Text = ""
		b.BackgroundColor3 = Color3.fromHex(hex)
		b.BorderSizePixel = 2
		b.LayoutOrder = i
		b.Parent = f
		b.Activated:Connect(function()
			current[key] = i
			for j, o in ipairs(buttons) do
				o.BorderColor3 = if j == i then Color3.new(1, 1, 1) else Color3.new(0, 0, 0)
			end
			commit()
		end)
		buttons[i] = b
	end
	table.insert(refreshers, function()
		for j, o in ipairs(buttons) do
			o.BorderColor3 = if j == current[key] then Color3.new(1, 1, 1) else Color3.new(0, 0, 0)
		end
	end)
end

local function chips(title, key, names, isBool)
	local function value(i)
		return if isBool then i == 2 else i
	end
	local function selected(i)
		return if isBool then (current[key] == true) == (i == 2) else current[key] == i
	end
	heading(title)
	local f = row(math.ceil(#names / 2) * 32)
	f.UIGridLayout.CellSize = UDim2.fromOffset(96, 28)
	local buttons = {}
	for i, name in ipairs(names) do
		local b = Instance.new("TextButton")
		b.Text = name
		b.Font = Enum.Font.Code
		b.TextSize = 14
		b.TextColor3 = Color3.new(1, 1, 1)
		b.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
		b.LayoutOrder = i
		b.Parent = f
		b.Activated:Connect(function()
			current[key] = value(i)
			for j, o in ipairs(buttons) do
				o.BackgroundColor3 = if j == i then Color3.fromRGB(70, 150, 70) else Color3.fromRGB(90, 90, 90)
			end
			commit()
		end)
		buttons[i] = b
	end
	table.insert(refreshers, function()
		for j, o in ipairs(buttons) do
			o.BackgroundColor3 = if selected(j) then Color3.fromRGB(70, 150, 70) else Color3.fromRGB(90, 90, 90)
		end
	end)
end

swatches("Skin tone", "tone", Skin.TONES)
chips("Hair", "hairStyle", Skin.HAIR_STYLES)
swatches("Hair colour", "hairColor", Skin.HAIR)
swatches("Shirt", "shirt", Skin.CLOTHES)
swatches("Pants", "pants", Skin.CLOTHES)
swatches("Shoes", "shoes", Skin.CLOTHES)
chips("Hat", "hat", Skin.HATS)
swatches("Hat colour", "hatColor", Skin.CLOTHES)
chips("Cape", "cape", { "Off", "On" }, true)
swatches("Cape colour", "capeColor", Skin.CLOTHES)

local function refresh()
	for _, r in ipairs(refreshers) do
		r()
	end
end

SkinState.OnClientEvent:Connect(function(skin)
	current = Skin.clean(skin)
	refresh()
end)
refresh()

local function toggle()
	panel.Visible = not panel.Visible
	UserInputService.MouseBehavior = Enum.MouseBehavior.Default
end
button.Activated:Connect(toggle)
UserInputService.InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.K then
		toggle()
	end
end)
