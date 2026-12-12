local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

if not RunService:IsStudio() or game.PlaceId ~= 0 or game.GameId ~= 0 then
	return
end

local PrizeSession = require(script.Parent:WaitForChild("PrizeSession"))
local random = Random.new()
local session = PrizeSession.new(function(low, high)
	return random:NextInteger(low, high)
end)

local maxDistance = 10
local stage = workspace:WaitForChild("LaunchRevealGreybox"):WaitForChild("Stage reference")
local anchor = Instance.new("Attachment")
anchor.Name = "LauncherAnchor"
anchor.Position = Vector3.new(0, 3, 0)
anchor.Parent = stage
local prompt = Instance.new("ProximityPrompt")
prompt.Name = "LauncherPrompt"
prompt.ActionText = "Launch"
prompt.ObjectText = "Prize launcher"
prompt.MaxActivationDistance = maxDistance
prompt.Parent = anchor

local function syncOperation(player)
	player:SetAttribute("LastLaunchOperation", session:lastOperation(player.UserId))
end

Players.PlayerAdded:Connect(syncOperation)
for _, player in ipairs(Players:GetPlayers()) do
	syncOperation(player)
end

local function canLaunch(player)
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if
		player.Parent ~= Players
		or not prompt.Enabled
		or not stage:IsDescendantOf(workspace)
		or not humanoid
		or humanoid.Health <= 0
		or not root
		or not root:IsA("BasePart")
	then
		return false
	end
	local offset = anchor.WorldPosition - root.Position
	if not (offset.Magnitude <= maxDistance) then
		return false
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { character }
	local hit = workspace:Raycast(root.Position, offset, params)
	return hit == nil or hit.Instance == stage
end

local remote = Instance.new("RemoteEvent")
remote.Name = "LauncherReveal"
remote.OnServerEvent:Connect(function(player, operation, ...)
	if select("#", ...) ~= 0 then
		return
	end
	local prize = session:launch(player.UserId, operation, time(), function()
		return canLaunch(player)
	end)
	if prize then
		syncOperation(player)
		remote:FireClient(player, operation, prize)
	end
end)
remote.Parent = ReplicatedStorage
