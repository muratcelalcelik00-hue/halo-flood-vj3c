# MIGRATION: Halo 3 Flood SNPCs, VJ Base 2.x → VJ Base 3.2.0

Kaynak: https://github.com/DrVrej/VJ-Base, etiket **v3.2.0** (commit `9be023895c1a7e35f3e486cfb614b073a49e1adb`, 11 Mayıs 2026). Eski taraf: etiket **v2.16.0** (istenen karşılaştırma noktası). Eklenti Aralık 2020'de yazıldığı için bazı adlar v2.16.0'da zaten yoktu; bunlar için **2.12.5** etiketi (2020'deki sürüm) gösterildi.

Satır numaraları elle yazılmadı, bir betik etiketlenmiş kaynakta arayıp buldu. "v2.16.0 dosya:satır" = eski adın tanımlandığı yer, "v3.2.0 dosya:satır" = yeni adın tanımlandığı ya da kullanıldığı yer. Yollar her iki depoda da `lua/` klasörüne göredir.

Ek kaynak: VJ Base 3.2.0'ın kendi geriye uyumluluk blokları (bunlar sadece eşleme için okundu, çıktı kod bunlara **dayanmıyor**): `entities/npc_vj_creature_base/init.lua:1157-1530`, `vj_base/ai/core.lua:3506-3541`, `autorun/vj_base_autorun.lua:286-305`, `weapons/weapon_vj_base/shared.lua:302-334`, `entities/obj_vj_projectile_base/init.lua:126-140`. Kaldırılan adlar için ilgili commit `git log -S` ile bulundu.

## 1. Eski ad → yeni ad tablosu

| Eski ad | Yeni ad | Eski kaynak (dosya:satır) | Yeni kaynak (dosya:satır) | Not |
|---|---|---|---|---|
| `CustomOnInitialize / CustomInitialize` | `Init` | v2.16.0 entities/npc_vj_creature_base/init.lua:671 | v3.2.0 entities/npc_vj_creature_base/init.lua:555 | Init, ApplyBackwardsCompatibility'den önce çağrılır (creature init.lua:1605) |
| `CustomOnThink` | `OnThink` | v2.16.0 entities/npc_vj_creature_base/init.lua:676 | v3.2.0 entities/npc_vj_creature_base/init.lua:563 | Her Think'te çağrılır (init.lua:1891) |
| `CustomOnAcceptInput(key,activator,caller,data)` | `OnInput(key,activator,caller,data)` | v2.16.0 entities/npc_vj_creature_base/init.lua:709 | v3.2.0 entities/npc_vj_creature_base/init.lua:596 | Taban AcceptInput "self.OnInput" çağırır (core.lua:1638) |
| `CustomOnTakeDamage_BeforeDamage(dmginfo,hitgroup)` | `OnDamaged(dmginfo,hitgroup,"PreDamage")` | v2.16.0 entities/npc_vj_creature_base/init.lua:829 | v3.2.0 entities/npc_vj_creature_base/init.lua:871 | Tek fonksiyon, status parametresi: "Init", "PreDamage", "PostDamage" |
| `CustomOnTakeDamage_OnBleed` | `OnBleed` | v2.16.0 entities/npc_vj_creature_base/init.lua:833 | v3.2.0 entities/npc_vj_creature_base/init.lua:873 |  |
| `SetUpGibesOnDeath(dmginfo,hitgroup)` | `HandleGibOnDeath(dmginfo,hitgroup)` | v2.16.0 entities/npc_vj_creature_base/init.lua:845 | v3.2.0 entities/npc_vj_creature_base/init.lua:917 | true döndürmek = parçalandı (ceset ve ölüm animasyonu yok) |
| `CustomOnPriorToKilled` | `OnDeath(dmginfo,hitgroup,"Init")` | v2.16.0 entities/npc_vj_creature_base/init.lua:869 | v3.2.0 entities/npc_vj_creature_base/init.lua:930 |  |
| `CustomDeathAnimationCode` | `OnDeath(dmginfo,hitgroup,"DeathAnim")` | v2.16.0 entities/npc_vj_creature_base/init.lua:871 | v3.2.0 entities/npc_vj_creature_base/init.lua:3292 |  |
| `CustomOnKilled` | `OnDeath(dmginfo,hitgroup,"Finish")` | v2.16.0 entities/npc_vj_creature_base/init.lua:873 | v3.2.0 entities/npc_vj_creature_base/init.lua:3317 |  |
| `CustomOnDeath_AfterCorpseSpawned(dmginfo,hitgroup,corpse)` | `OnCreateDeathCorpse(dmginfo,hitgroup,corpse)` | v2.16.0 entities/npc_vj_creature_base/init.lua:879 | v3.2.0 entities/npc_vj_creature_base/init.lua:932 |  |
| `CustomOnLeapAttack_AfterChecks(ent)` | `OnLeapAttackExecute("PreDamage",ent)` | v2.16.0 entities/npc_vj_creature_base/init.lua:821 | v3.2.0 entities/npc_vj_creature_base/init.lua:854 |  |
| `CustomOnMeleeAttack_BeforeStartTimer` | `OnMeleeAttack("Init",enemy)` | v2.16.0 entities/npc_vj_creature_base/init.lua:773 | v3.2.0 entities/npc_vj_creature_base/init.lua:708 |  |
| `CustomOnMeleeAttack_AfterStartTimer` | `OnMeleeAttack("PostInit",enemy)` | v2.16.0 entities/npc_vj_creature_base/init.lua:775 | v3.2.0 entities/npc_vj_creature_base/init.lua:2261 |  |
| `RangeAttackCode_GetShootPos(projectile)` | `RangeAttackProjVel(projectile)` | v2.16.0 entities/npc_vj_creature_base/init.lua:807 | v3.2.0 entities/npc_vj_creature_base/init.lua:800 |  |
| `RangeUseAttachmentForPos / RangeUseAttachmentForPosID` | `RangeAttackProjPos(projectile)` | v2.16.0 entities/npc_vj_creature_base/init.lua:371 | v3.2.0 entities/npc_vj_creature_base/init.lua:795 | Mortar: "spores" eki fonksiyon içinde |
| `DoFlinch(dmginfo,hitgroup)` | `Flinch(dmginfo,hitgroup)` | v2.16.0 vj_base/npc_general.lua:1651 | v3.2.0 vj_base/ai/core.lua:2594 | Eklentide kullanılmıyor, istenen örnek olarak listelendi |
| `VJ_ACT_PLAYACTIVITY(anim,lock,lockTime,face,delay,extra)` | `PlayAnim(anim,lockAnim,lockAnimTime,faceEnemy,animDelay,extraOptions)` | v2.16.0 entities/npc_vj_creature_base/init.lua:1253 | v3.2.0 vj_base/ai/core.lua:631 | Parametre sırası aynı; lockAnimTime nil=0, false=otomatik (2.x ile aynı) |
| `MeleeAttackCode()` | `ExecuteMeleeAttack(isPropAttack)` | v2.16.0 entities/npc_vj_creature_base/init.lua:2309 | v3.2.0 entities/npc_vj_creature_base/init.lua:2449 |  |
| `RangeAttackCode()` | `ExecuteRangeAttack()` | v2.16.0 entities/npc_vj_creature_base/init.lua:2457 | v3.2.0 entities/npc_vj_creature_base/init.lua:2623 |  |
| `VJ_DecideSoundPitch(p1,p2)` | `GetSoundPitch(pitchVar)` | v2.16.0 vj_base/npc_general.lua:429 | v3.2.0 vj_base/ai/core.lua:940 | 2.x: math.random(p1,p2); 3.x: GetSoundPitch(VJ.SET(p1,p2)) aynı sonucu verir |
| `VJ_GetNearestPointToEntityDistance(ent)` | `VJ.GetNearestDistance(self,ent)` | v2.16.0 vj_base/npc_general.lua:813 | v3.2.0 vj_base/funcs.lua:172 |  |
| `VJ_TASK_GOTO_LASTPOS(moveType)` | `SCHEDULE_GOTO_POSITION(moveType)` | v2.16.0 vj_base/npc_schedules.lua:18 | v3.2.0 vj_base/ai/schedules.lua:23 |  |
| `DecideAnimationLength(anim,override,decrease)` | `VJ.AnimDurationEx(ent,anim,override,decrease)` | v2.16.0 autorun/vj_globals.lua:567 | v3.2.0 vj_base/funcs.lua:382 |  |
| `CanDoCertainAttack("MeleeAttack")` | `(kaldırıldı) ForceMeleeAttack içinde aynı kontroller yeni değişkenlerle` | 2.12.5 entities/npc_vj_creature_base/init.lua:2290 | - | Commit 47eef521 (2022) ile kaldırıldı; karşılığı yok |
| `MeleeAttackCode_DoFinishTimers()` | `(kaldırıldı) "attack_melee_reset" ve "attack_melee_reset_able" zamanlayıcıları` | 2.12.5 entities/npc_vj_creature_base/init.lua:2495 | v3.2.0 entities/npc_vj_creature_base/init.lua:1828 | Commit c8f06748 ile kaldırıldı; base içindeki yerel attackTimers ile aynı zamanlayıcılar kuruldu |
| `DoAddExtraAttackTimers(name,time,reps,type)` | `AddExtraAttackTimer(name,time,func)` | v2.16.0 vj_base/npc_general.lua:1242 | v3.2.0 vj_base/ai/core.lua:2030 |  |
| `GetTaskList("TASK_...")` | `ai.GetTaskID("TASK_...") (Garry's Mod)` | v2.16.0 includes/modules/ai_vj_task.lua:167 | v3.2.0 includes/modules/vj_ai_task.lua:51 | Commit af52e24f "Remove GetTaskList" |
| `NPC:VJ_SetSchedule(sched)` | `(kaldırıldı)` | v2.16.0 vj_base/npc_general.lua:2056 | - | Commit 9aebb1dc ile kaldırıldı. Eklentideki çağrı 2020'de de hiç çalışmıyordu (self.NPCTbl_* nil), o dal silindi |
| `CalculateProjectile("Curve",...)` | `VJ.CalculateTrajectory(self,enemy,"CurveOld",start,target,strength)` | v2.16.0 autorun/vj_globals.lua:579 | v3.2.0 vj_base/funcs.lua:581 | "CurveOld" 2.x formülüyle birebir aynı |
| `MeleeAttacking / LeapAttacking / RangeAttacking` | `AttackType (VJ.ATTACK_TYPE_MELEE / _LEAP / _RANGE)` | v2.16.0 entities/npc_vj_creature_base/init.lua:1155 | v3.2.0 vj_base/ai/core.lua:150 |  |
| `CurrentAttackAnimation` | `AttackAnim` | v2.16.0 entities/npc_vj_creature_base/init.lua:938 | v3.2.0 vj_base/ai/core.lua:152 |  |
| `CurrentAttackAnimationDuration` | `AttackAnimDuration` | v2.16.0 entities/npc_vj_creature_base/init.lua:939 | v3.2.0 vj_base/ai/core.lua:153 |  |
| `PlayingAttackAnimation` | `AttackAnimTime` | v2.16.0 entities/npc_vj_creature_base/init.lua:903 | v3.2.0 vj_base/ai/core.lua:154 | Commit fb7eb288 |
| `vACT_StopAttacks` | `PauseAttacks` | v2.16.0 entities/npc_vj_creature_base/init.lua:898 | v3.2.0 vj_base/ai/core.lua:143 |  |
| `MeleeAttack_DoingPropAttack` | `MeleeAttack_IsPropAttack` | v2.16.0 entities/npc_vj_creature_base/init.lua:905 | v3.2.0 vj_base/ai/core.lua:157 |  |
| `AnimTbl_IdleStand / AnimTbl_Walk / AnimTbl_Run` | `AnimationTranslations[ACT_IDLE / ACT_WALK / ACT_RUN]` | v2.16.0 entities/npc_vj_creature_base/init.lua:141 | v3.2.0 entities/npc_vj_creature_base/init.lua:1812 | TranslateActivity bu tabloyu kullanır |
| `VJC_Data` | `ControllerParams` | v2.16.0 entities/npc_vj_creature_base/init.lua:65 | v3.2.0 entities/npc_vj_creature_base/init.lua:28 |  |
| `HasDeathRagdoll` | `HasDeathCorpse` | v2.16.0 entities/npc_vj_creature_base/init.lua:270 | v3.2.0 entities/npc_vj_creature_base/init.lua:228 |  |
| `HasGibOnDeath` | `CanGibOnDeath` | v2.16.0 entities/npc_vj_creature_base/init.lua:285 | v3.2.0 entities/npc_vj_creature_base/init.lua:238 |  |
| `GibOnDeathDamagesTable = {"All"}` | `GibOnDeathFilter = false` | v2.16.0 entities/npc_vj_creature_base/init.lua:286 | v3.2.0 entities/npc_vj_creature_base/init.lua:239 |  |
| `CustomBlood_Particle` | `BloodParticle` | v2.16.0 entities/npc_vj_creature_base/init.lua:201 | v3.2.0 entities/npc_vj_creature_base/init.lua:181 |  |
| `BloodColor = "Yellow"` | `BloodColor = VJ.BLOOD_COLOR_YELLOW` | v2.16.0 entities/npc_vj_creature_base/init.lua:198 | v3.2.0 vj_base/enums.lua:145 | Değer aynı ("Yellow") |
| `HasFootStepSound` | `HasFootstepSounds` | v2.16.0 entities/npc_vj_creature_base/init.lua:443 | v3.2.0 entities/npc_vj_creature_base/init.lua:336 |  |
| `FootStepSoundLevel` | `FootstepSoundLevel` | v2.16.0 entities/npc_vj_creature_base/init.lua:580 | v3.2.0 entities/npc_vj_creature_base/init.lua:472 |  |
| `FootStepPitch1 / FootStepPitch2` | `FootstepSoundPitch (VJ.SET)` | 2.12.5 entities/npc_vj_creature_base/init.lua:642 | v3.2.0 entities/npc_vj_creature_base/init.lua:511 |  |
| `FootStepTimeRun / FootStepTimeWalk` | `FootstepSoundTimerRun / FootstepSoundTimerWalk` | v2.16.0 entities/npc_vj_creature_base/init.lua:420 | v3.2.0 entities/npc_vj_creature_base/init.lua:339 |  |
| `LeapDistance` | `LeapAttackMaxDistance` | v2.16.0 entities/npc_vj_creature_base/init.lua:391 | v3.2.0 entities/npc_vj_creature_base/init.lua:319 |  |
| `LeapToMeleeDistance` | `LeapAttackMinDistance` | v2.16.0 entities/npc_vj_creature_base/init.lua:392 | v3.2.0 entities/npc_vj_creature_base/init.lua:318 |  |
| `(yok) leap açı kontrolü` | `LeapAttackAngleRadius = 180` | - | v3.2.0 entities/npc_vj_creature_base/init.lua:321 | 3.x varsayılanı 60; 2.x'te açı kontrolü yoktu, 180 ile aynı davranış |
| `LeapAttackVelocityForward / LeapAttackVelocityUp` | `OnLeapAttack("Jump") vektör döndürür` | v2.16.0 entities/npc_vj_creature_base/init.lua:408 | v3.2.0 entities/npc_vj_creature_base/init.lua:823 | Eklentide Flood_LeapVelocityForward/Up adıyla tutuldu ve 2.x formülü OnLeapAttack içinde |
| `NextLeapAttackTime + NextLeapAttackTime_DoRand` | `NextLeapAttackTime = VJ.SET(a,b)` | v2.16.0 entities/npc_vj_creature_base/init.lua:400 | v3.2.0 entities/npc_vj_creature_base/init.lua:325 |  |
| `MaxJumpLegalDistance = VJ_Set(up,down)` | `JumpParams = {MaxRise, MaxDrop, MaxDistance}` | v2.16.0 entities/npc_vj_creature_base/init.lua:43 | v3.2.0 entities/npc_vj_creature_base/init.lua:54 | MaxDistance 3.x'te yeni; 2.x'teki sınır (2000) kullanıldı |
| `MeleeAttackKnockBack_Forward1/2, _Up1/2, _Right1/2` | `MeleeAttackKnockbackVelocity(ent)` | 2.12.5 entities/npc_vj_creature_base/init.lua:315 | v3.2.0 entities/npc_vj_creature_base/init.lua:719 | Aynı random aralıkları fonksiyonda |
| `ConstantlyFaceEnemyDistance` | `ConstantlyFaceEnemy_MinDistance` | v2.16.0 entities/npc_vj_creature_base/init.lua:152 | v3.2.0 entities/npc_vj_creature_base/init.lua:147 |  |
| `DisableFindEnemy` | `EnemyDetection (ters mantık)` | v2.16.0 entities/npc_vj_creature_base/init.lua:183 | v3.2.0 entities/npc_vj_creature_base/init.lua:85 |  |
| `DisableSelectSchedule` | `SetState(VJ_STATE_ONLY_ANIMATION_CONSTANT)` | v2.16.0 entities/npc_vj_creature_base/init.lua:184 | v3.2.0 vj_base/ai/core.lua:910 | Commit 819af50b ile kaldırıldı; birebir karşılığı bulunamadı, en yakın durum kullanıldı |
| `FindEnemy_UseSphere` | `SightAngle = 360` | v2.16.0 entities/npc_vj_creature_base/init.lua:181 | v3.2.0 entities/npc_vj_creature_base/init.lua:41 |  |
| `FindEnemy_CanSeeThroughWalls` | `EnemyXRayDetection` | v2.16.0 entities/npc_vj_creature_base/init.lua:182 | v3.2.0 entities/npc_vj_creature_base/init.lua:87 |  |
| `SightAngle = 180 (yarım açı)` | `SightAngle = 360 (tam görüş alanı)` | v2.16.0 entities/npc_vj_creature_base/init.lua:32 | v3.2.0 entities/npc_vj_creature_base/init.lua:41 | 2.x: 80 varsayılan yarım açı; 3.x: 156 tam açı |
| `VJ_IsHugeMonster` | `VJ_ID_Boss` | v2.16.0 entities/npc_vj_creature_base/init.lua:18 | v3.2.0 entities/npc_vj_creature_base/init.lua:2499 | Base bu adı okuyor (hasar/itme kontrolleri) |
| `Immune_AcidPoisonRadiation` | `Immune_Toxic` | v2.16.0 entities/npc_vj_creature_base/init.lua:211 | v3.2.0 entities/npc_vj_creature_base/init.lua:192 |  |
| `Immune_Physics` | `SetPhysicsDamageScale(0)` | v2.16.0 entities/npc_vj_creature_base/init.lua:218 | v3.2.0 vj_base/ai/core.lua:1384 | Init içinde çağrılıyor |
| `WaitBeforeDeathTime` | `DeathDelayTime` | v2.16.0 entities/npc_vj_creature_base/init.lua:282 | v3.2.0 entities/npc_vj_creature_base/init.lua:214 |  |
| `AttackProps = false` | `PropInteraction = "OnlyPush"` | v2.16.0 entities/npc_vj_creature_base/init.lua:176 | v3.2.0 entities/npc_vj_creature_base/init.lua:166 |  |
| `SoundTbl_OnKilledEnemy` | `SoundTbl_KilledEnemy` | v2.16.0 entities/npc_vj_creature_base/init.lua:508 | v3.2.0 entities/npc_vj_creature_base/init.lua:419 |  |
| `RangeAttackEntityToSpawn` | `RangeAttackProjectiles` | v2.16.0 entities/npc_vj_creature_base/init.lua:349 | v3.2.0 entities/npc_vj_creature_base/init.lua:290 |  |
| `RangeDistance / RangeToMeleeDistance` | `RangeAttackMaxDistance / RangeAttackMinDistance` | v2.16.0 entities/npc_vj_creature_base/init.lua:357 | v3.2.0 entities/npc_vj_creature_base/init.lua:298 |  |
| `MeleeAttackDamageDistance (2.x varsayılan 80)` | `MeleeAttackDamageDistance (3.x varsayılan false = otomatik)` | v2.16.0 entities/npc_vj_creature_base/init.lua:309 | v3.2.0 entities/npc_vj_creature_base/init.lua:261 | Combat ve Tank'ta 80 açıkça yazıldı (arka saldırı kontrolü bu değeri okuyor) |
| `CallForBackUpOnDamageDistance / CallForBackUpOnDamageLimit` | `bulunamadı (kaldırıldı)` | v2.16.0 entities/npc_vj_creature_base/init.lua:241 | v3.2.0 entities/npc_vj_creature_base/init.lua:3094 | 3.x mesafeyi kendisi hesaplıyor, limit 4 sabit. Hive Mind'daki iki satır silindi |
| `VJ_NoTarget` | `FL_NOTARGET bayrağı (AddFlags/RemoveFlags/IsFlagSet)` | v2.16.0 vj_base/npc_general.lua:401 | v3.2.0 weapons/gmod_tool/stools/vj_tool_notarget.lua:20 | Commit d83fe77e; 3.x notarget aracı da bayrağı kullanıyor |
| `MyEnemy` | `(kaldırıldı)` | v2.16.0 vj_base/npc_general.lua:2174 | - | Commit a92806b4; atama silindi, SetEnemy(NULL) duruyor |
| `SetPlaybackRate(rate) (2.x motor hızı)` | `SetPlaybackRate(rate, true)` | - | v3.2.0 vj_base/funcs.lua:874 | 3.x bunu ezip AnimPlaybackRate'i de değiştiriyor; true = 2.x gibi sadece motor hızı |
| `DefaultSoundTbl_FootStep` | `bulunamadı (kaldırıldı)` | v2.16.0 entities/npc_vj_human_base/init.lua:502 | - | Okuma silindi; 3.x'te her zaman nil olurdu |
| `CustomPhysicsObjectOnInitialize(phys)` | `InitPhys() (true döndür = base kodunu ezer)` | v2.16.0 entities/obj_vj_projectile_base/init.lua:88 | v3.2.0 entities/obj_vj_projectile_base/init.lua:76 |  |
| `CustomOnInitialize (mermi)` | `Init` | v2.16.0 entities/obj_vj_projectile_base/init.lua:95 | v3.2.0 entities/obj_vj_projectile_base/init.lua:78 |  |
| `CustomOnThink (mermi)` | `OnThink` | v2.16.0 entities/obj_vj_projectile_base/init.lua:97 | v3.2.0 entities/obj_vj_projectile_base/init.lua:80 |  |
| `CustomOnDoDamage(data,phys,hitents)` | `OnDealDamage(data,phys,hitEnts)` | v2.16.0 entities/obj_vj_projectile_base/init.lua:105 | v3.2.0 entities/obj_vj_projectile_base/init.lua:88 | hitEnts hiçbir şey vurulmazsa false olabilir |
| `DeathEffects(data,phys)` | `OnDestroy(data,phys)` | v2.16.0 entities/obj_vj_projectile_base/init.lua:109 | v3.2.0 entities/obj_vj_projectile_base/init.lua:90 |  |
| `DecalTbl_DeathDecals` | `CollisionDecal` | v2.16.0 entities/obj_vj_projectile_base/init.lua:44 | v3.2.0 entities/obj_vj_projectile_base/init.lua:16 |  |
| `IdleSoundPitch1 / IdleSoundPitch2` | `IdleSoundPitch = VJ.SET(a,b)` | 2.12.5 entities/obj_vj_projectile_base/init.lua:85 | v3.2.0 entities/obj_vj_projectile_base/init.lua:63 |  |
| `ParentsEnemy (base Think'te otomatik)` | `bulunamadı (kaldırıldı)` | 2.12.5 entities/obj_vj_projectile_base/init.lua:163 | - | Aynı satır eklentinin OnThink'ine taşındı (needle, mortar) |
| `CustomOnPrimaryAttack_BeforeShoot()` | `OnPrimaryAttack("Init")` | v2.16.0 weapons/weapon_vj_base/shared.lua:182 | v3.2.0 weapons/weapon_vj_base/shared.lua:215 |  |
| `PrimaryEffects_ShellType = "VJ_Weapon_ShotgunShell1"` | `"ShotgunShellEject"` | v2.16.0 weapons/weapon_vj_base/shared.lua:153 | v3.2.0 weapons/weapon_vj_base/shared.lua:302 | Efekt 3.0.0'da silindi (sürüm notu) |
| `Reload_TimeUntilFinished, NextIdle_Deploy, NextIdle_PrimaryAttack` | `bulunamadı (kaldırıldı)` | 2.12.5 weapons/weapon_vj_base/shared.lua:97 | - | Sadece oyuncu animasyonu içindi, silahlar NPC-only; satırlar silindi |
| `EntitiesToSpawn {EntityName, SpawnPosition={vForward,vRight,vUp}}` | `EntitiesToSpawn {Entities, SpawnPosition=Vector}` | v2.16.0 entities/obj_vj_spawner_base/init.lua:19 | v3.2.0 entities/obj_vj_spawner_base/init.lua:19 | Konum Init içinde spawner yönüne göre hesaplanıyor (2.x gibi) |
| `obj_vj_npccontroller` | `obj_vj_controller` | v2.16.0 weapons/weapon_vj_npccontroller/shared.lua:105 | v3.2.0 weapons/weapon_vj_controller.lua:75 | Commit e0fb6956 (yeniden adlandırma) |
| `obj_vj_tank_shell` | `obj_vj_rocket` | v2.16.0 entities/npc_vj_tankg_base/init.lua:53 | v3.2.0 entities/npc_vj_tankg_base/init.lua:30 | Commit e0fb6956 (yeniden adlandırma) |
| `VJ.AddAddonProperty` | `VJ.AddPlugin` | v2.16.0 autorun/vj_controls.lua:24 | v3.2.0 autorun/vj_controls.lua:16 | 3.x'te AddAddonProperty sadece eski ad takma adı |
| `#vjbase.menugeneral.default` | `#vjbase.menu.general.default` | v2.16.0 autorun/vj_files_language.lua:67 | v3.2.0 vj_base/resources/localization.lua:38 | Menüdeki "Varsayılan" yazısı |
| `VJ_PICKRANDOMTABLE / VJ_PICK` | `VJ.PICK` | v2.16.0 autorun/vj_globals.lua:195 | v3.2.0 vj_base/funcs.lua:28 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `VJ_EmitSound` | `VJ.EmitSound` | v2.16.0 autorun/vj_globals.lua:274 | v3.2.0 vj_base/funcs.lua:89 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `VJ_CreateSound` | `VJ.CreateSound` | v2.16.0 autorun/vj_globals.lua:254 | v3.2.0 vj_base/funcs.lua:74 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `VJ_STOPSOUND` | `VJ.STOPSOUND` | v2.16.0 autorun/vj_globals.lua:207 | v3.2.0 vj_base/funcs.lua:70 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `VJ_HasValue` | `VJ.HasValue` | v2.16.0 autorun/vj_globals.lua:215 | v3.2.0 vj_base/funcs.lua:54 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `VJ_Set` | `VJ.SET` | v2.16.0 autorun/vj_globals.lua:211 | v3.2.0 vj_base/funcs.lua:43 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `VJ_Color2Byte` | `VJ.Color2Byte` | v2.16.0 autorun/vj_globals.lua:233 | v3.2.0 vj_base/funcs.lua:851 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `VJ_GetSequenceDuration` | `VJ.AnimDuration` | v2.16.0 autorun/vj_globals.lua:310 | v3.2.0 vj_base/funcs.lua:351 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |
| `util.VJ_SphereDamage` | `VJ.ApplyRadiusDamage` | v2.16.0 autorun/vj_globals.lua:1140 | v3.2.0 vj_base/funcs.lua:695 | Eski ad 3.x'te sadece vj_base_autorun.lua:290-304 uyumluluk takma adı |

