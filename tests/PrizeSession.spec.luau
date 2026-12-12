local PrizeSession = require(game:GetService("ServerScriptService"):WaitForChild("PrizeSession"))

local distributions = {}
for i = 1, PrizeSession.totalWeight do
	local prize = PrizeSession.pick(i)
	distributions[prize] = (distributions[prize] or 0) + 1
end
assert(
	distributions["Copper Token"] == 60 and distributions["Silver Token"] == 30 and distributions["Gold Token"] == 10
)
assert(PrizeSession.pick(1) == "Copper Token" and PrizeSession.pick(60) == "Copper Token")
assert(PrizeSession.pick(61) == "Silver Token" and PrizeSession.pick(90) == "Silver Token")
assert(PrizeSession.pick(91) == "Gold Token" and PrizeSession.pick(100) == "Gold Token")
for _, ticket in ipairs({ 0, 101, 1.5, 0 / 0, math.huge, "1" }) do
	assert(not pcall(PrizeSession.pick, ticket))
end

local calls = 0
local session = PrizeSession.new(function(low, high)
	assert(low == 1 and high == 100)
	calls += 1
	return calls == 1 and 1 or 100
end)
local function near()
	return true
end
local function far()
	return false
end
for _, invalid in ipairs({ {}, "1", 0, -1, 1.5, 0 / 0, math.huge, 2 ^ 31, 2 }) do
	assert(session:launch(11, invalid, 0, near) == nil)
end
assert(session:launch(11, nil, 0, near) == nil)
assert(session:launch(11, 1, 0, far) == nil and calls == 0)
assert(session:launch(11, 1, 0, near) == "Copper Token")
assert(session:quantity(11, "Copper Token") == 1)
assert(session:launch(11, 2, PrizeSession.cooldown - 0.001, near) == nil)
assert(session:launch(12, 1, 0, near) == "Gold Token")
local edge = PrizeSession.new(function()
	return 1
end)
assert(edge:launch(11, 1, 0, near) == "Copper Token")
assert(edge:launch(11, 2, PrizeSession.cooldown, near) == "Copper Token")
-- A rejoining Player has the same user ID but no prior Player instance.
local rejoinedUserId = 11
assert(session:lastOperation(rejoinedUserId) == 1)
assert(session:launch(rejoinedUserId, 1, 100, near) == nil)
assert(session:quantity(rejoinedUserId, "Copper Token") == 1 and calls == 2)
assert(session:launch(rejoinedUserId, 2, 100, near) == "Gold Token")
assert(session:quantity(11, "Gold Token") == 1 and session:quantity(12, "Gold Token") == 1)
assert(PrizeSession.new(function()
	return 1
end):lastOperation(11) == 0)

print("PrizeSession PASS: weights, bounds, invalid input, cooldown, independent grants, replay and reconnect")
