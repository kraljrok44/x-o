--!nocheck
-- FPS Surf (Roblox): run timing, best times, skins and respawns. The movement itself runs on each
-- client (src/client/Controller.client.lua); the server measures the run from the player's position.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")

local Course = require(ReplicatedStorage.Shared.Course)
local Skin = require(ReplicatedStorage.Shared.Skin)
local buildCourse = require(script.Parent.BuildCourse)
local SkinApply = require(script.Parent.SkinApply)

buildCourse()

-- remotes
local remotes = Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = ReplicatedStorage
local function remote(name)
	local r = Instance.new("RemoteEvent")
	r.Name = name
	r.Parent = remotes
	return r
end
local SetSkin = remote("SetSkin")       -- client -> server: the skin the player picked
local SkinState = remote("SkinState")   -- server -> client: the saved skin on join
local RunEvent = remote("RunEvent")     -- server -> client: "start" | "finish", time, isBest
local Restart = remote("Restart")       -- client -> server: the player went back to the start

local store
do
	local ok, ds = pcall(function() return DataStoreService:GetDataStore("FPSSurfV1") end)
	if ok then store = ds end
end

local data = {} -- [player] = { skin = table, best = number|nil, status = "ready" | "running", t0 = number }

local function formatTime(t)
	return string.format("%d:%05.2f", math.floor(t / 60), t % 60)
end

local function load(player)
	local saved
	if store then
		local ok, res = pcall(function() return store:GetAsync("u" .. player.UserId) end)
		if ok then saved = res end
	end
	saved = if type(saved) == "table" then saved else {}
	local d = {
		skin = Skin.clean(saved.skin or Skin.DEFAULT),
		best = if type(saved.best) == "number" and saved.best > 0 then saved.best else nil,
		status = "ready",
		t0 = 0,
		lastSkin = 0,
	}
	data[player] = d
	return d
end

local function save(player)
	local d = data[player]
	if not (store and d) then
		return
	end
	pcall(function()
		store:SetAsync("u" .. player.UserId, { skin = d.skin, best = d.best })
	end)
end

local function setupPlayer(player)
	local d = load(player)
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"
	local best = Instance.new("StringValue")
	best.Name = "Best"
	best.Value = if d.best then formatTime(d.best) else "-"
	best.Parent = stats
	stats.Parent = player

	local function onCharacter(char)
		d.status = "ready"
		SkinApply.apply(char, d.skin)
		SkinState:FireClient(player, d.skin)
	end
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		task.spawn(onCharacter, player.Character)
	end
end

Players.PlayerAdded:Connect(setupPlayer)
for _, p in ipairs(Players:GetPlayers()) do
	task.spawn(setupPlayer, p)
end
Players.PlayerRemoving:Connect(function(player)
	save(player)
	data[player] = nil
end)
game:BindToClose(function()
	for _, p in ipairs(Players:GetPlayers()) do
		save(p)
	end
end)

SetSkin.OnServerEvent:Connect(function(player, skin)
	local d = data[player]
	if not d or os.clock() - d.lastSkin < 0.25 then
		return
	end
	d.lastSkin = os.clock()
	d.skin = Skin.clean(skin)
	if player.Character then
		SkinApply.apply(player.Character, d.skin)
	end
end)

Restart.OnServerEvent:Connect(function(player)
	local d = data[player]
	if d then
		d.status = "ready"
	end
end)

-- run timing: starts when the player leaves the start platform, ends on the finish pad
local P, F = Course.platform, Course.finish
RunService.Heartbeat:Connect(function()
	for player, d in pairs(data) do
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if root then
			local p = root.Position
			local onStart = p.X < P.x1 - 2 and p.Y > P.top - 6
			if onStart then
				d.status = "ready"
			elseif d.status == "ready" then
				d.status = "running"
				d.t0 = os.clock()
				RunEvent:FireClient(player, "start")
			elseif d.status == "running" and p.X >= F.x0 and p.X <= F.x1 and p.Z >= F.z0 and p.Z <= F.z1 and p.Y <= F.top + 8 and p.Y >= F.top - 6 then
				local t = os.clock() - d.t0
				d.status = "done"
				local isBest = d.best == nil or t < d.best
				if isBest then
					d.best = t
					local stat = player:FindFirstChild("leaderstats")
					if stat then
						stat.Best.Value = formatTime(t)
					end
					save(player)
				end
				RunEvent:FireClient(player, "finish", t, isBest)
			end
		end
	end
end)