"bulunamadı" yazan satırlar: VJ Base 3.2.0'da bu adın bir karşılığı yok. Ne yapıldığı "Not" sütununda yazıyor.

## 2. Doğrulama listesi

Betik, çıktıdaki tüm `.lua` dosyalarından (yorumlar ve metinler hariç) `self:`, `self.`, `ENT.`, `SWEP.`, `VJ.`, `VJ_*` adlarını ve VJ NPC'si/silahı tutan değişkenlerdeki (`flood.`, `victim.`, `v.`, `wep.` vb.) adları topladı. Her ad, dosyanın türüne göre doğru VJ Base 3.2.0 dosyasında arandı (NPC → creature base + `vj_base/ai`, mermi → projectile base, silah → weapon base, spawner → spawner base, `VJ.` → `funcs.lua`, `enums.lua`, `vj_controls.lua`).

- **doğrulandı**: VJ Base 3.2.0 kaynağında tanımlı (geriye uyumluluk bloklarının **dışında**). Yanındaki dosya:satır tanımın yeri.
- **eklenti**: Bu eklentinin kendi tanımladığı ad (VJ Base adı değil). Yanında eklentideki tanım yeri.
- **GMod**: Garry's Mod motorunun kendi fonksiyonu/alanı (VJ Base adı değil).
- **YOK**: Eski VJ Base'de olup 3.2.0'da olmayan ad. **Bu listede YOK kalan ad: 0.**

Toplam: 705 ad. doğrulandı: 314, eklenti: 200, GMod: 191, YOK: 0.

### 2.1 VJ Base adları (doğrulandı)

