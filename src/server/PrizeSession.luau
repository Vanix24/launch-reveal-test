local PrizeSession = {}

local prizes = {
	{ name = "Copper Token", weight = 60 },
	{ name = "Silver Token", weight = 30 },
	{ name = "Gold Token", weight = 10 },
}
local totalWeight = 0
for _, prize in ipairs(prizes) do
	totalWeight += prize.weight
end
PrizeSession.totalWeight = totalWeight
PrizeSession.cooldown = 2

function PrizeSession.pick(ticket)
	assert(type(ticket) == "number" and ticket % 1 == 0 and ticket >= 1 and ticket <= totalWeight)
	for _, prize in ipairs(prizes) do
		ticket -= prize.weight
		if ticket <= 0 then
			return prize.name
		end
	end
end

function PrizeSession.new(nextTicket)
	local records = {}
	local session = {}

	function session:lastOperation(userId)
		local record = records[userId]
		return record and record.operation or 0
	end

	function session:quantity(userId, prize)
		local record = records[userId]
		return record and record.inventory[prize] or 0
	end

	-- The authorization callback and grant run synchronously. Keep the record
	-- for the lifetime of the server so reconnecting cannot replay a grant.
	function session:launch(userId, operation, now, isEligible)
		if type(operation) ~= "number" or operation % 1 ~= 0 or operation < 1 or operation > 2 ^ 31 - 1 then
			return nil
		end
		local record = records[userId]
		local previous = record and record.operation or 0
		if operation ~= previous + 1 or (record and now - record.at < PrizeSession.cooldown) or not isEligible() then
			return nil
		end

		local prize = PrizeSession.pick(nextTicket(1, totalWeight))
		record = record or { inventory = {} }
		record.operation = operation
		record.at = now
		record.inventory[prize] = (record.inventory[prize] or 0) + 1
		records[userId] = record
		return prize
	end

	return session
end

return PrizeSession
