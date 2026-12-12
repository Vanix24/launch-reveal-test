local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

if not RunService:IsStudio() or game.PlaceId ~= 0 or game.GameId ~= 0 then
	return
end

local player = Players.LocalPlayer
local remote = ReplicatedStorage:WaitForChild("LauncherReveal")
local stage = workspace:WaitForChild("LaunchRevealGreybox"):WaitForChild("Stage reference")
local prompt = stage:WaitForChild("LauncherAnchor"):WaitForChild("LauncherPrompt")

local gui = Instance.new("ScreenGui")
gui.Name = "PrizeReveal"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local label = Instance.new("TextLabel")
label.Name = "Prize"
label.AnchorPoint = Vector2.new(0.5, 0)
label.Position = UDim2.new(0.5, 0, 0, 12)
label.Size = UDim2.new(0.9, 0, 0, 44)
label.BackgroundColor3 = Color3.fromRGB(35, 39, 44)
label.TextColor3 = Color3.fromRGB(255, 237, 191)
label.Font = Enum.Font.GothamBold
label.TextSize = 18
label.Visible = false
label.Parent = gui

local lastShown = 0
remote.OnClientEvent:Connect(function(operation, prize)
	lastShown = operation
	label.Text = "Prize earned: " .. prize
	label.Visible = true
	task.delay(3, function()
		if lastShown == operation then
			label.Visible = false
		end
	end)
end)

prompt.Triggered:Connect(function()
	local previous = player:GetAttribute("LastLaunchOperation")
	if previous ~= nil then
		remote:FireServer(previous + 1)
	end
end)
