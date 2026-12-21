--!nocheck
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local Remotes = ReplicatedStorage:WaitForChild("Remotes")

local gui = Instance.new("ScreenGui")
gui.Name = "SurfHud"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

local function label(name, size, pos, anchor, textSize)
	local l = Instance.new("TextLabel")
	l.Name = name
	l.BackgroundTransparency = 1
	l.Size = size
	l.Position = pos
	l.AnchorPoint = anchor
	l.Font = Enum.Font.Code
	l.TextSize = textSize
	l.TextColor3 = Color3.new(1, 1, 1)
	l.TextStrokeTransparency = 0.3
	l.Text = ""
	l.Parent = gui
	return l
end

local timer = label("Timer", UDim2.fromOffset(300, 50), UDim2.fromScale(0.5, 0.04), Vector2.new(0.5, 0), 40)
local sub = label("Sub", UDim2.fromOffset(500, 24), UDim2.fromScale(0.5, 0.04), Vector2.new(0.5, 0), 16)
sub.Position = UDim2.new(0.5, 0, 0.04, 48)
local speed = label("Speed", UDim2.fromOffset(300, 60), UDim2.fromScale(0.5, 0.88), Vector2.new(0.5, 0), 44)
local hint = label("Hint", UDim2.fromOffset(760, 24), UDim2.fromScale(0.5, 0.97), Vector2.new(0.5, 1), 14)
hint.Text = "A / D: hold toward the ramp   Mouse: steer   Space: jump   R: restart"
hint.TextTransparency = 0.25

local function fmt(t)
	return string.format("%d:%05.2f", math.floor(t / 60), t % 60)
end

local running, t0, best = false, 0, nil
sub.Text = "Walk off the platform to start the clock"
Remotes:WaitForChild("RunEvent").OnClientEvent:Connect(function(kind, t, isBest)
	if kind == "start" then
		running, t0 = true, os.clock()
		sub.Text = ""
	elseif kind == "finish" then
		running = false
		timer.Text = fmt(t)
		best = if isBest then t else best
		sub.Text = if isBest then "NEW BEST!  press R to try again" else "Finished.  press R to try again"
	end
end)
Remotes:WaitForChild("Restart") -- exists once the server is ready
player:GetAttributeChangedSignal("SurfSpeed")
RunService.RenderStepped:Connect(function()
	if running then
		timer.Text = fmt(os.clock() - t0)
	elseif timer.Text == "" then
		timer.Text = "0:00.00"
	end
	speed.Text = string.format("%d", player:GetAttribute("SurfSpeed") or 0)
end)

-- pressing R sends the player back: show the start screen again
game:GetService("UserInputService").InputBegan:Connect(function(input, processed)
	if not processed and input.KeyCode == Enum.KeyCode.R then
		running = false
		timer.Text = "0:00.00"
		sub.Text = "Walk off the platform to start the clock"
	end
end)
