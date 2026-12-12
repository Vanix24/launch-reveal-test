local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

if not RunService:IsStudio() or game.PlaceId ~= 0 or game.GameId ~= 0 then
	return
end

local scene = Instance.new("Folder")
scene.Name = "LaunchRevealGreybox"

local floor = Instance.new("Part")
floor.Name = "Test floor"
floor.Anchored = true
floor.Size = Vector3.new(72, 2, 48)
floor.Position = Vector3.new(0, -1, 0)
floor.Color = Color3.fromRGB(82, 88, 95)
floor.Parent = scene

local spawnPoint = Instance.new("SpawnLocation")
spawnPoint.Name = "Neutral spawn"
spawnPoint.Anchored = true
spawnPoint.Neutral = true
spawnPoint.Duration = 0
spawnPoint.Size = Vector3.new(8, 1, 8)
spawnPoint.Position = Vector3.new(0, 0.5, 16)
spawnPoint.Color = Color3.fromRGB(161, 179, 195)
spawnPoint.Parent = scene

local reference = Instance.new("Part")
reference.Name = "Stage reference"
reference.Anchored = true
reference.Size = Vector3.new(16, 1, 12)
reference.Position = Vector3.new(0, 0.5, -10)
reference.Color = Color3.fromRGB(147, 123, 86)
reference.Parent = scene

scene.Parent = Workspace