| Ad | Kapsam | İlk kullanım (çıktı, dosya:satır) | Durum | VJ Base 3.2.0 / eklenti tanımı |
|---|---|---|---|---|
| `ENT.AllowIgnition` | npc | entities/npc_vj_flood_mortar/init.lua:24 | doğrulandı | entities/npc_vj_creature_base/init.lua:187 |
| `ENT.AnimTbl_Death` | npc | entities/npc_vj_flood_mortar/init.lua:26 | doğrulandı | entities/npc_vj_creature_base/init.lua:223 |
| `ENT.AnimTbl_LeapAttack` | npc | entities/npc_vj_flood_carrier/init.lua:41 | doğrulandı | entities/npc_vj_creature_base/init.lua:314 |
| `ENT.AnimTbl_MeleeAttack` | npc | entities/npc_vj_flood_carrier/init.lua:34 | doğrulandı | entities/npc_vj_creature_base/init.lua:255 |
| `ENT.AnimTbl_RangeAttack` | npc | entities/npc_vj_flood_mortar/init.lua:30 | doğrulandı | entities/npc_vj_creature_base/init.lua:292 |
| `ENT.Author` | npc | entities/npc_vj_flood_carrier/shared.lua:4 | doğrulandı | entities/npc_vj_creature_base/shared.lua:4 |
| `ENT.Author` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:4 | doğrulandı | entities/obj_vj_spawner_base/shared.lua:4 |
| `ENT.Author` | proj | entities/obj_vj_flood_thorn/shared.lua:4 | doğrulandı | entities/obj_vj_projectile_base/shared.lua:4 |
| `ENT.Base` | npc | entities/npc_vj_flood_carrier/shared.lua:1 | doğrulandı | entities/npc_vj_creature_base/shared.lua:1 |
| `ENT.Base` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:1 | doğrulandı | entities/obj_vj_spawner_base/shared.lua:1 |
| `ENT.Base` | proj | entities/obj_vj_flood_thorn/shared.lua:2 | doğrulandı | entities/obj_vj_projectile_base/shared.lua:1 |
| `ENT.Behavior` | npc | entities/npc_vj_flood_egg/init.lua:12 | doğrulandı | entities/npc_vj_creature_base/init.lua:82 |
| `ENT.BloodColor` | npc | entities/npc_vj_flood_stalker/init.lua:16 | doğrulandı | entities/npc_vj_creature_base/init.lua:175 |
| `ENT.BloodParticle` | npc | entities/npc_vj_flood_carrier/init.lua:15 | doğrulandı | entities/npc_vj_creature_base/init.lua:181 |
| `ENT.BreathSoundLevel` | npc | entities/npc_vj_flood_egg/init.lua:66 | doğrulandı | entities/npc_vj_creature_base/init.lua:473 |
| `ENT.CallForHelpDistance` | npc | entities/npc_vj_flood_hivemind/init.lua:29 | doğrulandı | entities/npc_vj_creature_base/init.lua:120 |
| `ENT.CanGibOnDeath` | npc | entities/npc_vj_flood_mortar/init.lua:12 | doğrulandı | entities/npc_vj_creature_base/init.lua:238 |
| `ENT.CanTurnWhileStationary` | npc | entities/npc_vj_flood_mortar/init.lua:14 | doğrulandı | entities/npc_vj_creature_base/init.lua:61 |
| `ENT.Category` | npc | entities/npc_vj_flood_carrier/shared.lua:8 | doğrulandı | entities/npc_vj_creature_base/shared.lua:6 |
| `ENT.Category` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:8 | doğrulandı | entities/obj_vj_spawner_base/shared.lua:6 |
| `ENT.Category` | proj | entities/obj_vj_flood_thorn/shared.lua:7 | doğrulandı | entities/obj_vj_projectile_base/shared.lua:6 |
| `ENT.CollisionDecal` | proj | entities/obj_vj_flood_thorn/init.lua:18 | doğrulandı | entities/obj_vj_projectile_base/init.lua:16 |
| `ENT.Contact` | npc | entities/npc_vj_flood_carrier/shared.lua:5 | doğrulandı | entities/npc_vj_creature_base/shared.lua:5 |
| `ENT.Contact` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:5 | doğrulandı | entities/obj_vj_spawner_base/shared.lua:5 |
| `ENT.Contact` | proj | entities/obj_vj_flood_thorn/shared.lua:5 | doğrulandı | entities/obj_vj_projectile_base/shared.lua:5 |
| `ENT.ControllerParams` | npc | entities/npc_vj_flood_carrier/init.lua:17 | doğrulandı | entities/npc_vj_creature_base/init.lua:28 |
| `ENT.CustomOnRemove` | npc | entities/npc_vj_flood_egg/init.lua:148 | doğrulandı | entities/npc_vj_creature_base/init.lua:934 |
| `ENT.DeathAnimationChance` | npc | entities/npc_vj_flood_combat/init.lua:67 | doğrulandı | entities/npc_vj_creature_base/init.lua:225 |
| `ENT.DeathDelayTime` | npc | entities/npc_vj_flood_egg/init.lua:18 | doğrulandı | entities/npc_vj_creature_base/init.lua:214 |
| `ENT.DeathSoundLevel` | npc | entities/npc_vj_flood_infection/init.lua:73 | doğrulandı | entities/npc_vj_creature_base/init.lua:505 |
| `ENT.DirectDamage` | proj | entities/obj_vj_flood_thorn/init.lua:16 | doğrulandı | entities/obj_vj_projectile_base/init.lua:32 |
| `ENT.DirectDamageType` | proj | entities/obj_vj_flood_thorn/init.lua:17 | doğrulandı | entities/obj_vj_projectile_base/init.lua:33 |
| `ENT.DisableDefaultMeleeAttackDamageCode` | npc | entities/npc_vj_flood_carrier/init.lua:39 | doğrulandı | entities/npc_vj_creature_base/init.lua:253 |
| `ENT.DoesDirectDamage` | proj | entities/obj_vj_flood_thorn/init.lua:15 | doğrulandı | entities/obj_vj_projectile_base/init.lua:31 |
| `ENT.DoesRadiusDamage` | proj | entities/obj_vj_flood_mortar/init.lua:14 | doğrulandı | entities/obj_vj_projectile_base/init.lua:22 |
| `ENT.Draw` | proj | entities/obj_vj_flood_thorn/cl_init.lua:9 | doğrulandı | entities/obj_vj_projectile_base/shared.lua:13 |
| `ENT.EntitiesToNoCollide` | npc | entities/npc_vj_flood_carrier/init.lua:11 | doğrulandı | entities/npc_vj_creature_base/init.lua:26 |
| `ENT.EntitiesToSpawn` | spawner | entities/sent_vj_flood_randpureflood/init.lua:33 | doğrulandı | entities/obj_vj_spawner_base/init.lua:15 |
| `ENT.FootstepSoundLevel` | npc | entities/npc_vj_flood_infection/init.lua:71 | doğrulandı | entities/npc_vj_creature_base/init.lua:472 |
| `ENT.FootstepSoundTimerRun` | npc | entities/npc_vj_flood_infection/init.lua:41 | doğrulandı | entities/npc_vj_creature_base/init.lua:339 |
| `ENT.FootstepSoundTimerWalk` | npc | entities/npc_vj_flood_infection/init.lua:42 | doğrulandı | entities/npc_vj_creature_base/init.lua:338 |
| `ENT.GibOnDeathFilter` | npc | entities/npc_vj_flood_carrier/init.lua:64 | doğrulandı | entities/npc_vj_creature_base/init.lua:239 |
| `ENT.HandleGibOnDeath` | npc | entities/npc_vj_flood_carrier/init.lua:80 | doğrulandı | entities/npc_vj_creature_base/init.lua:917 |
| `ENT.HasDeathAnimation` | npc | entities/npc_vj_flood_mortar/init.lua:25 | doğrulandı | entities/npc_vj_creature_base/init.lua:222 |
| `ENT.HasDeathCorpse` | npc | entities/npc_vj_flood_carrier/init.lua:38 | doğrulandı | entities/npc_vj_creature_base/init.lua:228 |
| `ENT.HasExtraMeleeAttackSounds` | npc | entities/npc_vj_flood_infection/init.lua:44 | doğrulandı | entities/npc_vj_creature_base/init.lua:371 |
| `ENT.HasFootstepSounds` | npc | entities/npc_vj_flood_carrier/init.lua:37 | doğrulandı | entities/npc_vj_creature_base/init.lua:336 |
| `ENT.HasLeapAttack` | npc | entities/npc_vj_flood_carrier/init.lua:40 | doğrulandı | entities/npc_vj_creature_base/init.lua:309 |
| `ENT.HasMeleeAttack` | npc | entities/npc_vj_flood_carrier/init.lua:33 | doğrulandı | entities/npc_vj_creature_base/init.lua:249 |
| `ENT.HasMeleeAttackKnockBack` | npc | entities/npc_vj_flood_tank/init.lua:25 | doğrulandı | entities/npc_vj_creature_base/init.lua:252 |
| `ENT.HasRangeAttack` | npc | entities/npc_vj_flood_mortar/init.lua:28 | doğrulandı | entities/npc_vj_creature_base/init.lua:289 |
| `ENT.HullType` | npc | entities/npc_vj_flood_carrier/init.lua:10 | doğrulandı | entities/npc_vj_creature_base/init.lua:25 |
| `ENT.IdleSoundLevel` | npc | entities/npc_vj_flood_infection/init.lua:70 | doğrulandı | entities/npc_vj_creature_base/init.lua:474 |
| `ENT.IdleSoundLevel` | proj | entities/obj_vj_flood_mortar/init.lua:23 | doğrulandı | entities/obj_vj_projectile_base/init.lua:58 |
| `ENT.IdleSoundPitch` | proj | entities/obj_vj_flood_mortar/init.lua:24 | doğrulandı | entities/obj_vj_projectile_base/init.lua:63 |
| `ENT.Immune_Dissolve` | npc | entities/npc_vj_flood_mortar/init.lua:22 | doğrulandı | entities/npc_vj_creature_base/init.lua:191 |
| `ENT.Immune_Sonic` | npc | entities/npc_vj_flood_mortar/init.lua:23 | doğrulandı | entities/npc_vj_creature_base/init.lua:195 |
| `ENT.Immune_Toxic` | npc | entities/npc_vj_flood_mortar/init.lua:21 | doğrulandı | entities/npc_vj_creature_base/init.lua:192 |
| `ENT.Init` | npc | entities/npc_vj_flood_carrier/init.lua:66 | doğrulandı | entities/npc_vj_creature_base/init.lua:555 |
| `ENT.Init` | spawner | entities/sent_vj_flood_randpureflood/init.lua:34 | doğrulandı | entities/obj_vj_spawner_base/init.lua:57 |
| `ENT.Init` | proj | entities/obj_vj_flood_thorn/init.lua:49 | doğrulandı | entities/obj_vj_projectile_base/init.lua:78 |
| `ENT.InitPhys` | proj | entities/obj_vj_flood_thorn/init.lua:32 | doğrulandı | entities/obj_vj_projectile_base/init.lua:76 |
| `ENT.JumpParams` | npc | entities/npc_vj_flood_carrier/init.lua:26 | doğrulandı | entities/npc_vj_creature_base/init.lua:54 |
| `ENT.LeapAttackAngleRadius` | npc | entities/npc_vj_flood_carrier/init.lua:45 | doğrulandı | entities/npc_vj_creature_base/init.lua:321 |
| `ENT.LeapAttackAnimationFaceEnemy` | npc | entities/npc_vj_flood_carrier/init.lua:42 | doğrulandı | entities/npc_vj_creature_base/init.lua:315 |
| `ENT.LeapAttackDamage` | npc | entities/npc_vj_flood_carrier/init.lua:51 | doğrulandı | entities/npc_vj_creature_base/init.lua:310 |
| `ENT.LeapAttackDamageDistance` | npc | entities/npc_vj_flood_carrier/init.lua:52 | doğrulandı | entities/npc_vj_creature_base/init.lua:320 |
| `ENT.LeapAttackExtraTimers` | npc | entities/npc_vj_flood_infection/init.lua:34 | doğrulandı | entities/npc_vj_creature_base/init.lua:328 |
| `ENT.LeapAttackMaxDistance` | npc | entities/npc_vj_flood_carrier/init.lua:43 | doğrulandı | entities/npc_vj_creature_base/init.lua:319 |
| `ENT.LeapAttackMinDistance` | npc | entities/npc_vj_flood_carrier/init.lua:44 | doğrulandı | entities/npc_vj_creature_base/init.lua:318 |
| `ENT.MeleeAttackAnimationFaceEnemy` | npc | entities/npc_vj_flood_carrier/init.lua:12 | doğrulandı | entities/npc_vj_creature_base/init.lua:256 |
| `ENT.MeleeAttackDamageDistance` | npc | entities/npc_vj_flood_tank/init.lua:34 | doğrulandı | entities/npc_vj_creature_base/init.lua:261 |
| `ENT.MeleeAttackDamageType` | npc | entities/npc_vj_flood_stalker/init.lua:29 | doğrulandı | entities/npc_vj_creature_base/init.lua:251 |
| `ENT.MeleeAttackDistance` | npc | entities/npc_vj_flood_carrier/init.lua:35 | doğrulandı | entities/npc_vj_creature_base/init.lua:259 |
| `ENT.MeleeAttackKnockbackVelocity` | npc | entities/npc_vj_flood_tank/init.lua:27 | doğrulandı | entities/npc_vj_creature_base/init.lua:719 |
| `ENT.MeleeAttackSoundLevel` | npc | entities/npc_vj_flood_infection/init.lua:72 | doğrulandı | entities/npc_vj_creature_base/init.lua:490 |
| `ENT.Model` | npc | entities/npc_vj_flood_carrier/init.lua:8 | doğrulandı | entities/npc_vj_creature_base/init.lua:14 |
| `ENT.Model` | spawner | entities/sent_vj_flood_randpureflood/init.lua:8 | doğrulandı | entities/obj_vj_spawner_base/init.lua:11 |
| `ENT.Model` | proj | entities/obj_vj_flood_thorn/init.lua:14 | doğrulandı | entities/obj_vj_projectile_base/init.lua:12 |
| `ENT.MovementType` | npc | entities/npc_vj_flood_mortar/init.lua:13 | doğrulandı | entities/npc_vj_creature_base/init.lua:45 |
| `ENT.NextAnyAttackTime_Leap` | npc | entities/npc_vj_flood_carrier/init.lua:48 | doğrulandı | entities/npc_vj_creature_base/init.lua:326 |
| `ENT.NextAnyAttackTime_Melee` | npc | entities/npc_vj_flood_tank/init.lua:36 | doğrulandı | entities/npc_vj_creature_base/init.lua:266 |
| `ENT.NextLeapAttackTime` | npc | entities/npc_vj_flood_carrier/init.lua:47 | doğrulandı | entities/npc_vj_creature_base/init.lua:325 |
| `ENT.OnBleed` | npc | entities/npc_vj_flood_carrier/init.lua:87 | doğrulandı | entities/npc_vj_creature_base/init.lua:873 |
| `ENT.OnCreateDeathCorpse` | npc | entities/npc_vj_flood_combat/init.lua:752 | doğrulandı | entities/npc_vj_creature_base/init.lua:932 |
| `ENT.OnDamaged` | npc | entities/npc_vj_flood_carrier/init.lua:168 | doğrulandı | entities/npc_vj_creature_base/init.lua:871 |
| `ENT.OnDealDamage` | proj | entities/obj_vj_flood_mortar/init.lua:73 | doğrulandı | entities/obj_vj_projectile_base/init.lua:88 |
| `ENT.OnDeath` | npc | entities/npc_vj_flood_stalker/init.lua:323 | doğrulandı | entities/npc_vj_creature_base/init.lua:930 |
| `ENT.OnDestroy` | proj | entities/obj_vj_flood_thorn/init.lua:44 | doğrulandı | entities/obj_vj_projectile_base/init.lua:90 |
| `ENT.OnInput` | npc | entities/npc_vj_flood_carrier/init.lua:233 | doğrulandı | vj_base/ai/core.lua:1639 (base bu adı okuyor) |
| `ENT.OnLeapAttack` | npc | entities/npc_vj_flood_carrier/init.lua:72 | doğrulandı | entities/npc_vj_creature_base/init.lua:831 |
| `ENT.OnLeapAttackExecute` | npc | entities/npc_vj_flood_infection/init.lua:333 | doğrulandı | entities/npc_vj_creature_base/init.lua:854 |
| `ENT.OnRemove` | proj | entities/obj_vj_flood_thorn/cl_init.lua:13 | doğrulandı | entities/obj_vj_projectile_base/init.lua:387 |
| `ENT.OnThink` | npc | entities/npc_vj_flood_carrier/init.lua:175 | doğrulandı | entities/npc_vj_creature_base/init.lua:563 |
| `ENT.OnThink` | proj | entities/obj_vj_halo_needle/init.lua:59 | doğrulandı | entities/obj_vj_projectile_base/init.lua:80 |
| `ENT.PrintName` | npc | entities/npc_vj_flood_carrier/shared.lua:3 | doğrulandı | entities/npc_vj_creature_base/shared.lua:3 |
| `ENT.PrintName` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:3 | doğrulandı | entities/obj_vj_spawner_base/shared.lua:3 |
| `ENT.PrintName` | proj | entities/obj_vj_flood_thorn/shared.lua:3 | doğrulandı | entities/obj_vj_projectile_base/shared.lua:3 |
| `ENT.PropInteraction` | npc | entities/npc_vj_flood_carrier/init.lua:36 | doğrulandı | entities/npc_vj_creature_base/init.lua:166 |
| `ENT.RadiusDamage` | proj | entities/obj_vj_flood_mortar/init.lua:16 | doğrulandı | entities/obj_vj_projectile_base/init.lua:25 |
| `ENT.RadiusDamageRadius` | proj | entities/obj_vj_flood_mortar/init.lua:15 | doğrulandı | entities/obj_vj_projectile_base/init.lua:23 |
| `ENT.RadiusDamageType` | proj | entities/obj_vj_flood_mortar/init.lua:18 | doğrulandı | entities/obj_vj_projectile_base/init.lua:26 |
| `ENT.RadiusDamageUseRealisticRadius` | proj | entities/obj_vj_flood_mortar/init.lua:17 | doğrulandı | entities/obj_vj_projectile_base/init.lua:24 |
| `ENT.RangeAttackAngleRadius` | npc | entities/npc_vj_flood_mortar/init.lua:34 | doğrulandı | entities/npc_vj_creature_base/init.lua:299 |
| `ENT.RangeAttackMaxDistance` | npc | entities/npc_vj_flood_mortar/init.lua:31 | doğrulandı | entities/npc_vj_creature_base/init.lua:298 |
| `ENT.RangeAttackMinDistance` | npc | entities/npc_vj_flood_mortar/init.lua:32 | doğrulandı | entities/npc_vj_creature_base/init.lua:297 |
| `ENT.RangeAttackProjectiles` | npc | entities/npc_vj_flood_mortar/init.lua:29 | doğrulandı | entities/npc_vj_creature_base/init.lua:290 |
| `ENT.RangeAttackProjPos` | npc | entities/npc_vj_flood_mortar/init.lua:56 | doğrulandı | entities/npc_vj_creature_base/init.lua:795 |
| `ENT.RangeAttackProjVel` | npc | entities/npc_vj_flood_mortar/init.lua:61 | doğrulandı | entities/npc_vj_creature_base/init.lua:800 |
| `ENT.SightAngle` | npc | entities/npc_vj_flood_mortar/init.lua:10 | doğrulandı | entities/npc_vj_creature_base/init.lua:41 |
| `ENT.SoundTbl_Alert` | npc | entities/npc_vj_flood_infection/init.lua:49 | doğrulandı | entities/npc_vj_creature_base/init.lua:405 |
| `ENT.SoundTbl_AllyDeath` | npc | entities/npc_vj_flood_combat_elite/init.lua:116 | doğrulandı | entities/npc_vj_creature_base/init.lua:420 |
| `ENT.SoundTbl_BeforeMeleeAttack` | npc | entities/npc_vj_flood_carrier/init.lua:56 | doğrulandı | entities/npc_vj_creature_base/init.lua:408 |
| `ENT.SoundTbl_Breath` | npc | entities/npc_vj_flood_egg/init.lua:58 | doğrulandı | entities/npc_vj_creature_base/init.lua:390 |
| `ENT.SoundTbl_CallForHelp` | npc | entities/npc_vj_flood_combat_elite/init.lua:98 | doğrulandı | entities/npc_vj_creature_base/init.lua:406 |
| `ENT.SoundTbl_CombatIdle` | npc | entities/npc_vj_flood_stalker/init.lua:56 | doğrulandı | entities/npc_vj_creature_base/init.lua:394 |
| `ENT.SoundTbl_Death` | npc | entities/npc_vj_flood_carrier/init.lua:58 | doğrulandı | entities/npc_vj_creature_base/init.lua:424 |
| `ENT.SoundTbl_FootStep` | npc | entities/npc_vj_flood_carrier/init.lua:55 | doğrulandı | entities/npc_vj_creature_base/init.lua:389 |
| `ENT.SoundTbl_Idle` | npc | entities/npc_vj_flood_infection/init.lua:48 | doğrulandı | entities/npc_vj_creature_base/init.lua:391 |
| `ENT.SoundTbl_Idle` | proj | entities/obj_vj_flood_thorn/init.lua:19 | doğrulandı | entities/obj_vj_projectile_base/init.lua:43 |
| `ENT.SoundTbl_Impact` | npc | entities/npc_vj_flood_carrier/init.lua:59 | doğrulandı | entities/npc_vj_creature_base/init.lua:422 |
| `ENT.SoundTbl_KilledEnemy` | npc | entities/npc_vj_flood_combat_elite/init.lua:104 | doğrulandı | entities/npc_vj_creature_base/init.lua:419 |
| `ENT.SoundTbl_LeapAttackDamage` | npc | entities/npc_vj_flood_infection/init.lua:50 | doğrulandı | entities/npc_vj_creature_base/init.lua:417 |
| `ENT.SoundTbl_MeleeAttackExtra` | npc | entities/npc_vj_flood_tank/init.lua:62 | doğrulandı | entities/npc_vj_creature_base/init.lua:410 |
| `ENT.SoundTbl_MeleeAttackMiss` | npc | entities/npc_vj_flood_stalker/init.lua:33 | doğrulandı | entities/npc_vj_creature_base/init.lua:411 |
| `ENT.SoundTbl_OnCollide` | proj | entities/obj_vj_flood_thorn/init.lua:20 | doğrulandı | entities/obj_vj_projectile_base/init.lua:44 |
| `ENT.SoundTbl_Pain` | npc | entities/npc_vj_flood_carrier/init.lua:57 | doğrulandı | entities/npc_vj_creature_base/init.lua:421 |
| `ENT.StartHealth` | npc | entities/npc_vj_flood_carrier/init.lua:9 | doğrulandı | entities/npc_vj_creature_base/init.lua:17 |
| `ENT.TimeUntilLeapAttackDamage` | npc | entities/npc_vj_flood_carrier/init.lua:46 | doğrulandı | entities/npc_vj_creature_base/init.lua:323 |
| `ENT.TimeUntilMeleeAttackDamage` | npc | entities/npc_vj_flood_tank/init.lua:37 | doğrulandı | entities/npc_vj_creature_base/init.lua:264 |
| `ENT.TimeUntilRangeAttackProjectileRelease` | npc | entities/npc_vj_flood_mortar/init.lua:33 | doğrulandı | entities/npc_vj_creature_base/init.lua:301 |
| `ENT.Type` | npc | entities/npc_vj_flood_carrier/shared.lua:2 | doğrulandı | entities/npc_vj_creature_base/shared.lua:2 |
| `ENT.Type` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:2 | doğrulandı | entities/obj_vj_spawner_base/shared.lua:2 |
| `ENT.Type` | proj | entities/obj_vj_flood_thorn/shared.lua:1 | doğrulandı | entities/obj_vj_projectile_base/shared.lua:2 |
| `ENT.VJ_ID_Boss` | npc | entities/npc_vj_flood_mortar/init.lua:15 | doğrulandı | entities/npc_vj_creature_base/init.lua:2499 (base bu adı okuyor) |
| `ENT.VJ_NPC_Class` | npc | entities/npc_vj_flood_carrier/init.lua:14 | doğrulandı | entities/npc_vj_creature_base/init.lua:98 |
| `flood.EnemyDetection` | npc | autorun/vj_halo3flood_spawn.lua:190 | doğrulandı | entities/npc_vj_creature_base/init.lua:85 |
| `flood.SoundTbl_FootStep` | npc | autorun/vj_halo3flood_spawn.lua:331 | doğrulandı | entities/npc_vj_creature_base/init.lua:389 |
| `flood:DoChangeMovementType` | npc | autorun/vj_halo3flood_spawn.lua:189 | doğrulandı | entities/npc_vj_creature_base/init.lua:1672 |
| `flood:PlayAnim` | npc | autorun/vj_halo3flood_spawn.lua:225 | doğrulandı | vj_base/ai/core.lua:631 |
| `flood:SetState` | npc | autorun/vj_halo3flood_spawn.lua:191 | doğrulandı | vj_base/ai/core.lua:910 |
| `self.AnimationTranslations` | npc | entities/npc_vj_flood_tank/init.lua:447 | doğrulandı | entities/npc_vj_creature_base/init.lua:1585 |
| `self.AnimPlaybackRate` | npc | entities/npc_vj_flood_tank/init.lua:405 | doğrulandı | vj_base/ai/core.lua:145 |
| `self.AnimTbl_MeleeAttack` | npc | entities/npc_vj_flood_tank/init.lua:401 | doğrulandı | entities/npc_vj_creature_base/init.lua:255 |
| `self.AttackAnim` | npc | entities/npc_vj_flood_tank/init.lua:243 | doğrulandı | entities/npc_vj_creature_base/init.lua:2229 |
| `self.AttackAnimDuration` | npc | entities/npc_vj_flood_tank/init.lua:395 | doğrulandı | entities/npc_vj_creature_base/init.lua:2230 |
| `self.AttackAnimTime` | npc | entities/npc_vj_flood_tank/init.lua:396 | doğrulandı | entities/npc_vj_creature_base/init.lua:2231 |
| `self.AttackSeed` | npc | entities/npc_vj_flood_tank/init.lua:390 | doğrulandı | entities/npc_vj_creature_base/init.lua:2225 |
| `self.AttackState` | npc | entities/npc_vj_flood_tank/init.lua:393 | doğrulandı | entities/npc_vj_creature_base/init.lua:2228 |
| `self.AttackType` | npc | entities/npc_vj_flood_carrier/init.lua:180 | doğrulandı | entities/npc_vj_creature_base/init.lua:2227 |
| `self.Behavior` | npc | entities/npc_vj_flood_tank/init.lua:386 | doğrulandı | entities/npc_vj_creature_base/init.lua:82 |
| `self.Bleeds` | npc | entities/npc_vj_flood_combat_elite/init.lua:257 | doğrulandı | entities/npc_vj_creature_base/init.lua:174 |
| `self.BloodParticle` | npc | entities/npc_vj_flood_combat/init.lua:792 | doğrulandı | entities/npc_vj_creature_base/init.lua:181 |
| `self.ConstantlyFaceEnemy` | npc | entities/npc_vj_flood_combat/init.lua:615 | doğrulandı | entities/npc_vj_creature_base/init.lua:143 |
| `self.ConstantlyFaceEnemy_IfVisible` | npc | entities/npc_vj_flood_combat/init.lua:616 | doğrulandı | entities/npc_vj_creature_base/init.lua:144 |
| `self.ConstantlyFaceEnemy_MinDistance` | npc | entities/npc_vj_flood_combat/init.lua:618 | doğrulandı | entities/npc_vj_creature_base/init.lua:147 |
| `self.ConstantlyFaceEnemy_Postures` | npc | entities/npc_vj_flood_combat/init.lua:617 | doğrulandı | entities/npc_vj_creature_base/init.lua:146 |
| `self.CurrentBreathSound` | npc | entities/npc_vj_flood_egg/init.lua:112 | doğrulandı | entities/npc_vj_creature_base/init.lua:1886 |
| `self.Dead` | npc | entities/npc_vj_flood_combat/init.lua:575 | doğrulandı | entities/npc_vj_creature_base/init.lua:3189 |
| `self.DisableChasingEnemy` | npc | entities/npc_vj_flood_infection/init.lua:234 | doğrulandı | entities/npc_vj_creature_base/init.lua:92 |
| `self.EntitiesToSpawn` | spawner | entities/sent_vj_flood_randpureflood/init.lua:39 | doğrulandı | entities/obj_vj_spawner_base/init.lua:15 |
| `self.Flinching` | npc | entities/npc_vj_flood_tank/init.lua:386 | doğrulandı | vj_base/ai/core.lua:162 |
| `self.FollowData` | npc | entities/npc_vj_flood_tank/init.lua:386 | doğrulandı | vj_base/ai/core.lua:112 |
| `self.FootstepSoundLevel` | npc | entities/npc_vj_flood_carrier/init.lua:238 | doğrulandı | entities/npc_vj_creature_base/init.lua:472 |
| `self.FootstepSoundPitch` | npc | entities/npc_vj_flood_carrier/init.lua:238 | doğrulandı | entities/npc_vj_creature_base/init.lua:511 |
| `self.GibOnDeathFilter` | npc | entities/npc_vj_flood_combat/init.lua:339 | doğrulandı | entities/npc_vj_creature_base/init.lua:239 |
| `self.HasDeathCorpse` | npc | entities/npc_vj_flood_combat/init.lua:338 | doğrulandı | entities/npc_vj_creature_base/init.lua:228 |
| `self.HasLeapAttack` | npc | entities/npc_vj_flood_carrier/init.lua:203 | doğrulandı | entities/npc_vj_creature_base/init.lua:309 |
| `self.HasMeleeAttackKnockBack` | npc | entities/npc_vj_flood_ranged/init.lua:131 | doğrulandı | entities/npc_vj_creature_base/init.lua:252 |
| `self.HasPoseParameterLooking` | npc | entities/npc_vj_flood_combat/init.lua:588 | doğrulandı | entities/npc_vj_creature_base/init.lua:149 |
| `self.IsAbleToMeleeAttack` | npc | entities/npc_vj_flood_tank/init.lua:387 | doğrulandı | entities/npc_vj_creature_base/init.lua:1834 |
| `self.LeapAttackMaxDistance` | npc | entities/npc_vj_flood_infection/init.lua:282 | doğrulandı | entities/npc_vj_creature_base/init.lua:319 |
| `self.MeleeAttack_IsPropAttack` | npc | entities/npc_vj_flood_tank/init.lua:397 | doğrulandı | entities/npc_vj_creature_base/init.lua:2234 |
| `self.MeleeAttackAngleRadius` | npc | entities/npc_vj_flood_tank/init.lua:465 | doğrulandı | entities/npc_vj_creature_base/init.lua:260 |
| `self.MeleeAttackAnimationDecreaseLengthAmount` | npc | entities/npc_vj_flood_tank/init.lua:405 | doğrulandı | entities/npc_vj_creature_base/init.lua:257 |
| `self.MeleeAttackDamage` | npc | entities/npc_vj_flood_stalker/init.lua:167 | doğrulandı | entities/npc_vj_creature_base/init.lua:250 |
| `self.MeleeAttackDamageAngleRadius` | npc | entities/npc_vj_flood_tank/init.lua:458 | doğrulandı | entities/npc_vj_creature_base/init.lua:262 |
| `self.MeleeAttackDamageDistance` | npc | entities/npc_vj_flood_stalker/init.lua:168 | doğrulandı | entities/npc_vj_creature_base/init.lua:261 |
| `self.MeleeAttackExtraTimers` | npc | entities/npc_vj_flood_tank/init.lua:421 | doğrulandı | entities/npc_vj_creature_base/init.lua:268 |
| `self.MeleeAttackReps` | npc | entities/npc_vj_flood_tank/init.lua:420 | doğrulandı | entities/npc_vj_creature_base/init.lua:267 |
| `self.MovementType` | npc | entities/npc_vj_flood_carrier/init.lua:224 | doğrulandı | entities/npc_vj_creature_base/init.lua:45 |
| `self.NextAlertSoundT` | npc | entities/npc_vj_flood_tank/init.lua:398 | doğrulandı | entities/npc_vj_creature_base/init.lua:2232 |
| `self.NextAnyAttackTime_Melee` | npc | entities/npc_vj_flood_tank/init.lua:412 | doğrulandı | entities/npc_vj_creature_base/init.lua:266 |
| `self.NextDoAnyAttackT` | npc | entities/npc_vj_flood_tank/init.lua:386 | doğrulandı | vj_base/ai/core.lua:155 |
| `self.NextMeleeAttackTime` | npc | entities/npc_vj_flood_tank/init.lua:416 | doğrulandı | entities/npc_vj_creature_base/init.lua:265 |
| `self.PauseAttacks` | npc | entities/npc_vj_flood_tank/init.lua:386 | doğrulandı | vj_base/ai/core.lua:143 |
| `self.RadiusDamage` | proj | entities/obj_vj_flood_mortar/init.lua:78 | doğrulandı | entities/obj_vj_projectile_base/init.lua:25 |
| `self.SoundTbl_Alert` | npc | entities/npc_vj_flood_combat/init.lua:210 | doğrulandı | entities/npc_vj_creature_base/init.lua:405 |
| `self.SoundTbl_AllyDeath` | npc | entities/npc_vj_flood_combat/init.lua:291 | doğrulandı | entities/npc_vj_creature_base/init.lua:420 |
| `self.SoundTbl_BeforeMeleeAttack` | npc | entities/npc_vj_flood_combat/init.lua:299 | doğrulandı | entities/npc_vj_creature_base/init.lua:408 |
| `self.SoundTbl_CallForHelp` | npc | entities/npc_vj_flood_combat/init.lua:273 | doğrulandı | entities/npc_vj_creature_base/init.lua:406 |
| `self.SoundTbl_CombatIdle` | npc | entities/npc_vj_flood_combat/init.lua:234 | doğrulandı | entities/npc_vj_creature_base/init.lua:394 |
| `self.SoundTbl_Death` | npc | entities/npc_vj_flood_combat/init.lua:301 | doğrulandı | entities/npc_vj_creature_base/init.lua:424 |
| `self.SoundTbl_FootStep` | npc | entities/npc_vj_flood_carrier/init.lua:238 | doğrulandı | entities/npc_vj_creature_base/init.lua:389 |
| `self.SoundTbl_Idle` | npc | entities/npc_vj_flood_combat/init.lua:131 | doğrulandı | entities/npc_vj_creature_base/init.lua:391 |
| `self.SoundTbl_KilledEnemy` | npc | entities/npc_vj_flood_combat/init.lua:279 | doğrulandı | entities/npc_vj_creature_base/init.lua:419 |
| `self.SoundTbl_Pain` | npc | entities/npc_vj_flood_combat/init.lua:300 | doğrulandı | entities/npc_vj_creature_base/init.lua:421 |
| `self.TimeUntilMeleeAttackDamage` | npc | entities/npc_vj_flood_tank/init.lua:411 | doğrulandı | entities/npc_vj_creature_base/init.lua:264 |
| `self.VJ_IsBeingControlled` | npc | autorun/vj_halo3flood_spawn.lua:561 | doğrulandı | vj_base/ai/core.lua:97 |
| `self.VJ_TheController` | npc | autorun/vj_halo3flood_spawn.lua:575 | doğrulandı | vj_base/ai/core.lua:99 |
| `self.VJ_TheControllerBullseye` | npc | entities/npc_vj_flood_carrier/init.lua:215 | doğrulandı | vj_base/ai/core.lua:101 |
| `self.VJ_TheControllerEntity` | npc | autorun/vj_halo3flood_spawn.lua:690 | doğrulandı | vj_base/ai/core.lua:100 |
| `self:AddExtraAttackTimer` | npc | entities/npc_vj_flood_tank/init.lua:423 | doğrulandı | vj_base/ai/core.lua:2030 |
| `self:CreateGibEntity` | npc | entities/npc_vj_flood_carrier/init.lua:114 | doğrulandı | vj_base/ai/core.lua:295 |
| `self:EmitSound` | npc | entities/npc_vj_flood_stalker/init.lua:173 | doğrulandı | vj_base/funcs.lua:89 |
| `self:ExecuteMeleeAttack` | npc | entities/npc_vj_flood_stalker/init.lua:169 | doğrulandı | entities/npc_vj_creature_base/init.lua:2449 |
| `self:ExecuteRangeAttack` | npc | entities/npc_vj_flood_mortar/init.lua:85 | doğrulandı | entities/npc_vj_creature_base/init.lua:2623 |
| `self:GetAttackTimer` | npc | entities/npc_vj_flood_tank/init.lua:412 | doğrulandı | vj_base/ai/core.lua:972 |
| `self:GetSoundPitch` | npc | entities/npc_vj_flood_carrier/init.lua:238 | doğrulandı | vj_base/ai/core.lua:940 |
| `self:HandleGibOnDeath` | npc | entities/npc_vj_flood_hivemind/init.lua:84 | doğrulandı | entities/npc_vj_creature_base/init.lua:917 |
| `self:MaintainAlertBehavior` | npc | entities/npc_vj_flood_tank/init.lua:414 | doğrulandı | entities/npc_vj_creature_base/init.lua:1744 |
| `self:OnMeleeAttack` | npc | entities/npc_vj_flood_tank/init.lua:399 | doğrulandı | entities/npc_vj_creature_base/init.lua:708 |
| `self:PlayAnim` | npc | autorun/vj_halo3flood_spawn.lua:557 | doğrulandı | vj_base/ai/core.lua:631 |
| `self:PlaySoundSystem` | npc | entities/npc_vj_flood_tank/init.lua:400 | doğrulandı | vj_base/ai/core.lua:2944 |
| `self:SCHEDULE_GOTO_POSITION` | npc | entities/npc_vj_flood_infection/init.lua:256 | doğrulandı | vj_base/ai/schedules.lua:23 |
| `self:SetPhysicsDamageScale` | npc | entities/npc_vj_flood_mortar/init.lua:78 | doğrulandı | vj_base/ai/core.lua:1384 |
| `self:SetPlaybackRate` | npc | entities/npc_vj_flood_carrier/init.lua:181 | doğrulandı | vj_base/funcs.lua:874 |
| `self:SetTurnTarget` | npc | entities/npc_vj_flood_carrier/init.lua:74 | doğrulandı | vj_base/ai/core.lua:1043 |
| `self:StartEngineTask` | npc | entities/npc_vj_flood_carrier/init.lua:95 | doğrulandı | vj_base/ai/schedules.lua:549 |
| `self:StopAttacks` | npc | entities/npc_vj_flood_tank/init.lua:413 | doğrulandı | entities/npc_vj_creature_base/init.lua:2730 |
| `self:Visible` | npc | entities/npc_vj_flood_combat/init.lua:470 | doğrulandı | entities/npc_vj_creature_base/init.lua:2153 |
| `SpawnControllerObject.VJCE_Player` | controller | autorun/vj_halo3flood_spawn.lua:692 | doğrulandı | entities/obj_vj_controller/init.lua:568 |
| `SpawnControllerObject:SetControlledNPC` | controller | autorun/vj_halo3flood_spawn.lua:693 | doğrulandı | entities/obj_vj_controller/init.lua:76 |
| `SpawnControllerObject:StartControlling` | controller | autorun/vj_halo3flood_spawn.lua:695 | doğrulandı | entities/obj_vj_controller/init.lua:216 |
| `SWEP.AnimTbl_Idle` | swep | weapons/weapon_vj_halo_needler/shared.lua:56 | doğrulandı | weapons/weapon_vj_base/shared.lua:99 |
| `SWEP.Author` | swep | weapons/weapon_vj_halo_spiker/shared.lua:5 | doğrulandı | weapons/weapon_vj_base/shared.lua:12 |
| `SWEP.Category` | swep | weapons/weapon_vj_halo_spiker/shared.lua:9 | doğrulandı | weapons/weapon_vj_base/shared.lua:16 |
| `SWEP.Contact` | swep | weapons/weapon_vj_halo_spiker/shared.lua:6 | doğrulandı | weapons/weapon_vj_base/shared.lua:13 |
| `SWEP.HasIdleAnimation` | swep | weapons/weapon_vj_halo_needler/shared.lua:55 | doğrulandı | weapons/weapon_vj_base/shared.lua:98 |
| `SWEP.HoldType` | swep | weapons/weapon_vj_halo_spiker/shared.lua:13 | doğrulandı | weapons/weapon_vj_base/shared.lua:23 |
| `SWEP.Instructions` | swep | weapons/weapon_vj_halo_spiker/shared.lua:8 | doğrulandı | weapons/weapon_vj_base/shared.lua:15 |
| `SWEP.MadeForNPCsOnly` | swep | weapons/weapon_vj_halo_spiker/shared.lua:11 | doğrulandı | weapons/weapon_vj_base/shared.lua:19 |
| `SWEP.NPC_CustomSpread` | swep | weapons/weapon_vj_halo_spiker/shared.lua:16 | doğrulandı | weapons/weapon_vj_base/shared.lua:39 |
| `SWEP.NPC_ExtraFireSound` | swep | weapons/weapon_vj_halo_rpg/shared.lua:23 | doğrulandı | weapons/weapon_vj_base/shared.lua:60 |
| `SWEP.NPC_NextPrimaryFire` | swep | weapons/weapon_vj_halo_spiker/shared.lua:15 | doğrulandı | weapons/weapon_vj_base/shared.lua:36 |
| `SWEP.NPC_ReloadSound` | swep | weapons/weapon_vj_halo_plasmarifle/shared.lua:30 | doğrulandı | weapons/weapon_vj_base/shared.lua:50 |
| `SWEP.NPC_TimeUntilFire` | swep | weapons/weapon_vj_halo_spiker/shared.lua:17 | doğrulandı | weapons/weapon_vj_base/shared.lua:37 |
| `SWEP.NPC_TimeUntilFireExtraTimers` | swep | weapons/weapon_vj_halo_spiker/shared.lua:18 | doğrulandı | weapons/weapon_vj_base/shared.lua:38 |
| `SWEP.OnPrimaryAttack` | swep | weapons/weapon_vj_halo_needler/shared.lua:59 | doğrulandı | weapons/weapon_vj_base/shared.lua:215 |
| `SWEP.Primary.Ammo` | swep | weapons/weapon_vj_halo_spiker/shared.lua:27 | doğrulandı | weapons/weapon_vj_base/shared.lua:137 |
| `SWEP.Primary.Automatic` | swep | weapons/weapon_vj_halo_needler/shared.lua:40 | doğrulandı | weapons/weapon_vj_base/shared.lua:127 |
| `SWEP.Primary.ClipSize` | swep | weapons/weapon_vj_halo_spiker/shared.lua:26 | doğrulandı | weapons/weapon_vj_base/shared.lua:138 |
| `SWEP.Primary.Cone` | swep | weapons/weapon_vj_halo_needler/shared.lua:36 | doğrulandı | weapons/weapon_vj_base/shared.lua:132 |
| `SWEP.Primary.Damage` | swep | weapons/weapon_vj_halo_spiker/shared.lua:24 | doğrulandı | weapons/weapon_vj_base/shared.lua:125 |
| `SWEP.Primary.Delay` | swep | weapons/weapon_vj_halo_needler/shared.lua:37 | doğrulandı | weapons/weapon_vj_base/shared.lua:133 |
| `SWEP.Primary.DisableBulletCode` | swep | weapons/weapon_vj_halo_needler/shared.lua:47 | doğrulandı | weapons/weapon_vj_base/shared.lua:124 |
| `SWEP.Primary.DistantSound` | swep | weapons/weapon_vj_halo_spiker/shared.lua:36 | doğrulandı | weapons/weapon_vj_base/shared.lua:146 |
| `SWEP.Primary.Force` | swep | weapons/weapon_vj_halo_spiker/shared.lua:25 | doğrulandı | weapons/weapon_vj_base/shared.lua:130 |
| `SWEP.Primary.HasDistantSound` | swep | weapons/weapon_vj_halo_needler/shared.lua:43 | doğrulandı | weapons/weapon_vj_base/shared.lua:147 |
| `SWEP.Primary.NumberOfShots` | swep | weapons/weapon_vj_halo_shotgun/shared.lua:24 | doğrulandı | weapons/weapon_vj_base/shared.lua:129 |
| `SWEP.Primary.Recoil` | swep | weapons/weapon_vj_halo_needler/shared.lua:35 | doğrulandı | weapons/weapon_vj_base/shared.lua:131 |
| `SWEP.Primary.Sound` | swep | weapons/weapon_vj_halo_spiker/shared.lua:28 | doğrulandı | weapons/weapon_vj_base/shared.lua:142 |
| `SWEP.Primary.TakeAmmo` | swep | weapons/weapon_vj_halo_needler/shared.lua:39 | doğrulandı | weapons/weapon_vj_base/shared.lua:136 |
| `SWEP.Primary.Tracer` | swep | weapons/weapon_vj_halo_needler/shared.lua:38 | doğrulandı | weapons/weapon_vj_base/shared.lua:134 |
| `SWEP.Primary.TracerType` | swep | weapons/weapon_vj_halo_spiker/shared.lua:42 | doğrulandı | weapons/weapon_vj_base/shared.lua:135 |
| `SWEP.PrimaryEffects_DynamicLightColor` | swep | weapons/weapon_vj_halo_spiker/shared.lua:46 | doğrulandı | weapons/weapon_vj_base/shared.lua:162 |
| `SWEP.PrimaryEffects_MuzzleAttachment` | swep | weapons/weapon_vj_halo_spiker/shared.lua:43 | doğrulandı | weapons/weapon_vj_base/shared.lua:155 |
| `SWEP.PrimaryEffects_MuzzleFlash` | swep | weapons/weapon_vj_halo_spiker/shared.lua:44 | doğrulandı | weapons/weapon_vj_base/shared.lua:152 |
| `SWEP.PrimaryEffects_ShellType` | swep | weapons/weapon_vj_halo_shotgun/shared.lua:30 | doğrulandı | weapons/weapon_vj_base/shared.lua:158 |
| `SWEP.PrimaryEffects_SpawnDynamicLight` | swep | weapons/weapon_vj_halo_needler/shared.lua:46 | doğrulandı | weapons/weapon_vj_base/shared.lua:159 |
| `SWEP.PrimaryEffects_SpawnShells` | swep | weapons/weapon_vj_halo_spiker/shared.lua:45 | doğrulandı | weapons/weapon_vj_base/shared.lua:156 |
| `SWEP.PrintName` | swep | weapons/weapon_vj_halo_spiker/shared.lua:4 | doğrulandı | weapons/weapon_vj_base/shared.lua:11 |
| `SWEP.Purpose` | swep | weapons/weapon_vj_halo_spiker/shared.lua:7 | doğrulandı | weapons/weapon_vj_base/shared.lua:14 |
| `SWEP.Reload_TimeUntilAmmoIsSet` | swep | weapons/weapon_vj_halo_needler/shared.lua:52 | doğrulandı | weapons/weapon_vj_base/shared.lua:104 |
| `SWEP.Slot` | swep | weapons/weapon_vj_halo_needler/shared.lua:12 | doğrulandı | weapons/weapon_vj_base/shared.lua:86 |
| `SWEP.SlotPos` | swep | weapons/weapon_vj_halo_needler/shared.lua:13 | doğrulandı | weapons/weapon_vj_base/shared.lua:87 |
| `SWEP.UseHands` | swep | weapons/weapon_vj_halo_needler/shared.lua:14 | doğrulandı | weapons/weapon_vj_base/shared.lua:77 |
| `SWEP.WorldModel` | swep | weapons/weapon_vj_halo_spiker/shared.lua:12 | doğrulandı | weapons/weapon_vj_base/shared.lua:27 |
| `SWEP.WorldModel_CustomPositionAngle` | swep | weapons/weapon_vj_halo_spiker/shared.lua:21 | doğrulandı | weapons/weapon_vj_base/shared.lua:29 |
| `SWEP.WorldModel_CustomPositionOrigin` | swep | weapons/weapon_vj_halo_spiker/shared.lua:22 | doğrulandı | weapons/weapon_vj_base/shared.lua:30 |
| `SWEP.WorldModel_UseCustomPosition` | swep | weapons/weapon_vj_halo_spiker/shared.lua:20 | doğrulandı | weapons/weapon_vj_base/shared.lua:28 |
| `v.CallForHelpDistance` | npc | entities/npc_vj_flood_hivemind/init.lua:252 | doğrulandı | entities/npc_vj_creature_base/init.lua:120 |
| `v.IsVJBaseCorpse` | npc | entities/npc_vj_flood_infection/init.lua:242 | doğrulandı | entities/obj_vj_gib/shared.lua:8 |
| `v.IsVJBaseWeapon` | npc | entities/npc_vj_flood_combat/init.lua:718 | doğrulandı | weapons/weapon_vj_base/shared.lua:6 |
| `v.LeapAttackDamage` | npc | entities/npc_vj_flood_hivemind/init.lua:258 | doğrulandı | entities/npc_vj_creature_base/init.lua:310 |
| `v.MeleeAttackDamage` | npc | entities/npc_vj_flood_hivemind/init.lua:256 | doğrulandı | entities/npc_vj_creature_base/init.lua:250 |
| `v.VJ_NPC_Class` | npc | entities/npc_vj_flood_combat/init.lua:472 | doğrulandı | entities/npc_vj_creature_base/init.lua:98 |
| `victim.AnimTbl_Death` | npc | autorun/vj_halo3flood_spawn.lua:306 | doğrulandı | entities/npc_vj_creature_base/init.lua:223 |
| `victim.HasDeathCorpse` | npc | autorun/vj_halo3flood_spawn.lua:274 | doğrulandı | entities/npc_vj_creature_base/init.lua:228 |
| `victim.IsVJBaseSNPC` | npc | autorun/vj_halo3flood_spawn.lua:273 | doğrulandı | entities/npc_vj_creature_base/shared.lua:9 |
| `victim.SoundTbl_FootStep` | npc | autorun/vj_halo3flood_spawn.lua:277 | doğrulandı | entities/npc_vj_creature_base/init.lua:389 |
| `VJ.AddCategoryInfo` | global | autorun/vj_halo3flood_spawn.lua:34 | doğrulandı | autorun/vj_controls.lua:26 |
| `VJ.AddClientConVar` | global | autorun/vj_halo3flood_spawn.lua:732 | doğrulandı | autorun/vj_controls.lua:187 |
| `VJ.AddConVar` | global | autorun/vj_halo3flood_spawn.lua:721 | doğrulandı | autorun/vj_controls.lua:174 |
| `VJ.AddNPC` | global | autorun/vj_halo3flood_spawn.lua:35 | doğrulandı | autorun/vj_controls.lua:75 |
| `VJ.AddNPCWeapon` | global | autorun/vj_halo3flood_spawn.lua:22 | doğrulandı | autorun/vj_controls.lua:112 |
| `VJ.AddPlugin` | global | autorun/vj_halo3flood_spawn.lua:864 | doğrulandı | autorun/vj_controls.lua:16 |
| `VJ.ANIM_TYPE_GESTURE` | global | entities/npc_vj_flood_tank/init.lua:406 | doğrulandı | vj_base/enums.lua:132 |
| `VJ.AnimDurationEx` | global | autorun/vj_halo3flood_spawn.lua:308 | doğrulandı | vj_base/funcs.lua:382 |
| `VJ.ApplyRadiusDamage` | global | entities/npc_vj_flood_carrier/init.lua:163 | doğrulandı | vj_base/funcs.lua:695 |
| `VJ.ATTACK_STATE_STARTED` | global | entities/npc_vj_flood_tank/init.lua:393 | doğrulandı | vj_base/enums.lua:77 |
| `VJ.ATTACK_TYPE_LEAP` | global | entities/npc_vj_flood_carrier/init.lua:193 | doğrulandı | vj_base/enums.lua:71 |
| `VJ.ATTACK_TYPE_MELEE` | global | entities/npc_vj_flood_carrier/init.lua:180 | doğrulandı | vj_base/enums.lua:69 |
| `VJ.BLOOD_COLOR_YELLOW` | global | entities/npc_vj_flood_stalker/init.lua:16 | doğrulandı | vj_base/enums.lua:145 |
| `VJ.CalculateTrajectory` | global | entities/npc_vj_flood_mortar/init.lua:63 | doğrulandı | vj_base/funcs.lua:497 |
| `VJ.Color2Byte` | global | entities/npc_vj_flood_carrier/init.lua:103 | doğrulandı | vj_base/funcs.lua:851 |
| `VJ.CreateSound` | global | entities/npc_vj_flood_mortar/init.lua:102 | doğrulandı | vj_base/funcs.lua:74 |
| `VJ.EmitSound` | global | autorun/vj_halo3flood_spawn.lua:352 | doğrulandı | vj_base/funcs.lua:89 |
| `VJ.GetNearestDistance` | global | entities/npc_vj_flood_carrier/init.lua:201 | doğrulandı | vj_base/funcs.lua:172 |
| `VJ.HasValue` | global | autorun/vj_halo3flood_spawn.lua:100 | doğrulandı | vj_base/funcs.lua:54 |
| `VJ.PICK` | global | autorun/vj_halo3flood_spawn.lua:197 | doğrulandı | vj_base/funcs.lua:28 |
| `VJ.SET` | global | entities/npc_vj_flood_carrier/init.lua:47 | doğrulandı | vj_base/funcs.lua:43 |
| `VJ.STOPSOUND` | global | entities/npc_vj_flood_egg/init.lua:111 | doğrulandı | vj_base/funcs.lua:70 |
| `VJ_BEHAVIOR_PASSIVE` | global | entities/npc_vj_flood_tank/init.lua:386 | doğrulandı | vj_base/enums.lua:56 |
| `VJ_BEHAVIOR_PASSIVE_NATURE` | global | entities/npc_vj_flood_tank/init.lua:386 | doğrulandı | vj_base/enums.lua:57 |
| `VJ_MOVETYPE_GROUND` | global | autorun/vj_halo3flood_spawn.lua:233 | doğrulandı | vj_base/enums.lua:47 |
| `VJ_MOVETYPE_STATIONARY` | global | autorun/vj_halo3flood_spawn.lua:189 | doğrulandı | vj_base/enums.lua:50 |
| `VJ_STATE_NONE` | global | autorun/vj_halo3flood_spawn.lua:235 | doğrulandı | vj_base/enums.lua:60 |
| `VJ_STATE_ONLY_ANIMATION_CONSTANT` | global | autorun/vj_halo3flood_spawn.lua:191 | doğrulandı | vj_base/enums.lua:63 |
| `wep.NPC_NextPrimaryFire` | swep | entities/npc_vj_flood_combat/init.lua:693 | doğrulandı | weapons/weapon_vj_base/shared.lua:36 |
| `wep.NPC_NextPrimaryFireT` | swep | entities/npc_vj_flood_combat/init.lua:691 | doğrulandı | weapons/weapon_vj_base/shared.lua:283 |
| `wep.NPC_TimeUntilFireExtraTimers` | swep | entities/npc_vj_flood_combat/init.lua:694 | doğrulandı | weapons/weapon_vj_base/shared.lua:38 |
| `wep:PrimaryAttack` | swep | entities/npc_vj_flood_combat/init.lua:692 | doğrulandı | weapons/weapon_vj_base/shared.lua:652 |
| `x.IsVJBaseSNPC` | npc | entities/npc_vj_flood_combat/init.lua:822 | doğrulandı | entities/npc_vj_creature_base/shared.lua:9 |

