AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2017 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = "models/cpthazama/halo3/flood_tank.mdl" -- Leave empty if using more than one model
ENT.StartHealth = 1000
ENT.HullType = HULL_HUMAN
ENT.GibOnDeathFilter = false -- Old: GibOnDeathDamagesTable = {"All"}
ENT.RandomSpitChance = 8500
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.VJ_NPC_Class = {"CLASS_FLOOD","CLASS_PARASITE"}
ENT.BloodColor = VJ.BLOOD_COLOR_YELLOW
ENT.BloodParticle = {"cpt_blood_flood"} -- Particle that the SNPC spawns when it's damaged

ENT.ControllerParams = {
    CameraMode = 2, -- Sets the default camera mode | 1 = Third Person, 2 = First Person
    ThirdP_Offset = Vector(0, 0, 0), -- The offset for the controller when the camera is in third person
    FirstP_Bone = "head", -- If left empty, the base will attempt to calculate a position for first person
    FirstP_Offset = Vector(3, 0, 3), -- The offset for the controller when the camera is in first person
}

ENT.HasMeleeAttackKnockBack = true -- If true, it will cause a knockback to its enemy
-- Knockback velocity (old MeleeAttackKnockBack_Forward1/2, Up1/2, Right1/2 = 350/450, 220/220, 0/0)
function ENT:MeleeAttackKnockbackVelocity(ent)
	return self:GetForward() *math.random(350,450) +self:GetUp() *math.random(220,220) +self:GetRight() *math.random(0,0)
end

