AddCSLuaFile("shared.lua")
include('shared.lua')
/*-----------------------------------------------
	*** Copyright (c) 2012-2016 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted, 
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/
ENT.Model = {"models/props_junk/popcan01a.mdl"} -- The models it should spawn with | Picks a random one from the table
local ent_tbl = {
	"npc_vj_flood_carrier",
	"npc_vj_flood_combat",
	"npc_vj_flood_carrier",
	"npc_vj_flood_combat",
	"npc_vj_flood_combat",
	"npc_vj_flood_carrier",
	"npc_vj_flood_combat",
	"npc_vj_flood_combat_elite",
	"npc_vj_flood_combat_elite",
	"npc_vj_flood_combat_elite",
	"npc_vj_flood_combat_brute",
	"npc_vj_flood_combat_brute",
	"npc_vj_flood_combat_brute",
	"npc_vj_flood_stalker",
	"npc_vj_flood_stalker",
	"npc_vj_flood_ranged",
	"npc_vj_flood_ranged",
	"npc_vj_flood_tank",
	"npc_vj_flood_tank",
	"npc_vj_flood_infection",
	"npc_vj_flood_infection",
	"npc_vj_flood_infection",
	"npc_vj_flood_infection",
	"npc_vj_flood_infection"
}
-- VJ Base 3.x: "EntityName" is no longer used and "SpawnPosition" is a plain offset Vector (not rotated with the spawner).
-- VJ Base 2.x placed each NPC with the spawner's own forward/right/up directions, so the offsets are built in Init the same way.
local spawnOffsets = { -- {forward, right, up}
	{50,0,0},
	{0,100,0},
	{100,100,0},
	{100,-100,0},
	{0,-100,0},
}
ENT.EntitiesToSpawn = {}
function ENT:Init()
	local tbl = {}
	for k,v in ipairs(spawnOffsets) do
		tbl[k] = {Entities = ent_tbl, SpawnPosition = self:GetForward() *v[1] +self:GetRight() *v[2] +self:GetUp() *v[3]}
	end
	self.EntitiesToSpawn = tbl
end
/*-----------------------------------------------
	*** Copyright (c) 2012-2016 by Cpt. Hazama, All rights reserved. ***
	No parts of this code or any of its contents may be reproduced, copied, modified or adapted, 
	without the prior written consent of the author, unless otherwise indicated for stand-alone materials.
-----------------------------------------------*/