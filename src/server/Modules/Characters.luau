local Characters = {
	
	Test = {
		Moves = {
			[4] = {
				Name = "jump",
				Damage = 40,
				Cooldown = 20,
				Animation = nil,
				Sound = nil,
				Hitbox = Vector3.new(5, 5, 5),
				Ragdolls = true,
				RagdollDuration = 1.5,
				KnockbackStrength = 20,
				StartupDelay = 0.5, -- temp, change later with anim
				
				Type = "AerialSlam",
				JumpForce = Vector3.new(0, 20, 0),
				JumpDuration = 0.5,
			},
			
		},
		
		Ultimate = {
			
		}
	},
	
	
	
}



return Characters