### 2.2 Eklentinin kendi adları

| Ad | Kapsam | İlk kullanım (çıktı, dosya:satır) | Durum | VJ Base 3.2.0 / eklenti tanımı |
|---|---|---|---|---|
| `ENT.Accuracy` | proj | entities/obj_vj_halo_needle/init.lua:14 | eklenti | entities/obj_vj_halo_needle/init.lua:14 |
| `ENT.AdjustedValues` | npc | entities/npc_vj_flood_combat/init.lua:335 | eklenti | entities/npc_vj_flood_combat/init.lua:335 |
| `ENT.AlwaysHaveCamo` | npc | entities/npc_vj_flood_combat_elite_invis/init.lua:8 | eklenti | entities/npc_vj_flood_combat_elite_invis/init.lua:8 |
| `ENT.AmountCheck` | npc | entities/npc_vj_flood_hivemind/init.lua:192 | eklenti | entities/npc_vj_flood_hivemind/init.lua:192 |
| `ENT.AttemptSpawn` | npc | entities/npc_vj_flood_hivemind/init.lua:169 | eklenti | entities/npc_vj_flood_hivemind/init.lua:169 |
| `ENT.BonemergeEditor` | npc | entities/npc_vj_flood_combat/init.lua:336 | eklenti | entities/npc_vj_flood_combat/init.lua:336 |
| `ENT.Camo` | npc | entities/npc_vj_flood_combat/init.lua:810 | eklenti | entities/npc_vj_flood_combat/init.lua:810 |
| `ENT.CamoRegenTime` | npc | entities/npc_vj_flood_combat_elite/init.lua:12 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:12 |
| `ENT.CanDoInfection` | npc | entities/npc_vj_flood_infection/init.lua:124 | eklenti | entities/npc_vj_flood_infection/init.lua:124 |
| `ENT.CanRegenCamo` | npc | entities/npc_vj_flood_combat_elite/init.lua:11 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:11 |
| `ENT.CanShootEnemy` | npc | entities/npc_vj_flood_ranged/init.lua:204 | eklenti | entities/npc_vj_flood_ranged/init.lua:204 |
| `ENT.CanSpawnWithWeapon` | npc | entities/npc_vj_flood_combat/init.lua:85 | eklenti | entities/npc_vj_flood_combat/init.lua:85 |
| `ENT.CarrierExplode` | npc | entities/npc_vj_flood_carrier/init.lua:161 | eklenti | entities/npc_vj_flood_carrier/init.lua:161 |
| `ENT.CarrierGibs` | npc | entities/npc_vj_flood_carrier/init.lua:100 | eklenti | entities/npc_vj_flood_carrier/init.lua:100 |
| `ENT.CreateCombatForm` | npc | entities/npc_vj_flood_infection/init.lua:318 | eklenti | entities/npc_vj_flood_infection/init.lua:318 |
| `ENT.CreateMuffins` | npc | entities/npc_vj_flood_combat/init.lua:357 | eklenti | entities/npc_vj_flood_combat/init.lua:357 |
| `ENT.Default` | npc | entities/npc_vj_flood_stalker/init.lua:119 | eklenti | entities/npc_vj_flood_stalker/init.lua:119 |
| `ENT.EnhanceFlood` | npc | entities/npc_vj_flood_hivemind/init.lua:247 | eklenti | entities/npc_vj_flood_hivemind/init.lua:247 |
| `ENT.FindMortarSpot` | npc | entities/npc_vj_flood_hivemind/init.lua:159 | eklenti | entities/npc_vj_flood_hivemind/init.lua:159 |
| `ENT.FireNeedle` | npc | entities/npc_vj_flood_ranged/init.lua:333 | eklenti | entities/npc_vj_flood_ranged/init.lua:333 |
| `ENT.Flood_DeathAnimation` | npc | entities/npc_vj_flood_mortar/init.lua:66 | eklenti | entities/npc_vj_flood_mortar/init.lua:66 |
| `ENT.Flood_Init` | npc | entities/npc_vj_flood_combat_elite/init.lua:134 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:134 |
| `ENT.Flood_LeapHit` | npc | entities/npc_vj_flood_infection/init.lua:338 | eklenti | entities/npc_vj_flood_infection/init.lua:338 |
| `ENT.Flood_LeapVelocityForward` | npc | entities/npc_vj_flood_carrier/init.lua:49 | eklenti | entities/npc_vj_flood_carrier/init.lua:49 |
| `ENT.Flood_LeapVelocityUp` | npc | entities/npc_vj_flood_carrier/init.lua:50 | eklenti | entities/npc_vj_flood_carrier/init.lua:50 |
| `ENT.Flood_OnThink` | npc | entities/npc_vj_flood_combat_elite/init.lua:256 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:256 |
| `ENT.Flood_ThinkMuffins` | npc | entities/npc_vj_flood_combat/init.lua:450 | eklenti | entities/npc_vj_flood_combat/init.lua:450 |
| `ENT.FloodControl` | npc | entities/npc_vj_flood_carrier/init.lua:213 | eklenti | entities/npc_vj_flood_carrier/init.lua:213 |
| `ENT.ForceMeleeAttack` | npc | entities/npc_vj_flood_tank/init.lua:384 | eklenti | entities/npc_vj_flood_tank/init.lua:384 |
| `ENT.HumanSounds` | npc | entities/npc_vj_flood_combat/init.lua:178 | eklenti | entities/npc_vj_flood_combat/init.lua:178 |
| `ENT.InfectableHL2Models` | npc | entities/npc_vj_flood_infection/init.lua:279 | eklenti | entities/npc_vj_flood_infection/init.lua:279 |
| `ENT.InfectionAI` | npc | entities/npc_vj_flood_infection/init.lua:215 | eklenti | entities/npc_vj_flood_infection/init.lua:215 |
| `ENT.IsBehindMe` | npc | entities/npc_vj_flood_tank/init.lua:430 | eklenti | entities/npc_vj_flood_tank/init.lua:430 |
| `ENT.IsHalo3Infection` | proj | entities/obj_vj_flood_mortar/init.lua:27 | eklenti | entities/npc_vj_flood_infection/init.lua:102 |
| `ENT.IsHalo3Projectile` | proj | entities/obj_vj_flood_mortar/init.lua:28 | eklenti | entities/obj_vj_flood_mortar/init.lua:28 |
| `ENT.Latch` | npc | entities/npc_vj_flood_infection/init.lua:133 | eklenti | entities/npc_vj_flood_infection/init.lua:133 |
| `ENT.LatchAI` | npc | entities/npc_vj_flood_infection/init.lua:155 | eklenti | entities/npc_vj_flood_infection/init.lua:155 |
| `ENT.MuffinFollowCode` | npc | autorun/vj_halo3flood_spawn.lua:481 | eklenti | autorun/vj_halo3flood_spawn.lua:481 |
| `ENT.MuffinInfection` | npc | entities/npc_vj_flood_combat/init.lua:467 | eklenti | entities/npc_vj_flood_combat/init.lua:467 |
| `ENT.NextRegen` | npc | entities/npc_vj_flood_carrier/init.lua:150 | eklenti | entities/npc_vj_flood_carrier/init.lua:150 |
| `ENT.NextWepCheckT` | npc | entities/npc_vj_flood_combat/init.lua:573 | eklenti | entities/npc_vj_flood_combat/init.lua:573 |
| `ENT.NoFloodDetected` | npc | entities/npc_vj_flood_hivemind/init.lua:188 | eklenti | entities/npc_vj_flood_hivemind/init.lua:188 |
| `ENT.Not_Finished` | npc | entities/npc_vj_flood_combat/init.lua:84 | eklenti | entities/npc_vj_flood_combat/init.lua:84 |
| `ENT.OnTransformed` | npc | entities/npc_vj_flood_stalker/init.lua:192 | eklenti | entities/npc_vj_flood_stalker/init.lua:192 |
| `ENT.PureType` | npc | entities/npc_vj_flood_stalker/init.lua:118 | eklenti | entities/npc_vj_flood_stalker/init.lua:118 |
| `ENT.RandomSpitChance` | npc | entities/npc_vj_flood_tank/init.lua:12 | eklenti | entities/npc_vj_flood_tank/init.lua:12 |
| `ENT.RegenerateHealth` | npc | entities/npc_vj_flood_carrier/init.lua:151 | eklenti | entities/npc_vj_flood_carrier/init.lua:151 |
| `ENT.ShootPosFlood` | npc | entities/npc_vj_flood_ranged/init.lua:351 | eklenti | entities/npc_vj_flood_ranged/init.lua:351 |
| `ENT.SoundTbl_Assimilation` | npc | entities/npc_vj_flood_combat/init.lua:82 | eklenti | entities/npc_vj_flood_combat/init.lua:82 |
| `ENT.SoundTbl_SackIdle` | npc | entities/npc_vj_flood_egg/init.lua:24 | eklenti | entities/npc_vj_flood_egg/init.lua:24 |
| `ENT.SoundTbl_Spew` | npc | entities/npc_vj_flood_tank/init.lua:57 | eklenti | entities/npc_vj_flood_tank/init.lua:57 |
| `ENT.SoundTbl_Thud` | npc | entities/npc_vj_flood_tank/init.lua:128 | eklenti | entities/npc_vj_flood_tank/init.lua:128 |
| `ENT.SpawnableWeapons` | npc | entities/npc_vj_flood_combat_elite/init.lua:127 | eklenti | entities/npc_vj_flood_combat/init.lua:179 |
| `ENT.SpawnFlood` | npc | entities/npc_vj_flood_carrier/init.lua:136 | eklenti | entities/npc_vj_flood_carrier/init.lua:136 |
| `ENT.SpawnFunction` | npc | entities/npc_vj_flood_egg/init.lua:74 | eklenti | entities/npc_vj_flood_egg/init.lua:74 |
| `ENT.SpawnWithWeapons` | npc | entities/npc_vj_flood_combat/init.lua:162 | eklenti | entities/npc_vj_flood_combat/init.lua:162 |
| `ENT.Speed` | proj | entities/obj_vj_halo_needle/init.lua:13 | eklenti | effects/vj_haloce_plasma/init.lua:10 |
| `ent.tbl_EnemyMuffins` | npc | entities/npc_vj_flood_combat/init.lua:409 | eklenti | entities/npc_vj_flood_combat/init.lua:410 |
| `ent.tbl_EnhanceFX` | npc | autorun/vj_halo3flood_spawn.lua:131 | eklenti | autorun/vj_halo3flood_spawn.lua:131 |
| `ENT.Transform` | npc | entities/npc_vj_flood_stalker/init.lua:214 | eklenti | entities/npc_vj_flood_stalker/init.lua:214 |
| `ENT.Unlatch` | npc | entities/npc_vj_flood_infection/init.lua:191 | eklenti | entities/npc_vj_flood_infection/init.lua:191 |
| `ENT.VJ_CreateBoneMerge` | npc | autorun/vj_halo3flood_spawn.lua:455 | eklenti | autorun/vj_halo3flood_spawn.lua:455 |
| `ent.VJ_NextPushInfectionOffT` | npc | entities/npc_vj_flood_infection/init.lua:148 | eklenti | entities/npc_vj_flood_infection/init.lua:148 |
| `f:OnTransformed` | npc | entities/npc_vj_flood_stalker/init.lua:231 | eklenti | entities/npc_vj_flood_stalker/init.lua:192 |
| `flood.Bonemerge` | npc | autorun/vj_halo3flood_spawn.lua:329 | eklenti | autorun/vj_halo3flood_spawn.lua:478 |
| `flood.CanSpawnWithWeapon` | npc | autorun/vj_halo3flood_spawn.lua:182 | eklenti | entities/npc_vj_flood_combat/init.lua:85 |
| `flood.Not_Finished` | npc | entities/npc_vj_flood_combat/init.lua:782 | eklenti | entities/npc_vj_flood_combat/init.lua:84 |
| `flood.SoundTbl_Assimilation` | npc | autorun/vj_halo3flood_spawn.lua:197 | eklenti | entities/npc_vj_flood_combat/init.lua:82 |
| `flood:CreateMuffins` | npc | autorun/vj_halo3flood_spawn.lua:188 | eklenti | entities/npc_vj_flood_combat/init.lua:357 |
| `flood:VJ_CreateBoneMerge` | npc | autorun/vj_halo3flood_spawn.lua:194 | eklenti | autorun/vj_halo3flood_spawn.lua:455 |
| `flood:VJ_SetClearPos` | npc | autorun/vj_halo3flood_spawn.lua:180 | eklenti | autorun/vj_halo3flood_spawn.lua:580 |
| `self.Accuracy` | proj | entities/obj_vj_halo_needle/init.lua:71 | eklenti | entities/obj_vj_halo_needle/init.lua:14 |
| `self.Activated` | proj | entities/obj_vj_flood_mortar/init.lua:46 | eklenti | entities/obj_vj_flood_mortar/init.lua:46 |
| `self.AdjustedValues` | npc | entities/npc_vj_flood_combat/init.lua:337 | eklenti | entities/npc_vj_flood_combat/init.lua:335 |
| `self.AlwaysHaveCamo` | npc | entities/npc_vj_flood_combat_elite/init.lua:142 | eklenti | entities/npc_vj_flood_combat_elite_invis/init.lua:8 |
| `self.BioMass` | npc | entities/npc_vj_flood_hivemind/init.lua:113 | eklenti | entities/npc_vj_flood_hivemind/init.lua:113 |
| `self.Bonemerge` | npc | entities/npc_vj_flood_combat/init.lua:337 | eklenti | autorun/vj_halo3flood_spawn.lua:478 |
| `self.CamoMeter` | npc | entities/npc_vj_flood_combat_elite/init.lua:143 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:143 |
| `self.CamoRegenTime` | npc | entities/npc_vj_flood_combat_elite/init.lua:275 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:12 |
| `self.CanChaseWeapon` | npc | entities/npc_vj_flood_combat/init.lua:137 | eklenti | entities/npc_vj_flood_combat/init.lua:137 |
| `self.CanDoFloodCheck` | npc | entities/npc_vj_flood_hivemind/init.lua:145 | eklenti | entities/npc_vj_flood_hivemind/init.lua:145 |
| `self.CanRegenCamo` | npc | entities/npc_vj_flood_combat_elite/init.lua:274 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:11 |
| `self.CanScale` | npc | entities/npc_vj_flood_carrier/init.lua:188 | eklenti | entities/npc_vj_flood_carrier/init.lua:206 |
| `self.CanSpawnWithWeapon` | npc | entities/npc_vj_flood_combat/init.lua:163 | eklenti | entities/npc_vj_flood_combat/init.lua:85 |
| `self.ChaseWeapon` | npc | entities/npc_vj_flood_combat/init.lua:138 | eklenti | entities/npc_vj_flood_combat/init.lua:138 |
| `self.corpse` | npc | entities/npc_vj_flood_infection/init.lua:105 | eklenti | entities/npc_vj_flood_infection/init.lua:105 |
| `self.CurrentSound` | npc | entities/npc_vj_flood_egg/init.lua:86 | eklenti | entities/npc_vj_flood_egg/init.lua:89 |
| `self.Default` | npc | entities/npc_vj_flood_stalker/init.lua:209 | eklenti | entities/npc_vj_flood_stalker/init.lua:119 |
| `self.Enhanced` | npc | entities/npc_vj_flood_hivemind/init.lua:123 | eklenti | entities/npc_vj_flood_hivemind/init.lua:123 |
| `self.Explode` | npc | entities/npc_vj_flood_carrier/init.lua:68 | eklenti | entities/npc_vj_flood_carrier/init.lua:68 |
| `self.Flood_Init` | npc | entities/npc_vj_flood_combat/init.lua:143 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:134 |
| `self.Flood_LeapVelocityForward` | npc | entities/npc_vj_flood_carrier/init.lua:76 | eklenti | entities/npc_vj_flood_carrier/init.lua:49 |
| `self.Flood_LeapVelocityUp` | npc | entities/npc_vj_flood_carrier/init.lua:76 | eklenti | entities/npc_vj_flood_carrier/init.lua:50 |
| `self.Flood_OnThink` | npc | entities/npc_vj_flood_combat/init.lua:636 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:256 |
| `self.FloodControl` | npc | entities/npc_vj_flood_combat/init.lua:577 | eklenti | entities/npc_vj_flood_carrier/init.lua:213 |
| `self.HasCamo` | npc | entities/npc_vj_flood_combat_elite/init.lua:141 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:141 |
| `self.HasShield` | npc | entities/npc_vj_flood_combat_elite/init.lua:138 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:138 |
| `self.InfectableHL2Models` | npc | entities/npc_vj_flood_infection/init.lua:242 | eklenti | entities/npc_vj_flood_infection/init.lua:279 |
| `self.IsBlocking` | npc | entities/npc_vj_flood_tank/init.lua:229 | eklenti | entities/npc_vj_flood_tank/init.lua:229 |
| `self.IsHalo3Infection` | npc | entities/npc_vj_flood_infection/init.lua:102 | eklenti | entities/npc_vj_flood_infection/init.lua:102 |
| `self.IsLatched` | npc | entities/npc_vj_flood_infection/init.lua:106 | eklenti | entities/npc_vj_flood_infection/init.lua:106 |
| `self.IsUsingCamo` | npc | entities/npc_vj_flood_combat_elite/init.lua:145 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:145 |
| `self.LatchBone` | npc | entities/npc_vj_flood_infection/init.lua:108 | eklenti | entities/npc_vj_flood_infection/init.lua:108 |
| `self.LatchedEnt` | npc | entities/npc_vj_flood_infection/init.lua:107 | eklenti | entities/npc_vj_flood_infection/init.lua:107 |
| `self.LatchT` | npc | entities/npc_vj_flood_infection/init.lua:109 | eklenti | entities/npc_vj_flood_infection/init.lua:109 |
| `self.MaxAmmo` | npc | entities/npc_vj_flood_combat/init.lua:171 | eklenti | entities/npc_vj_flood_combat/init.lua:171 |
| `self.MortarPositions` | npc | entities/npc_vj_flood_hivemind/init.lua:147 | eklenti | entities/npc_vj_flood_hivemind/init.lua:147 |
| `self.Next` | npc | entities/npc_vj_flood_combat_elite/init.lua:195 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:195 |
| `self.NextAttemptToSpawnT` | npc | entities/npc_vj_flood_hivemind/init.lua:126 | eklenti | entities/npc_vj_flood_hivemind/init.lua:126 |
| `self.NextCamoT` | npc | entities/npc_vj_flood_combat_elite/init.lua:144 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:144 |
| `self.NextCanWalkT` | npc | entities/npc_vj_flood_combat/init.lua:139 | eklenti | entities/npc_vj_flood_combat/init.lua:139 |
| `self.NextEnhanceCheckT` | npc | entities/npc_vj_flood_hivemind/init.lua:125 | eklenti | entities/npc_vj_flood_hivemind/init.lua:125 |
| `self.NextInfectionThinkT` | npc | entities/npc_vj_flood_infection/init.lua:104 | eklenti | entities/npc_vj_flood_infection/init.lua:104 |
| `self.NextLMB` | npc | entities/npc_vj_flood_carrier/init.lua:221 | eklenti | entities/npc_vj_flood_carrier/init.lua:221 |
| `self.NextNeedleAttackT` | npc | entities/npc_vj_flood_ranged/init.lua:116 | eklenti | entities/npc_vj_flood_ranged/init.lua:116 |
| `self.NextRegen` | npc | entities/npc_vj_flood_carrier/init.lua:152 | eklenti | entities/npc_vj_flood_carrier/init.lua:150 |
| `self.NextRMB` | npc | entities/npc_vj_flood_stalker/init.lua:248 | eklenti | entities/npc_vj_flood_stalker/init.lua:248 |
| `self.NextSlitherT` | npc | entities/npc_vj_flood_mortar/init.lua:80 | eklenti | entities/npc_vj_flood_mortar/init.lua:80 |
| `self.NextSpitT` | npc | entities/npc_vj_flood_tank/init.lua:231 | eklenti | entities/npc_vj_flood_tank/init.lua:231 |
| `self.NextTransformT` | npc | entities/npc_vj_flood_stalker/init.lua:159 | eklenti | entities/npc_vj_flood_stalker/init.lua:159 |
| `self.NextWepCheckT` | npc | entities/npc_vj_flood_combat/init.lua:715 | eklenti | entities/npc_vj_flood_combat/init.lua:573 |
| `self.Not_Finished` | npc | entities/npc_vj_flood_combat/init.lua:765 | eklenti | entities/npc_vj_flood_combat/init.lua:84 |
| `self.ParentsEnemy` | proj | entities/obj_vj_halo_needle/init.lua:61 | eklenti | entities/obj_vj_halo_needle/init.lua:61 |
| `self.PureType` | npc | entities/npc_vj_flood_stalker/init.lua:215 | eklenti | entities/npc_vj_flood_stalker/init.lua:118 |
| `self.RandomSpitChance` | npc | entities/npc_vj_flood_tank/init.lua:486 | eklenti | entities/npc_vj_flood_tank/init.lua:12 |
| `self.ResetWalkT` | npc | entities/npc_vj_flood_combat/init.lua:140 | eklenti | entities/npc_vj_flood_combat/init.lua:140 |
| `self.ShieldHealth` | npc | entities/npc_vj_flood_combat_elite/init.lua:139 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:139 |
| `self.SoundTbl_SackIdle` | npc | entities/npc_vj_flood_egg/init.lua:89 | eklenti | entities/npc_vj_flood_egg/init.lua:24 |
| `self.SoundTbl_Thud` | npc | entities/npc_vj_flood_stalker/init.lua:185 | eklenti | entities/npc_vj_flood_tank/init.lua:128 |
| `self.SpawnableFlood` | npc | entities/npc_vj_flood_hivemind/init.lua:137 | eklenti | entities/npc_vj_flood_hivemind/init.lua:137 |
| `self.SpawnableWeapons` | npc | entities/npc_vj_flood_combat/init.lua:167 | eklenti | entities/npc_vj_flood_combat/init.lua:179 |
| `self.SpawnedFlood` | npc | entities/npc_vj_flood_hivemind/init.lua:136 | eklenti | entities/npc_vj_flood_hivemind/init.lua:136 |
| `self.SpawnPosition` | npc | entities/npc_vj_flood_hivemind/init.lua:146 | eklenti | entities/npc_vj_flood_hivemind/init.lua:146 |
| `self.Speed` | proj | entities/obj_vj_halo_needle/init.lua:64 | eklenti | effects/vj_haloce_plasma/init.lua:10 |
| `self.StartLight1` | proj | entities/obj_vj_halo_needle/init.lua:46 | eklenti | entities/obj_vj_halo_needle_dead/init.lua:27 |
| `self.tbl_Muffins` | npc | autorun/vj_halo3flood_spawn.lua:492 | eklenti | entities/npc_vj_flood_combat/init.lua:141 |
| `self.Transforming` | npc | entities/npc_vj_flood_tank/init.lua:230 | eklenti | entities/npc_vj_flood_tank/init.lua:230 |
| `self.VJ_EnhancedFlood` | npc | entities/npc_vj_flood_carrier/init.lua:137 | eklenti | entities/npc_vj_flood_hivemind/init.lua:288 |
| `self.VJ_FLOOD_BIOCOST` | npc | entities/npc_vj_flood_hivemind/init.lua:114 | eklenti | entities/npc_vj_flood_hivemind/init.lua:114 |
| `self.VJ_Flood_DamageResistance` | npc | entities/npc_vj_flood_carrier/init.lua:171 | eklenti | entities/npc_vj_flood_hivemind/init.lua:264 |
| `self.VJ_Flood_SpeedBoost` | npc | entities/npc_vj_flood_carrier/init.lua:181 | eklenti | entities/npc_vj_flood_hivemind/init.lua:265 |
| `self.VJ_Halo_Gravemind` | npc | autorun/vj_halo3flood_spawn.lua:562 | eklenti | autorun/vj_halo3flood_spawn.lua:563 |
| `self.VJ_Owner` | npc | autorun/vj_halo3flood_spawn.lua:468 | eklenti | autorun/vj_halo3flood_spawn.lua:464 |
| `self:AmountCheck` | npc | entities/npc_vj_flood_hivemind/init.lua:208 | eklenti | entities/npc_vj_flood_hivemind/init.lua:192 |
| `self:AttemptSpawn` | npc | entities/npc_vj_flood_hivemind/init.lua:281 | eklenti | entities/npc_vj_flood_hivemind/init.lua:169 |
| `self:BonemergeEditor` | npc | entities/npc_vj_flood_combat/init.lua:579 | eklenti | entities/npc_vj_flood_combat/init.lua:336 |
| `self:Camo` | npc | entities/npc_vj_flood_combat_elite/init.lua:200 | eklenti | entities/npc_vj_flood_combat/init.lua:810 |
| `self:CanDoInfection` | npc | entities/npc_vj_flood_infection/init.lua:232 | eklenti | entities/npc_vj_flood_infection/init.lua:124 |
| `self:CanShootEnemy` | npc | entities/npc_vj_flood_ranged/init.lua:289 | eklenti | entities/npc_vj_flood_ranged/init.lua:204 |
| `self:CarrierExplode` | npc | entities/npc_vj_flood_carrier/init.lua:235 | eklenti | entities/npc_vj_flood_carrier/init.lua:161 |
| `self:CarrierGibs` | npc | entities/npc_vj_flood_carrier/init.lua:81 | eklenti | entities/npc_vj_flood_carrier/init.lua:100 |
| `self:CreateCombatForm` | npc | entities/npc_vj_flood_infection/init.lua:265 | eklenti | entities/npc_vj_flood_infection/init.lua:318 |
| `self:EnhanceFlood` | npc | entities/npc_vj_flood_hivemind/init.lua:290 | eklenti | entities/npc_vj_flood_hivemind/init.lua:247 |
| `self:FindMortarSpot` | npc | entities/npc_vj_flood_hivemind/init.lua:175 | eklenti | entities/npc_vj_flood_hivemind/init.lua:159 |
| `self:FireNeedle` | npc | entities/npc_vj_flood_ranged/init.lua:235 | eklenti | entities/npc_vj_flood_ranged/init.lua:333 |
| `self:Flood_DeathAnimation` | npc | entities/npc_vj_flood_mortar/init.lua:110 | eklenti | entities/npc_vj_flood_mortar/init.lua:66 |
| `self:Flood_Init` | npc | entities/npc_vj_flood_combat/init.lua:143 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:134 |
| `self:Flood_LeapHit` | npc | entities/npc_vj_flood_infection/init.lua:335 | eklenti | entities/npc_vj_flood_infection/init.lua:338 |
| `self:Flood_OnThink` | npc | entities/npc_vj_flood_combat/init.lua:636 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:256 |
| `self:Flood_ThinkMuffins` | npc | entities/npc_vj_flood_combat/init.lua:578 | eklenti | entities/npc_vj_flood_combat/init.lua:450 |
| `self:FloodControl` | npc | entities/npc_vj_flood_carrier/init.lua:198 | eklenti | entities/npc_vj_flood_carrier/init.lua:213 |
| `self:FloodFollowBone` | npc | entities/npc_vj_flood_infection/init.lua:151 | eklenti | autorun/vj_halo3flood_spawn.lua:517 |
| `self:ForceMeleeAttack` | npc | entities/npc_vj_flood_tank/init.lua:470 | eklenti | entities/npc_vj_flood_tank/init.lua:384 |
| `self:GravemindSpeak` | npc | entities/npc_vj_flood_carrier/init.lua:176 | eklenti | autorun/vj_halo3flood_spawn.lua:560 |
| `self:HumanSounds` | npc | entities/npc_vj_flood_combat/init.lua:132 | eklenti | entities/npc_vj_flood_combat/init.lua:178 |
| `self:InfectionAI` | npc | entities/npc_vj_flood_infection/init.lua:313 | eklenti | entities/npc_vj_flood_infection/init.lua:215 |
| `self:IsBehindMe` | npc | entities/npc_vj_flood_tank/init.lua:465 | eklenti | entities/npc_vj_flood_tank/init.lua:430 |
| `self:Latch` | npc | entities/npc_vj_flood_infection/init.lua:223 | eklenti | entities/npc_vj_flood_infection/init.lua:133 |
| `self:LatchAI` | npc | entities/npc_vj_flood_infection/init.lua:225 | eklenti | entities/npc_vj_flood_infection/init.lua:155 |
| `self:MuffinFollowCode` | npc | entities/npc_vj_flood_combat/init.lua:453 | eklenti | autorun/vj_halo3flood_spawn.lua:481 |
| `self:MuffinInfection` | npc | entities/npc_vj_flood_combat/init.lua:458 | eklenti | entities/npc_vj_flood_combat/init.lua:467 |
| `self:NoFloodDetected` | npc | entities/npc_vj_flood_hivemind/init.lua:200 | eklenti | entities/npc_vj_flood_hivemind/init.lua:188 |
| `self:RegenerateHealth` | npc | entities/npc_vj_flood_infection/init.lua:310 | eklenti | entities/npc_vj_flood_carrier/init.lua:151 |
| `self:ShootPosFlood` | npc | entities/npc_vj_flood_ranged/init.lua:343 | eklenti | entities/npc_vj_flood_ranged/init.lua:351 |
| `self:SpawnFlood` | npc | entities/npc_vj_flood_carrier/init.lua:83 | eklenti | entities/npc_vj_flood_carrier/init.lua:136 |
| `self:SpawnWithWeapons` | npc | entities/npc_vj_flood_combat/init.lua:135 | eklenti | entities/npc_vj_flood_combat/init.lua:162 |
| `self:Transform` | npc | entities/npc_vj_flood_stalker/init.lua:250 | eklenti | entities/npc_vj_flood_stalker/init.lua:214 |
| `self:Unlatch` | npc | entities/npc_vj_flood_infection/init.lua:160 | eklenti | entities/npc_vj_flood_infection/init.lua:191 |
| `self:VJ_SwitchController` | npc | entities/npc_vj_flood_stalker/init.lua:233 | eklenti | autorun/vj_halo3flood_spawn.lua:687 |
| `targEnt.Bonemerge` | npc | autorun/vj_halo3flood_spawn.lua:478 | eklenti | autorun/vj_halo3flood_spawn.lua:478 |
| `TheHitEntity.HasShield` | npc | entities/npc_vj_flood_infection/init.lua:339 | eklenti | entities/npc_vj_flood_combat_elite/init.lua:138 |
| `TheProjectile.ParentsEnemy` | proj | entities/npc_vj_flood_mortar/init.lua:62 | eklenti | entities/obj_vj_halo_needle/init.lua:61 |
| `v.BioMass` | npc | autorun/vj_halo3flood_spawn.lua:118 | eklenti | entities/npc_vj_flood_hivemind/init.lua:113 |
| `v.IsSetToBeInfected` | npc | entities/npc_vj_flood_infection/init.lua:243 | eklenti | entities/npc_vj_flood_infection/init.lua:263 |
| `v.VJ_EnhancedFlood` | npc | entities/npc_vj_flood_hivemind/init.lua:287 | eklenti | entities/npc_vj_flood_hivemind/init.lua:288 |
| `v.VJ_Flood_DamageResistance` | npc | entities/npc_vj_flood_hivemind/init.lua:264 | eklenti | entities/npc_vj_flood_hivemind/init.lua:264 |
| `v.VJ_Flood_SpeedBoost` | npc | entities/npc_vj_flood_hivemind/init.lua:265 | eklenti | entities/npc_vj_flood_hivemind/init.lua:265 |
| `v.VJ_IgnoreFloodInfection` | npc | entities/npc_vj_flood_infection/init.lua:244 | eklenti | autorun/vj_halo3flood_spawn.lua:250 |
| `v.VJ_IsMuffinInfected` | npc | entities/npc_vj_flood_combat/init.lua:471 | eklenti | autorun/vj_halo3flood_spawn.lua:75 |
| `v.VJ_Old_CallForHelpDistance` | npc | entities/npc_vj_flood_hivemind/init.lua:252 | eklenti | entities/npc_vj_flood_hivemind/init.lua:252 |
| `v.VJ_Old_LeapAttackDamage` | npc | entities/npc_vj_flood_hivemind/init.lua:258 | eklenti | entities/npc_vj_flood_hivemind/init.lua:258 |
| `v.VJ_Old_MeleeAttackDamage` | npc | entities/npc_vj_flood_hivemind/init.lua:256 | eklenti | entities/npc_vj_flood_hivemind/init.lua:256 |
| `victim.InfectionClass` | npc | autorun/vj_halo3flood_spawn.lua:270 | eklenti | başka eklentilerin NPC'lerinde aranan alan (VJ Base adı değil) |
| `victim.MorphAnimation` | npc | autorun/vj_halo3flood_spawn.lua:305 | eklenti | başka eklentilerin NPC'lerinde aranan alan (VJ Base adı değil) |
| `victim.VJ_Halo3_IsAlreadyInfected` | npc | autorun/vj_halo3flood_spawn.lua:249 | eklenti | autorun/vj_halo3flood_spawn.lua:249 |
| `victim.VJ_IgnoreFloodInfection` | npc | autorun/vj_halo3flood_spawn.lua:250 | eklenti | autorun/vj_halo3flood_spawn.lua:250 |
| `VJ_ADDTOMENU_HALOFLOOD` | global | autorun/vj_halo3flood_spawn.lua:856 | eklenti | autorun/vj_halo3flood_spawn.lua:856 |
| `VJ_FLOOD_BIOCOST` | global | entities/npc_vj_flood_hivemind/init.lua:114 | eklenti | entities/npc_vj_flood_hivemind/init.lua:114 |
| `VJ_FLOOD_MAXPROTOFLOOD` | global | entities/npc_vj_flood_hivemind/init.lua:23 | eklenti | entities/npc_vj_flood_hivemind/init.lua:23 |
| `VJ_FLOOD_NODEPOS` | global | autorun/vj_halo3flood_spawn.lua:20 | eklenti | autorun/vj_halo3flood_spawn.lua:20 |

