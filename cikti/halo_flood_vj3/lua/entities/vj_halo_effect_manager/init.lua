AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include('shared.lua')
/*
	Do not copy or use this entity for your own use. This is a copied entity from my CPTBase that is copyright protected!
*/

function ENT:Initialize()
	self:SetCollisionGroup(COLLISION_GROUP_NONE)
	self:SetMoveType(MOVETYPE_NONE)
	self:SetSolid(SOLID_NONE)
	self:SetPos(Vector(0,0,0))
	self:SetNoDraw(true)
	self:DrawShadow(false)
end

/*
	efm:SetEffectTime(EFDeath)
	efm:SetEffectedEntity(ent)
	efm:SetEffectType("cpthazama/effect_rad")
*/

function ENT:SetEffectTime(time)
	self:SetNWInt("EFtime",time)
	timer.Simple(time,function() if IsValid(self) then self:Remove() end end)
end

function ENT:SetEffectedEntity(ent)
	self:SetNWEntity("EFent",ent)
end

function ENT:GetEffectedEntity()
	return self:GetNWEntity("EFent")
end

function ENT:SetEffectType(ef)
	self:SetNWString("EFType",ef)
end

function ENT:Think()
	if !IsValid(self:GetEffectedEntity()) then
		self:Remove()
	end
end