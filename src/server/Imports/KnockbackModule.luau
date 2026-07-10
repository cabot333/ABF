local KnockbackModule = {}

local debris = game:GetService("Debris")

local flingTime = .15

function KnockbackModule:Apply(attacker: Model, target: Model, strength: number)
	
	local hrp = target.HumanoidRootPart
	
	local dir = (target:GetPivot().Position - attacker:GetPivot().Position).Unit
	
	local att0 = Instance.new("Attachment")
	att0.Parent = hrp
	
	local linV = Instance.new("LinearVelocity")
	linV.Attachment0 = att0
	linV.Parent = hrp
	linV.MaxForce = math.huge
	linV.VectorVelocity = dir * strength + Vector3.new(0, 30, 0)
	
	debris:AddItem(linV, flingTime)
	debris:AddItem(att0, flingTime)
	
end

return KnockbackModule