### 2.3 Garry's Mod adları

| Ad | Kapsam | İlk kullanım (çıktı, dosya:satır) | Durum | VJ Base 3.2.0 / eklenti tanımı |
|---|---|---|---|---|
| `ENT.AdminSpawnable` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:11 | GMod | - |
| `ENT.AdminSpawnable` | proj | entities/obj_vj_flood_thorn/shared.lua:10 | GMod | - |
| `ENT.Information` | proj | entities/obj_vj_flood_thorn/shared.lua:6 | GMod | - |
| `ENT.Instructions` | npc | entities/npc_vj_flood_carrier/shared.lua:7 | GMod | - |
| `ENT.Instructions` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:7 | GMod | - |
| `ENT.Purpose` | npc | entities/npc_vj_flood_carrier/shared.lua:6 | GMod | - |
| `ENT.Purpose` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:6 | GMod | - |
| `ENT.Spawnable` | spawner | entities/sent_vj_flood_randpureflood/shared.lua:10 | GMod | - |
| `ENT.Spawnable` | proj | entities/obj_vj_flood_thorn/shared.lua:9 | GMod | - |
| `ent:Deaths` | npc | entities/npc_vj_flood_combat/init.lua:420 | GMod | - |
| `ent:DeleteOnRemove` | npc | autorun/vj_halo3flood_spawn.lua:143 | GMod | - |
| `ent:DrawModel` | npc | entities/npc_vj_flood_combat_elite_invis/shared.lua:37 | GMod | - |
| `ent:GetActiveWeapon` | npc | entities/npc_vj_flood_combat_elite_invis/shared.lua:46 | GMod | - |
| `ent:GetBoneCount` | npc | entities/npc_vj_flood_infection/init.lua:135 | GMod | - |
| `ent:GetBonePosition` | npc | entities/npc_vj_flood_infection/init.lua:141 | GMod | - |
| `ent:GetClass` | npc | autorun/vj_halo3flood_spawn.lua:61 | GMod | - |
| `ent:GetMaxHealth` | npc | entities/npc_vj_flood_infection/init.lua:361 | GMod | - |
| `ent:GetModel` | npc | entities/npc_vj_flood_combat_elite_invis/shared.lua:34 | GMod | - |
| `ent:GetNWBool` | npc | entities/npc_vj_flood_combat_elite_invis/shared.lua:31 | GMod | - |
| `ent:GetNWFloat` | npc | entities/npc_vj_flood_combat_elite_invis/shared.lua:30 | GMod | - |
| `ent:GetPos` | npc | autorun/vj_halo3flood_spawn.lua:62 | GMod | - |
| `ent:GetSolid` | npc | autorun/vj_halo3flood_spawn.lua:591 | GMod | - |
| `ent:Health` | npc | entities/npc_vj_flood_infection/init.lua:184 | GMod | - |
| `ent:IsNPC` | npc | entities/npc_vj_flood_infection/init.lua:360 | GMod | - |
| `ent:IsPlayer` | npc | entities/npc_vj_flood_infection/init.lua:147 | GMod | - |
| `ent:KeyReleased` | npc | entities/npc_vj_flood_infection/init.lua:298 | GMod | - |
| `ent:Kill` | npc | entities/npc_vj_flood_combat/init.lua:440 | GMod | - |
| `ent:OBBCenter` | npc | entities/npc_vj_flood_infection/init.lua:159 | GMod | - |
| `ent:OBBMaxs` | npc | autorun/vj_halo3flood_spawn.lua:592 | GMod | - |
| `ent:SetHealth` | npc | entities/npc_vj_flood_combat/init.lua:442 | GMod | - |
| `ent:TakeDamage` | npc | entities/npc_vj_flood_infection/init.lua:167 | GMod | - |
| `f:SetAngles` | npc | entities/npc_vj_flood_stalker/init.lua:228 | GMod | - |
| `f:SetNoDraw` | npc | entities/npc_vj_flood_stalker/init.lua:230 | GMod | - |
| `f:SetPos` | npc | entities/npc_vj_flood_stalker/init.lua:227 | GMod | - |
| `f:Spawn` | npc | entities/npc_vj_flood_stalker/init.lua:229 | GMod | - |
| `flood:Activate` | npc | entities/npc_vj_flood_tank/init.lua:278 | GMod | - |
| `flood:GetBoneCount` | npc | autorun/vj_halo3flood_spawn.lua:201 | GMod | - |
| `flood:GetBonePosition` | npc | autorun/vj_halo3flood_spawn.lua:202 | GMod | - |
| `flood:GetPos` | npc | autorun/vj_halo3flood_spawn.lua:197 | GMod | - |
| `flood:Give` | npc | autorun/vj_halo3flood_spawn.lua:323 | GMod | - |
| `flood:Ignite` | npc | entities/npc_vj_flood_combat/init.lua:777 | GMod | - |
| `flood:SelectWeightedSequence` | npc | autorun/vj_halo3flood_spawn.lua:223 | GMod | - |
| `flood:SequenceDuration` | npc | autorun/vj_halo3flood_spawn.lua:223 | GMod | - |
| `flood:SetAngles` | npc | autorun/vj_halo3flood_spawn.lua:181 | GMod | - |
| `flood:SetGroundEntity` | npc | entities/npc_vj_flood_carrier/init.lua:144 | GMod | - |
| `flood:SetHealth` | npc | entities/npc_vj_flood_combat/init.lua:776 | GMod | - |
| `flood:SetNoDraw` | npc | autorun/vj_halo3flood_spawn.lua:322 | GMod | - |
| `flood:SetPos` | npc | autorun/vj_halo3flood_spawn.lua:319 | GMod | - |
| `flood:SetSkin` | npc | autorun/vj_halo3flood_spawn.lua:206 | GMod | - |
| `flood:SetVelocity` | npc | entities/npc_vj_flood_carrier/init.lua:146 | GMod | - |
| `flood:Spawn` | npc | autorun/vj_halo3flood_spawn.lua:183 | GMod | - |
| `self.Entity` | proj | entities/obj_vj_flood_thorn/cl_init.lua:10 | GMod | - |
| `self:AddEffects` | npc | autorun/vj_halo3flood_spawn.lua:466 | GMod | - |
| `self:AddFlags` | npc | entities/npc_vj_flood_combat/init.lua:813 | GMod | - |
| `self:AddGestureSequence` | npc | entities/npc_vj_flood_ranged/init.lua:345 | GMod | - |
| `self:CapabilitiesAdd` | npc | entities/npc_vj_flood_carrier/init.lua:67 | GMod | - |
| `self:DeleteOnRemove` | npc | entities/npc_vj_flood_combat/init.lua:377 | GMod | - |
| `self:DeleteOnRemove` | proj | entities/obj_vj_halo_needle/init.lua:44 | GMod | - |
| `self:Disposition` | npc | entities/npc_vj_flood_combat/init.lua:471 | GMod | - |
| `self:DrawShadow` | npc | entities/npc_vj_flood_infection/init.lua:110 | GMod | - |
| `self:DrawShadow` | proj | entities/obj_vj_halo_needle/init.lua:29 | GMod | - |
| `self:DropToFloor` | npc | autorun/vj_halo3flood_spawn.lua:684 | GMod | - |
| `self:EntIndex` | npc | autorun/vj_halo3flood_spawn.lua:482 | GMod | - |
| `self:GetActiveWeapon` | npc | entities/npc_vj_flood_combat/init.lua:166 | GMod | - |
| `self:GetActivity` | npc | entities/npc_vj_flood_carrier/init.lua:193 | GMod | - |
| `self:GetAngles` | npc | autorun/vj_halo3flood_spawn.lua:529 | GMod | - |
| `self:GetAngles` | proj | entities/obj_vj_halo_needle/init.lua:50 | GMod | - |
| `self:GetAttachment` | swep | weapons/weapon_vj_halo_needler/shared.lua:63 | GMod | - |
| `self:GetAttachment` | npc | entities/npc_vj_flood_tank/init.lua:275 | GMod | - |
| `self:GetBoneCount` | npc | entities/npc_vj_flood_stalker/init.lua:180 | GMod | - |
| `self:GetBonePosition` | npc | entities/npc_vj_flood_stalker/init.lua:181 | GMod | - |
| `self:GetClass` | npc | entities/npc_vj_flood_combat/init.lua:767 | GMod | - |
| `self:GetCreator` | npc | entities/npc_vj_flood_hivemind/init.lua:129 | GMod | - |
| `self:GetEnemy` | npc | entities/npc_vj_flood_carrier/init.lua:199 | GMod | - |
| `self:GetForward` | npc | entities/npc_vj_flood_carrier/init.lua:76 | GMod | - |
| `self:GetForward` | spawner | entities/sent_vj_flood_randpureflood/init.lua:37 | GMod | - |
| `self:GetForward` | proj | entities/obj_vj_halo_needle/init.lua:64 | GMod | - |
| `self:GetManipulateBoneScale` | npc | entities/npc_vj_flood_carrier/init.lua:191 | GMod | - |
| `self:GetMaxHealth` | npc | entities/npc_vj_flood_carrier/init.lua:153 | GMod | - |
| `self:GetOwner` | swep | weapons/weapon_vj_halo_needler/shared.lua:65 | GMod | - |
| `self:GetOwner` | proj | entities/obj_vj_halo_needle/init.lua:61 | GMod | - |
| `self:GetPhysicsObject` | proj | entities/obj_vj_flood_thorn/init.lua:33 | GMod | - |
| `self:GetPos` | npc | autorun/vj_halo3flood_spawn.lua:528 | GMod | - |
| `self:GetPos` | proj | entities/obj_vj_flood_thorn/init.lua:45 | GMod | - |
| `self:GetRight` | npc | entities/npc_vj_flood_carrier/init.lua:141 | GMod | - |
| `self:GetRight` | spawner | entities/sent_vj_flood_randpureflood/init.lua:37 | GMod | - |
| `self:GetUp` | npc | entities/npc_vj_flood_carrier/init.lua:76 | GMod | - |
| `self:GetUp` | spawner | entities/sent_vj_flood_randpureflood/init.lua:37 | GMod | - |
| `self:Give` | npc | entities/npc_vj_flood_combat/init.lua:167 | GMod | - |
| `self:Health` | npc | entities/npc_vj_flood_carrier/init.lua:153 | GMod | - |
| `self:IsOnGround` | npc | entities/npc_vj_flood_carrier/init.lua:193 | GMod | - |
| `self:IsUnreachable` | npc | entities/npc_vj_flood_combat/init.lua:623 | GMod | - |
| `self:IsValid` | npc | autorun/vj_halo3flood_spawn.lua:531 | GMod | - |
| `self:LocalToWorld` | npc | entities/npc_vj_flood_ranged/init.lua:335 | GMod | - |
| `self:LookupAttachment` | swep | weapons/weapon_vj_halo_needler/shared.lua:63 | GMod | - |
| `self:LookupAttachment` | npc | entities/npc_vj_flood_mortar/init.lua:57 | GMod | - |
| `self:LookupSequence` | npc | entities/npc_vj_flood_stalker/init.lua:195 | GMod | - |
| `self:MaintainActivity` | npc | entities/npc_vj_flood_carrier/init.lua:96 | GMod | - |
| `self:ManipulateBoneAngles` | npc | entities/npc_vj_flood_combat/init.lua:341 | GMod | - |
| `self:ManipulateBoneJiggle` | npc | entities/npc_vj_flood_infection/init.lua:103 | GMod | - |
| `self:ManipulateBonePosition` | npc | entities/npc_vj_flood_combat/init.lua:351 | GMod | - |
| `self:ManipulateBoneScale` | npc | entities/npc_vj_flood_carrier/init.lua:191 | GMod | - |
| `self:NextThink` | npc | entities/npc_vj_flood_infection/init.lua:188 | GMod | - |
| `self:OBBCenter` | npc | entities/npc_vj_flood_carrier/init.lua:76 | GMod | - |
| `self:OBBMaxs` | npc | autorun/vj_halo3flood_spawn.lua:582 | GMod | - |
| `self:OBBMins` | npc | autorun/vj_halo3flood_spawn.lua:581 | GMod | - |
| `self:Remove` | npc | entities/npc_vj_flood_carrier/init.lua:165 | GMod | - |
| `self:Remove` | proj | entities/obj_vj_flood_thorn/init.lua:50 | GMod | - |
| `self:RemoveFlags` | npc | entities/npc_vj_flood_combat/init.lua:832 | GMod | - |
| `self:SetAngles` | npc | autorun/vj_halo3flood_spawn.lua:540 | GMod | - |
| `self:SetAngles` | proj | entities/obj_vj_halo_needle/init.lua:71 | GMod | - |
| `self:SetBodygroup` | npc | entities/npc_vj_flood_egg/init.lua:119 | GMod | - |
| `self:SetCollisionBounds` | npc | entities/npc_vj_flood_stalker/init.lua:156 | GMod | - |
| `self:SetCollisionGroup` | npc | autorun/vj_halo3flood_spawn.lua:467 | GMod | - |
| `self:SetColor` | proj | entities/obj_vj_halo_needle/init.lua:30 | GMod | - |
| `self:SetGroundEntity` | npc | entities/npc_vj_flood_carrier/init.lua:89 | GMod | - |
| `self:SetHealth` | npc | entities/npc_vj_flood_carrier/init.lua:155 | GMod | - |
| `self:SetLastPosition` | npc | entities/npc_vj_flood_infection/init.lua:255 | GMod | - |
| `self:SetLayerPlaybackRate` | npc | entities/npc_vj_flood_ranged/init.lua:347 | GMod | - |
| `self:SetLayerPriority` | npc | entities/npc_vj_flood_ranged/init.lua:346 | GMod | - |
| `self:SetMaterial` | npc | entities/npc_vj_flood_combat/init.lua:812 | GMod | - |
| `self:SetMaterial` | proj | entities/obj_vj_halo_needle/init.lua:28 | GMod | - |
| `self:SetModelScale` | npc | entities/npc_vj_flood_mortar/init.lua:69 | GMod | - |
| `self:SetMoveType` | npc | entities/npc_vj_flood_infection/init.lua:156 | GMod | - |
| `self:SetNoDraw` | npc | entities/npc_vj_flood_stalker/init.lua:204 | GMod | - |
| `self:SetNoDraw` | proj | entities/obj_vj_flood_thorn/init.lua:40 | GMod | - |
| `self:SetNotSolid` | npc | entities/npc_vj_flood_infection/init.lua:157 | GMod | - |
| `self:SetNWBool` | npc | entities/npc_vj_flood_combat_elite/init.lua:258 | GMod | - |
| `self:SetNWFloat` | npc | entities/npc_vj_flood_combat_elite/init.lua:137 | GMod | - |
| `self:SetOwner` | npc | autorun/vj_halo3flood_spawn.lua:468 | GMod | - |
| `self:SetPos` | npc | autorun/vj_halo3flood_spawn.lua:539 | GMod | - |
| `self:SetPoseParameter` | npc | entities/npc_vj_flood_combat/init.lua:590 | GMod | - |
| `self:SetSkin` | npc | entities/npc_vj_flood_carrier/init.lua:179 | GMod | - |
| `self:SetVelocity` | npc | entities/npc_vj_flood_carrier/init.lua:94 | GMod | - |
| `self:TakeDamage` | npc | entities/npc_vj_flood_infection/init.lua:345 | GMod | - |
| `SpawnControllerObject:Spawn` | controller | autorun/vj_halo3flood_spawn.lua:694 | GMod | - |
| `SWEP.AdminSpawnable` | swep | weapons/weapon_vj_halo_needler/shared.lua:29 | GMod | - |
| `SWEP.Base` | swep | weapons/weapon_vj_halo_spiker/shared.lua:3 | GMod | - |
| `SWEP.Spawnable` | swep | weapons/weapon_vj_halo_needler/shared.lua:28 | GMod | - |
| `targEnt:GetAngles` | npc | autorun/vj_halo3flood_spawn.lua:463 | GMod | - |
| `targEnt:GetPos` | npc | autorun/vj_halo3flood_spawn.lua:462 | GMod | - |
| `targEnt:IsNPC` | npc | autorun/vj_halo3flood_spawn.lua:456 | GMod | - |
| `targEnt:SetCollisionBounds` | npc | autorun/vj_halo3flood_spawn.lua:458 | GMod | - |
| `targEnt:SetModel` | npc | autorun/vj_halo3flood_spawn.lua:457 | GMod | - |
| `TheHitEntity:Armor` | npc | entities/npc_vj_flood_infection/init.lua:349 | GMod | - |
| `TheHitEntity:Health` | npc | entities/npc_vj_flood_infection/init.lua:349 | GMod | - |
| `TheHitEntity:IsNPC` | npc | entities/npc_vj_flood_infection/init.lua:339 | GMod | - |
| `TheHitEntity:IsPlayer` | npc | entities/npc_vj_flood_infection/init.lua:349 | GMod | - |
| `v:Armor` | npc | entities/npc_vj_flood_combat/init.lua:477 | GMod | - |
| `v:GetClass` | npc | autorun/vj_halo3flood_spawn.lua:256 | GMod | - |
| `v:GetMaxHealth` | npc | entities/npc_vj_flood_hivemind/init.lua:262 | GMod | - |
| `v:GetModel` | npc | autorun/vj_halo3flood_spawn.lua:256 | GMod | - |
| `v:GetOwner` | npc | entities/npc_vj_flood_combat/init.lua:718 | GMod | - |
| `v:Health` | npc | entities/npc_vj_flood_hivemind/init.lua:261 | GMod | - |
| `v:IsFlagSet` | npc | entities/npc_vj_flood_combat/init.lua:478 | GMod | - |
| `v:IsNPC` | npc | entities/npc_vj_flood_combat/init.lua:471 | GMod | - |
| `v:IsPlayer` | npc | entities/npc_vj_flood_combat/init.lua:477 | GMod | - |
| `v:Kill` | npc | entities/obj_vj_flood_mortar/init.lua:80 | GMod | - |
| `v:LookupAttachment` | npc | entities/npc_vj_flood_hivemind/init.lua:248 | GMod | - |
| `v:Remove` | npc | autorun/vj_halo3flood_spawn.lua:71 | GMod | - |
| `v:SetHealth` | npc | entities/npc_vj_flood_hivemind/init.lua:261 | GMod | - |
| `v:SetMaxHealth` | npc | entities/npc_vj_flood_hivemind/init.lua:262 | GMod | - |
| `v:TakeDamage` | npc | entities/obj_vj_flood_mortar/init.lua:82 | GMod | - |
| `victim.GetRagdollEntity` | npc | autorun/vj_halo3flood_spawn.lua:246 | GMod | - |
| `victim:GetActiveWeapon` | npc | autorun/vj_halo3flood_spawn.lua:263 | GMod | - |
| `victim:GetAngles` | npc | autorun/vj_halo3flood_spawn.lua:290 | GMod | - |
| `victim:GetBodygroup` | npc | autorun/vj_halo3flood_spawn.lua:284 | GMod | - |
| `victim:GetModel` | npc | autorun/vj_halo3flood_spawn.lua:253 | GMod | - |
| `victim:GetPos` | npc | autorun/vj_halo3flood_spawn.lua:252 | GMod | - |
| `victim:GetRagdollEntity` | npc | autorun/vj_halo3flood_spawn.lua:246 | GMod | - |
| `victim:GetSkin` | npc | autorun/vj_halo3flood_spawn.lua:281 | GMod | - |
| `victim:IsNPC` | npc | autorun/vj_halo3flood_spawn.lua:245 | GMod | - |
| `victim:IsPlayer` | npc | autorun/vj_halo3flood_spawn.lua:365 | GMod | - |
| `victim:LookupBone` | npc | autorun/vj_halo3flood_spawn.lua:286 | GMod | - |
| `VJ_HALOFLOOD_ALL` | global | autorun/vj_halo3flood_spawn.lua:840 | GMod | - |
| `VJ_HALOFLOOD_MAIN` | global | autorun/vj_halo3flood_spawn.lua:788 | GMod | - |
| `wep:Clip1` | swep | entities/npc_vj_flood_combat/init.lua:676 | GMod | - |
| `wep:GetAngles` | swep | entities/npc_vj_flood_combat/init.lua:681 | GMod | - |
| `wep:GetMaxClip1` | swep | entities/npc_vj_flood_combat/init.lua:609 | GMod | - |
| `wep:GetModel` | swep | entities/npc_vj_flood_combat/init.lua:679 | GMod | - |
| `wep:GetPos` | swep | entities/npc_vj_flood_combat/init.lua:680 | GMod | - |
| `wep:Remove` | swep | entities/npc_vj_flood_combat/init.lua:688 | GMod | - |
| `wep:SetAngles` | swep | entities/npc_vj_flood_combat/init.lua:760 | GMod | - |
| `wep:SetClip1` | swep | entities/npc_vj_flood_combat/init.lua:609 | GMod | - |
| `wep:SetPos` | swep | entities/npc_vj_flood_combat/init.lua:759 | GMod | - |
| `wep:Spawn` | swep | entities/npc_vj_flood_combat/init.lua:761 | GMod | - |
| `x:AddEntityRelationship` | npc | entities/npc_vj_flood_combat/init.lua:821 | GMod | - |
| `x:ClearEnemyMemory` | npc | entities/npc_vj_flood_combat/init.lua:824 | GMod | - |
| `x:GetClass` | npc | entities/npc_vj_flood_combat/init.lua:820 | GMod | - |
| `x:IsNPC` | npc | entities/npc_vj_flood_combat/init.lua:820 | GMod | - |
| `x:SetEnemy` | npc | entities/npc_vj_flood_combat/init.lua:823 | GMod | - |