ENT.HasMeleeAttack = true -- Should the SNPC have a melee attack?
ENT.AnimTbl_MeleeAttack = {ACT_MELEE_ATTACK1,ACT_MELEE_ATTACK2} -- Melee Attack Animations
ENT.MeleeAttackDistance = 120 -- How close does it have to be until it attacks?
ENT.MeleeAttackDamageDistance = 80 -- VJ Base 2.x default (3.x auto-calculates it), kept so the "behind me" check works like before
-- ENT.NextMeleeAttackTime = 0
ENT.NextAnyAttackTime_Melee = false
ENT.TimeUntilMeleeAttackDamage = false -- This counted in seconds | This calculates the time until it hits something
ENT.MeleeAttackDamageType = DMG_SLASH -- Type of Damage
ENT.HasFootstepSounds = false -- Should the SNPC make a footstep sound when it's moving?
-- ====== Sound File Paths ====== --
-- Leave blank if you don't want any sounds to play
ENT.SoundTbl_MeleeAttackMiss = {
	"vj_halo3flood/shared/melee_swish1.wav",
	"vj_halo3flood/shared/melee_swish3.wav",
	"vj_halo3flood/shared/melee_swish5.wav",
	"vj_halo3flood/shared/melee_swish6.wav",
	"vj_halo3flood/shared/melee_swish7.wav",
	"vj_halo3flood/shared/melee_swish8.wav",
}
ENT.SoundTbl_Idle = {
	"vj_halo3flood/tank/hrdfoe11.mp3",
	"vj_halo3flood/tank/hrdfoe13.mp3",
	"vj_halo3flood/tank/hrdfoe15.mp3",
	"vj_halo3flood/tank/hrdfoe7.mp3",
	"vj_halo3flood/tank/hrdfoe9.mp3",
}
ENT.SoundTbl_Spew = {
	"vj_halo3flood/tank/tank_spew_5sec1.wav",
	"vj_halo3flood/tank/tank_spew_5sec2.wav",
	"vj_halo3flood/tank/tank_spew_5sec3.wav",
}
ENT.SoundTbl_MeleeAttackExtra = {
	"vj_halo3flood/tank/tank_melee_hit10.wav",
	"vj_halo3flood/tank/tank_melee_hit11.wav",
	"vj_halo3flood/tank/tank_melee_hit12.wav",
	"vj_halo3flood/tank/tank_melee_hit7.wav",
	"vj_halo3flood/tank/tank_melee_hit8.wav",
	"vj_halo3flood/tank/tank_melee_hit9.wav",
}
ENT.SoundTbl_Alert = {
	"vj_halo3flood/tank/charge1.mp3",
	"vj_halo3flood/tank/charge2.mp3",
	"vj_halo3flood/tank/charge3.mp3",
	"vj_halo3flood/tank/charge4.mp3",
	"vj_halo3flood/tank/charge5.mp3"
}
ENT.SoundTbl_CombatIdle = {
	"vj_halo3flood/tank/foundfoe1.mp3",
	"vj_halo3flood/tank/foundfoe2.mp3",
	"vj_halo3flood/tank/foundfoe3.mp3",
	"vj_halo3flood/tank/foundfoe4.mp3",
	"vj_halo3flood/tank/foundfoe5.mp3",
	"vj_halo3flood/tank/foundfoe6.mp3",
	"vj_halo3flood/tank/foundfoe7.mp3",
	"vj_halo3flood/tank/foundfoe8.mp3",
}
ENT.SoundTbl_BeforeMeleeAttack = {
	"vj_halo3flood/tank/melee1.mp3",
	"vj_halo3flood/tank/melee2.mp3",
	"vj_halo3flood/tank/melee3.mp3",
	"vj_halo3flood/tank/melee4.mp3",
	"vj_halo3flood/tank/melee5.mp3",
	"vj_halo3flood/tank/melee6.mp3",
	"vj_halo3flood/tank/melee7.mp3",
	"vj_halo3flood/tank/melee8.mp3",
	"vj_halo3flood/tank/melee9.mp3",
	"vj_halo3flood/tank/melee10.mp3",
}
ENT.SoundTbl_Pain = {
	"vj_halo3flood/tank/pain1.mp3",
	"vj_halo3flood/tank/pain2.mp3",
	"vj_halo3flood/tank/pain3.mp3",
	"vj_halo3flood/tank/pain4.mp3",
	"vj_halo3flood/tank/pain5.mp3",
	"vj_halo3flood/tank/pain6.mp3",
	"vj_halo3flood/tank/pain7.mp3",
	"vj_halo3flood/tank/pain8.mp3",
	"vj_halo3flood/tank/pain9.mp3",
	"vj_halo3flood/tank/pain10.mp3",
	"vj_halo3flood/tank/pain11.mp3",
	"vj_halo3flood/tank/pain12.mp3",
}
ENT.SoundTbl_Death = {
	"vj_halo3flood/tank/dth1.mp3",
	"vj_halo3flood/tank/dth2.mp3",
	"vj_halo3flood/tank/dth3.mp3",
	"vj_halo3flood/tank/dth4.mp3",
	"vj_halo3flood/tank/dth5.mp3",
	"vj_halo3flood/tank/dth6.mp3",
	"vj_halo3flood/tank/dth7.mp3",
	"vj_halo3flood/tank/dth8.mp3",
	"vj_halo3flood/tank/dth9.mp3",
	"vj_halo3flood/tank/dth10.mp3",
	"vj_halo3flood/tank/dth11.mp3",
	"vj_halo3flood/tank/dth12.mp3",
	"vj_halo3flood/tank/dth13.mp3",
}
ENT.SoundTbl_Thud = {
	"vj_halo3flood/tank/tank_melee_hit10.wav",
	"vj_halo3flood/tank/tank_melee_hit11.wav",
	"vj_halo3flood/tank/tank_melee_hit12.wav",
	"vj_halo3flood/tank/tank_melee_hit7.wav",
	"vj_halo3flood/tank/tank_melee_hit8.wav",
	"vj_halo3flood/tank/tank_melee_hit9.wav",
}
ENT.SoundTbl_FootStep = {
	"vj_halo3flood/tank/longmove1.wav",
	"vj_halo3flood/tank/longmove2.wav",
	"vj_halo3flood/tank/longmove3.wav",
	"vj_halo3flood/tank/longmove4.wav",
	"vj_halo3flood/tank/longmove5.wav",
	"vj_halo3flood/tank/longmove6.wav",
	"vj_halo3flood/tank/longmove7.wav",
	"vj_halo3flood/tank/longmove8.wav",
	"vj_halo3flood/tank/longmove9.wav",
	"vj_halo3flood/tank/longmove10.wav",
	"vj_halo3flood/tank/longmove11.wav",
	"vj_halo3flood/tank/longmove12.wav",
	"vj_halo3flood/tank/longmove13.wav",
	"vj_halo3flood/tank/longmove14.wav",
	"vj_halo3flood/tank/longmove15.wav",
}
ENT.SoundTbl_Impact = {
	"vj_halo3flood/damage01.mp3",
	"vj_halo3flood/damage02.mp3",
	"vj_halo3flood/damage03.mp3",
}
ENT.PureType = "tank"
ENT.Default = VJ_MOVETYPE_GROUND
ENT.MeleeAttackAnimationFaceEnemy = false
ENT.EntitiesToNoCollide = {"npc_vj_flood_infection"}
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HandleGibOnDeath(dmginfo,hitgroup)
	local bloodeffect = EffectData()
	bloodeffect:SetOrigin(self:GetPos() +self:OBBCenter())
	bloodeffect:SetColor(VJ.Color2Byte(Color(255,221,35)))
	bloodeffect:SetScale(120)
	util.Effect("VJ_Blood1",bloodeffect)
	
	local bloodspray = EffectData()
	bloodspray:SetOrigin(self:GetPos() +self:OBBCenter())
	bloodspray:SetScale(8)
	bloodspray:SetFlags(3)
	bloodspray:SetColor(1)
	util.Effect("bloodspray",bloodspray)
	util.Effect("bloodspray",bloodspray)
	self:CreateGibEntity("obj_vj_gib","UseAlien_Small")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Small")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Small")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	self:CreateGibEntity("obj_vj_gib","UseAlien_Big")
	
	VJ.EmitSound(self,"vj_halo3flood/explode0" .. math.random(1,2) .. ".mp3",85)
	return true
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Init()
	self:SetCollisionBounds(Vector(26,26,85),Vector(-26,-26,0))
	self.IsBlocking = false
	self.Transforming = false
	self.NextSpitT = CurTime() +math.Rand(8,20)
	if GetConVarNumber("vj_halo_transform") == 1 then
		self.NextTransformT = CurTime() +math.Rand(15,20)
	else
		self.NextTransformT = CurTime() +999999999
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnInput(key,activator,caller,data)
	if key == "event_mattack" then
		self.MeleeAttackDamage = 90
		self.MeleeAttackDamageDistance = 160
		if self.AttackAnim == ACT_GESTURE_MELEE_ATTACK1 then
			VJ.EmitSound(self,self.SoundTbl_Thud,85,100)
			util.ScreenShake(self:GetPos(),10,100,0.5,400)
		end
		self:ExecuteMeleeAttack()
	end
	if key == "event_pattack" then
		self.MeleeAttackDamage = 70
		self.MeleeAttackDamageDistance = 160
		self:ExecuteMeleeAttack()
	end
	if key == "event_particle small" then
		self:EmitSound("physics/flesh/flesh_bloody_break.wav",math.random(65,75),math.random(85,100))
		for i = 1,math.random(1,3) do
			ParticleEffect("cpt_blood_flood",self:GetPos() +self:OBBCenter() +self:GetRight() *math.Rand(-5 *i,5 *i) +self:GetForward() *math.Rand(-5 *i,5 *i),Angle(math.Rand(0,360),math.Rand(0,360),math.Rand(0,360)),nil)
		end
	end
	if key == "event_particle big" then
		self:EmitSound("physics/flesh/flesh_bloody_break.wav",math.random(80,95),math.random(85,100))
		for i = 1,self:GetBoneCount() -1 do
			ParticleEffect("cpt_blood_flood",self:GetBonePosition(i),Angle(math.Rand(0,360),math.Rand(0,360),math.Rand(0,360)),nil)
		end
	end
	if key == "event_infection" then
		VJ.EmitSound(self,self.SoundTbl_FootStep,85,100)
		self:EmitSound("physics/flesh/flesh_bloody_break.wav",math.random(65,75),math.random(85,100))
		local fMin = 300
		local fMax = 450
		local fTurn = 250
		local count = self.VJ_EnhancedFlood && 2 or 1
		for i = 1,count do
			local flood = ents.Create("npc_vj_flood_infection")
			flood:SetPos(self:GetAttachment(1).Pos)
			flood:SetAngles(self:GetAngles())
			flood:Spawn()
			flood:Activate()
			constraint.NoCollide(flood,self,0,0)
			flood:SetGroundEntity(NULL)
			flood:SetVelocity(((self:GetPos() +self:OBBCenter() +self:GetForward() *300) -(self:GetAttachment(1).Pos)):GetNormal() *math.Rand(fMin,fMax) +self:GetRight() *math.Rand(-fTurn,fTurn))
			ParticleEffect("GrubBlood",self:GetAttachment(1).Pos,self:GetAttachment(1).Ang,nil)
			ParticleEffect("GrubBlood",self:GetAttachment(1).Pos,self:GetAttachment(1).Ang,nil)
			ParticleEffect("cpt_blood_flood",self:GetAttachment(1).Pos,self:GetAttachment(1).Ang,nil)
			ParticleEffect("cpt_blood_flood",self:GetAttachment(1).Pos,self:GetAttachment(1).Ang,nil)
		end
	end
	if key == "event_impact" then
		VJ.EmitSound(self,self.SoundTbl_Thud,85,100)
		util.ScreenShake(self:GetPos(),10,100,0.5,400)
	end
	if key == "event_emit step" then
		util.ScreenShake(self:GetPos(),10,100,0.5,400)
		VJ.EmitSound(self,self.SoundTbl_FootStep,95,self:GetSoundPitch(self.FootstepSoundPitch))
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnTransformed(from,to)
	local anim = from .. "_to_" .. to
	self.MovementType = VJ_MOVETYPE_STATIONARY
	local act,dur = self:LookupSequence(anim)
	self:PlayAnim("vjseq_" .. anim,true,false,false)
	self:EmitSound("physics/flesh/flesh_bloody_break.wav",math.random(80,95),math.random(85,100))
	VJ.EmitSound(self,"vj_halo3flood/transformation/" .. to .. "_from_" .. from .. math.random(1,3) .. ".wav",90,100)
	for i = 1,self:GetBoneCount() -1 do
		ParticleEffect("cpt_blood_flood",self:GetBonePosition(i),Angle(math.Rand(0,360),math.Rand(0,360),math.Rand(0,360)),nil)
	end
	timer.Simple(0.15,function()
		if IsValid(self) then
			self:SetNoDraw(false)
		end
	end)
	timer.Simple(dur,function()
		if IsValid(self) then
			self.MovementType = self.Default
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Transform(to,ent)
	local anim = self.PureType .. "_to_" .. to
	self.MovementType = VJ_MOVETYPE_STATIONARY
	local act,dur = self:LookupSequence(anim)
	self:PlayAnim("vjseq_" .. anim,true,false,false)
	VJ.EmitSound(self,"vj_halo3flood/transformation/" .. anim .. math.random(1,3) .. ".wav",90,100)
	timer.Simple(dur,function()
		if IsValid(self) then
			self:EmitSound("physics/flesh/flesh_bloody_break.wav",math.random(80,95),math.random(85,100))
			for i = 1,self:GetBoneCount() -1 do
				ParticleEffect("cpt_blood_flood",self:GetBonePosition(i),Angle(math.Rand(0,360),math.Rand(0,360),math.Rand(0,360)),nil)
			end
			local f = ents.Create(ent)
			f:SetPos(self:GetPos())
			f:SetAngles(self:GetAngles())
			f:Spawn()
			f:SetNoDraw(true)
			f:OnTransformed(self.PureType,to)
			undo.ReplaceEntity(self,f)
			self:VJ_SwitchController(f)
			self:Remove()
		end
	end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FloodControl()
	local ply = self.VJ_TheController
	local ent = self.VJ_TheControllerBullseye
	local dist = VJ.GetNearestDistance(self,ent)
	local lmb = ply:KeyDown(IN_ATTACK)
	local rmb = ply:KeyDown(IN_ATTACK2)
	local space = ply:KeyDown(IN_JUMP)
	local alt = ply:KeyDown(IN_WALK)
	self.NextLMB = self.NextLMB or CurTime() +1
	self.NextRMB = self.NextRMB or CurTime() +1
	if rmb && CurTime() > self.NextTransformT then
		self:Transform("stalker","npc_vj_flood_stalker")
		self.Transforming = true
		self.NextTransformT = CurTime() +15
	end
	if space && CurTime() > self.NextTransformT then
		self:Transform("ranged","npc_vj_flood_ranged")
		self.Transforming = true
		self.NextTransformT = CurTime() +15
	end
	if alt && !self.Transforming && CurTime() > self.NextSpitT then
		self:PlayAnim("vjseq_infection_spew",true,false,false)
		self.NextSpitT = CurTime() +30
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
ENT.NextRegen = CurTime()
function ENT:RegenerateHealth()
	if CurTime() > self.NextRegen then
		local setHealth = math.Clamp(self:Health() +10,0,self:GetMaxHealth())
		if setHealth > self:Health() then
			self:SetHealth(setHealth)
			self.NextRegen = CurTime() +10
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
-- VJ Base 3.x has no public "start melee attack" function anymore, so this mirrors the melee start block of
-- npc_vj_creature_base/init.lua (ENT:Think, "Melee Attack" section) and VJ Base 2.x "CanDoCertainAttack" checks
function ENT:ForceMeleeAttack()
	local curTime = CurTime()
	if self.NextDoAnyAttackT > curTime or self.FollowData.Moving or self.PauseAttacks or self.Flinching or self.Behavior == VJ_BEHAVIOR_PASSIVE or self.Behavior == VJ_BEHAVIOR_PASSIVE_NATURE then return end
	if !self.IsAbleToMeleeAttack or self.AttackType then return end
	local ene = self:GetEnemy()
	local seed = curTime
	self.AttackSeed = seed
	self.IsAbleToMeleeAttack = false
	self.AttackType = VJ.ATTACK_TYPE_MELEE
	self.AttackState = VJ.ATTACK_STATE_STARTED
	self.AttackAnim = ACT_INVALID
	self.AttackAnimDuration = 0
	self.AttackAnimTime = 0
	self.MeleeAttack_IsPropAttack = false
	self.NextAlertSoundT = curTime + 0.4
	self:OnMeleeAttack("Init",ene)
	self:PlaySoundSystem("BeforeMeleeAttack")
	if self.AnimTbl_MeleeAttack then
		local anim, animDur, animType = self:PlayAnim(self.AnimTbl_MeleeAttack,false,0,false)
		if anim != ACT_INVALID then
			self.AttackAnim = anim
			self.AttackAnimDuration = animDur -(self.MeleeAttackAnimationDecreaseLengthAmount /self.AnimPlaybackRate)
			if animType != VJ.ANIM_TYPE_GESTURE then
				self.AttackAnimTime = curTime + self.AttackAnimDuration
			end
		end
	end
	if self.TimeUntilMeleeAttackDamage == false then -- Event based
		timer.Create("attack_melee_reset" .. self:EntIndex(),self:GetAttackTimer(self.NextAnyAttackTime_Melee,self.TimeUntilMeleeAttackDamage,self.AttackAnimDuration),1,function()
			self:StopAttacks()
			self:MaintainAlertBehavior()
		end)
		timer.Create("attack_melee_reset_able" .. self:EntIndex(),self:GetAttackTimer(self.NextMeleeAttackTime),1,function()
			self.IsAbleToMeleeAttack = true
		end)
	else
		timer.Create("attack_melee_start" .. self:EntIndex(),self.TimeUntilMeleeAttackDamage /self.AnimPlaybackRate,self.MeleeAttackReps,function() if self.AttackSeed == seed then self:ExecuteMeleeAttack() end end)
		if self.MeleeAttackExtraTimers then
			for k,t in ipairs(self.MeleeAttackExtraTimers) do
				self:AddExtraAttackTimer("timer_melee_start_" .. curTime + k,t,function() if self.AttackSeed == seed then self:ExecuteMeleeAttack() end end)
			end
		end
	end
	self:OnMeleeAttack("PostInit",ene)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsBehindMe(enemy,checkRadius)
    return !(self:GetForward():Dot(((enemy:GetPos() +enemy:OBBCenter()) -self:GetPos()):GetNormalized()) > math.cos(math.rad(checkRadius)))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnThink()
	self:RegenerateHealth()
	self:GravemindSpeak()
	if GetConVarNumber("ai_disabled") == 1 then return end
	if self.VJ_EnhancedFlood then
		if self.AttackType == VJ.ATTACK_TYPE_MELEE then
			self:SetPlaybackRate(self.VJ_Flood_SpeedBoost,true)
		else
			self:SetPlaybackRate(1,true)
		end
	end
	-- VJ Base 3.x: AnimTbl_IdleStand / AnimTbl_Walk / AnimTbl_Run --> self.AnimationTranslations
	if self.IsBlocking then
		self.AnimationTranslations[ACT_IDLE] = ACT_IDLE_STIMULATED
		self.AnimationTranslations[ACT_WALK] = ACT_RUN_STIMULATED
		self.AnimationTranslations[ACT_RUN] = ACT_RUN_STIMULATED
	else
		self.AnimationTranslations[ACT_IDLE] = ACT_IDLE
		self.AnimationTranslations[ACT_WALK] = ACT_WALK
		self.AnimationTranslations[ACT_RUN] = ACT_RUN
	end
	-- self.NextMeleeAttackTime = VJ_GetSequenceDuration(self,self.CurrentAttackAnimation)
	-- self.NextAnyAttackTime_Melee = VJ_GetSequenceDuration(self,self.CurrentAttackAnimation)
	if self.AttackAnim == ACT_MELEE_ATTACK1 || self.AttackAnim == ACT_MELEE_ATTACK2 then
		self.MeleeAttackDamageAngleRadius = 100
	elseif self.AttackAnim == ACT_GESTURE_MELEE_ATTACK1 then
		self.MeleeAttackDamageAngleRadius = -100
	end
	if IsValid(self:GetEnemy()) then
		local enemy = self:GetEnemy()
		local dist = VJ.GetNearestDistance(self,enemy)
		if !self:IsBehindMe(enemy,self.MeleeAttackAngleRadius) then
			self.AnimTbl_MeleeAttack = {ACT_MELEE_ATTACK1,ACT_MELEE_ATTACK2}
		elseif self:IsBehindMe(enemy,self.MeleeAttackAngleRadius) && dist <= self.MeleeAttackDamageDistance then
			self.AnimTbl_MeleeAttack = {ACT_GESTURE_MELEE_ATTACK1}
			-- if !self.VJ_IsBeingControlled then
				self:ForceMeleeAttack()
			-- end
		end
	end
	if self.VJ_IsBeingControlled then self:FloodControl() return end
	if IsValid(self:GetEnemy()) then
		local enemy = self:GetEnemy()
		local dist = VJ.GetNearestDistance(self,enemy)
		if dist <= 400 then
			self.AnimationTranslations[ACT_RUN] = ACT_WALK
		end
		if dist > 600 && CurTime() > self.NextSpitT && self.Transforming == false then
			self:PlayAnim("vjseq_infection_spew",true,false,false)
			self.NextSpitT = CurTime() +math.random(20,30)
		end
	else
		local chance = math.random(1,self.RandomSpitChance)
		if chance == 1 && CurTime() > self.NextSpitT && self.Transforming == false then
			self:PlayAnim("vjseq_infection_spew",true,false,false)
			self.NextSpitT = CurTime() +math.random(20,30)
		end
	end
	if IsValid(self:GetEnemy()) && math.random(1,100) == 1 && CurTime() > self.NextTransformT then
		local enemy = self:GetEnemy()
		local dist = VJ.GetNearestDistance(self,enemy)
		if dist <= 850 then
			self:Transform("stalker","npc_vj_flood_stalker")
		else
			self:SetAngles(Angle(0,(enemy:GetPos() -self:GetPos()):Angle().y,0))
			self:Transform("ranged","npc_vj_flood_ranged")
		end
		self.Transforming = true
		self.NextTransformT = CurTime() +15
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDamaged(dmginfo,hitgroup,status)
	if status != "PreDamage" then return end
	if self.VJ_EnhancedFlood then
		dmginfo:ScaleDamage(self.VJ_Flood_DamageResistance)
		if dmginfo:IsBulletDamage() then
			if self.IsBlocking then
				dmginfo:ScaleDamage(self.VJ_Flood_DamageResistance -0.2)
			elseif !self.IsBlocking && math.random(1,30) == 1 then
				self.IsBlocking = true
				timer.Simple(7,function()
					if IsValid(self) then
						self.IsBlocking = false
					end
				end)
			end
		end
	else
		if dmginfo:IsBulletDamage() then
			if self.IsBlocking then
				dmginfo:ScaleDamage(0.5)
			elseif !self.IsBlocking && math.random(1,40) == 1 then
				self.IsBlocking = true
				timer.Simple(10,function()
					if IsValid(self) then
						self.IsBlocking = false
					end
				end)
			end
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnBleed(dmginfo,hitgroup)
	if dmginfo:GetDamageType() == DMG_BLAST then
		self:SetGroundEntity(NULL)
		local dist = dmginfo:GetDamagePosition():Distance((self:GetPos() +self:OBBCenter()))
		local throw = (dmginfo:GetDamagePosition() -(self:GetPos() +self:OBBCenter()))
		local throwAng = throw:Angle()
		local throwAmount = dist *2
		self:SetVelocity(throwAng:Forward() *-throwAmount +throwAng:Up() *300)
	end
	if math.random(1,5) == 1 then
		local gibs = {"models/predatorcz/halo/flood/shared.PMD/innards1.mdl","models/predatorcz/halo/flood/shared.PMD/innards3.mdl","models/predatorcz/halo/flood/shared.PMD/limb1.mdl","models/predatorcz/halo/flood/shared.PMD/limb2.mdl","models/predatorcz/halo/flood/shared.PMD/limb3.mdl","models/predatorcz/halo/flood/shared.PMD/skin1.mdl","models/predatorcz/halo/flood/shared.PMD/skin2.mdl","models/predatorcz/halo/flood/shared.PMD/skin3.mdl"}
		if dmginfo:IsBulletDamage() then
			self:CreateGibEntity("obj_vj_gib",gibs,{BloodType=VJ.BLOOD_COLOR_YELLOW,Pos=dmginfo:GetDamagePosition()})
		else
			self:CreateGibEntity("obj_vj_gib",gibs,{BloodType=VJ.BLOOD_COLOR_YELLOW,Pos=self:GetPos() +self:OBBCenter()})
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnDeath(dmginfo,hitgroup,status)
	if status != "Finish" then return end
	self:EmitSound("physics/flesh/flesh_bloody_break.wav",82,90)
	for i = 1,self:GetBoneCount() -1 do
		ParticleEffect("f_hdyn_chest",self:GetBonePosition(i),Angle(math.Rand(0,360),math.Rand(0,360),math.Rand(0,360)),nil)
		ParticleEffect("cpt_blood_flood",self:GetBonePosition(i),Angle(math.Rand(0,360),math.Rand(0,360),math.Rand(0,360)),nil)
	end
end
/*-----------------------------------------------
	*** Copyright (c) 2012-2017 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted,
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/