local CharacterManager = {}

CharacterManager.characters = {}

function CharacterManager:SetCharacter(player: Player, character: string)
	self.characters[player.UserId] = character	
end

function CharacterManager:GetCharacter(player: Player)
	return self.characters[player.UserId]
end

return CharacterManager
