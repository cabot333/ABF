local CooldownManager = {}

CooldownManager.cooldowns = {}

function CooldownManager:StartCooldown(player: Player, key: string, duration: number)
	
	local userId = player.UserId
	
	self.cooldowns[userId] = self.cooldowns[userId] or {}
	
	self.cooldowns[userId][key] = os.clock() + duration
	
end

function CooldownManager:CanUse(player: Player, key: string): boolean
	
	local userId = player.UserId
	
	if not self.cooldowns[userId] then return true end
	
	local cooldownEnd = self.cooldowns[userId][key]
	
	if not cooldownEnd then return true end
	
	return os.clock() >= cooldownEnd
	
end

function CooldownManager:RemovePlayer(player: Player)
	self.cooldowns[player.UserId] = nil
end

return CooldownManager
