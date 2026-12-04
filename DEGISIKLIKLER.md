# Halo 3 Flood SNPCs: VJ Base 3.2.0'a taşıma

## Hangi VJ Base sürümü?

- Kaynak: https://github.com/DrVrej/VJ-Base
- Kullanılan etiket (en son release): **v3.2.0**
- Commit: `9be023895c1a7e35f3e486cfb614b073a49e1adb` (11 Mayıs 2026)
- Dosyadaki sürüm yazısı: `VJBASE_VERSION = "3.2.0"` (`lua/autorun/vj_base_autorun.lua:20`)

Eski kod Aralık 2020'de yazılmış. O zamanki VJ Base sürümü 2.12.5 / 2.13.0 civarıydı. Karşılaştırma için v2.16.0 ve 2.12.5 etiketleri de açıldı.

## Kısaca ne yapıldı?

VJ Base 3.0 ile birçok fonksiyonun ve ayarın adı değişti. Eski eklenti eski adları çağırdığı için hata veriyordu. Bu çalışmada:

- Eski adların her biri, VJ Base 3.2.0 kaynağında aranıp yeni adıyla değiştirildi. Liste `MIGRATION.md` içinde.
- VJ Base'in "eski adlar hâlâ çalışsın" diye koyduğu geçici köprülere güvenilmedi. Kod doğrudan yeni adları kullanıyor.
- Can, hasar, hız, saldırı aralığı gibi sayılara dokunulmadı.
- NPC sınıf adları, spawn menüsü kategorisi ("Halo 3 Flood"), ayar menüleri ("Halo 3 Flood", "Global Flood Control", "Halo 3 Flood - Director") aynı.
- Model, ses ve doku yollarının hiçbiri değişmedi (723 yolun hepsi aynı, betikle karşılaştırıldı).
- Yeni NPC, yeni özellik veya yeni ayar eklenmedi.
- Dosya ve klasör yapısı orijinalle birebir aynı (73 dosya).

## Her yerde ortak olan değişiklikler

Bunlar neredeyse bütün NPC dosyalarında yapıldı:

- Doğduğunda çalışan kısım: `CustomOnInitialize` → `Init`
- Her an çalışan kısım: `CustomOnThink` → `OnThink`
- Animasyon olayları: `CustomOnAcceptInput` → `OnInput`
- Hasar almadan hemen önce: `CustomOnTakeDamage_BeforeDamage` → `OnDamaged(..., "PreDamage")`
- Kanama: `CustomOnTakeDamage_OnBleed` → `OnBleed`
- Parçalanarak ölme: `SetUpGibesOnDeath` → `HandleGibOnDeath`
- Ölüm: `CustomOnKilled` / `CustomOnPriorToKilled` / `CustomDeathAnimationCode` → tek bir `OnDeath` (içinde "Finish", "Init", "DeathAnim" ayrımı)
- Animasyon oynatma: `VJ_ACT_PLAYACTIVITY` → `PlayAnim` (parametreler aynı sırada)
- Yakın dövüş vuruşu: `MeleeAttackCode` → `ExecuteMeleeAttack`
- Ses: `VJ_EmitSound`, `VJ_CreateSound`, `VJ_STOPSOUND` → `VJ.EmitSound`, `VJ.CreateSound`, `VJ.STOPSOUND`
- Rastgele seçim: `VJ_PICKRANDOMTABLE` / `VJ_PICK` → `VJ.PICK`
- Mesafe: `VJ_GetNearestPointToEntityDistance` → `VJ.GetNearestDistance`
- Kan rengi: `"Yellow"` → `VJ.BLOOD_COLOR_YELLOW` (değer yine "Yellow")
- Kan efekti: `CustomBlood_Particle` → `BloodParticle`
- Kontrolcü kamerası: `VJC_Data` → `ControllerParams`
- "Saldırıyor mu?" bilgisi: `MeleeAttacking` / `LeapAttacking` → `AttackType`
- Yürüme/koşma/durma animasyonları: `AnimTbl_IdleStand` / `AnimTbl_Walk` / `AnimTbl_Run` → `AnimationTranslations[ACT_IDLE / ACT_WALK / ACT_RUN]`
- Gruplu Flood'un hızlandığında animasyonu: `SetPlaybackRate(x)` → `SetPlaybackRate(x, true)`. 3.x bu fonksiyonu kendi değiştiriyor; `true` ile eski gibi sadece animasyon hızı değişiyor, saldırı zamanlayıcıları değişmiyor.

## NPC NPC ne değişti?

### Flood Combat Form (insan)
- Silahla doğma (`vj_halo_useweps`), sınırsız mermi, yerden silah alma, silah atma aynen duruyor.
- Çok yüksek zıplama: eski `MaxJumpLegalDistance = (1200, 2000)` artık `JumpParams` içinde (yukarı 1200, aşağı 2000, mesafe 2000).
- Arkasındaki düşmana ani vuruş (`ForceMeleeAttack`): VJ Base 3.x'te dışarıdan saldırı başlatan hazır fonksiyon kalmadı. Bu yüzden VJ Base'in kendi saldırı başlatma kodunun aynısı yeni değişken adlarıyla yazıldı.
- Atılma saldırısı (leap): mesafeler yeni adlarla (`LeapAttackMaxDistance` 600, `LeapAttackMinDistance` 400). Atılma hızı eski formülle hesaplanıyor. 3.x'e yeni gelen "atılma açısı" sınırı 180 yapıldı, çünkü eskiden açı kontrolü yoktu.
- Geri itme (knockback): eski 6 ayrı sayı artık `MeleeAttackKnockbackVelocity` fonksiyonunda, aynı sayılarla.
- "Muffin" et parçaları, boyutları ve onların bulaştırması aynen duruyor.
- Ölünce cesede `IsFloodModel = true` konuyor. Cesede ateş edince kan çıkması aynen duruyor (artık `BloodParticle`'dan okuyor).
- Ölünce %25 ihtimalle yeniden kalkma aynen duruyor.
- Görünmezlik (camo): eski `VJ_NoTarget` değişkeni 3.x'te yok. Yerine 3.x'in de kullandığı `FL_NOTARGET` bayrağı kullanılıyor.

### Flood Combat Sangheili (Elite) ve Sangheili (Camo)
- Zırh renkleri: doğarken rastgele skin (0-6) seçimi aynı.
- Enerji kalkanı: kalkan canı 50, kalkan efekti (`effects/h3_shield`) aynı. İstemci tarafındaki efekt kodu `Initialize` yerine `Init` içine alındı. Böylece VJ Base'in kendi istemci kurulumunu ezmiyor.
- Camo versiyonu her zaman görünmezlikle doğuyor (`AlwaysHaveCamo`), değişmedi.

### Flood Combat Jiralhanae (Brute)
- Sadece ortak ad değişiklikleri. 0.75 hasar azaltması aynı.

### Flood Carrier Form
- Patlayınca 3-8 (intihar saldırısında 6-14) Infection Form çıkıyor, aynı.
- Patlama hasarı: `util.VJ_SphereDamage` → `VJ.ApplyRadiusDamage`, 150 birim, 45 hasar, zehir. Eski fonksiyondaki bir hata yüzünden "dost birimleri atla" seçeneği hep açıktı. Aynı sonuç için yeni çağrıda açıkça `true` yazıldı.
- Eski `AttackProps = false` → `PropInteraction = "OnlyPush"` (eşyalara vurmaz, itebilir).

### Flood Infection Form
- 50 can, aynı.
- Canı düşmüş NPC'ye/oyuncuya yapışıp enfekte etme: eski `CustomOnLeapAttack_AfterChecks` artık `OnLeapAttackExecute("PreDamage")` içinde.
- Ölü cesetleri (VJ Base cesetleri dahil) Combat Form'a çevirme aynen duruyor.
- Saldırınca vurma sesi (`SoundTbl_LeapAttackDamage`) aynı.
- Eski `LeapAttackAnimationFaceEnemy` varsayılanı `false` idi, 3.x'te `2` oldu. Eski davranış için `false` yazıldı.
- Kodda VJ Base'in hiç kullanmadığı birkaç satır vardı (`SoundTbl_LeapAttack`, `NextIdleSound1/2`, `LeapAttackSoundLevel`). 2020'de de hiçbir şey yapmıyorlardı, silindi.

### Flood Stalker, Tank, Ranged Form
- Birbirine dönüşme (transform) aynı.
- Tank: arka vuruş için yukarıdaki `ForceMeleeAttack` yeni kodla. Engelleme (blok) hâlinde animasyonlar `AnimationTranslations` ile.
- Ranged: iğne gibi diken atma (`obj_vj_flood_thorn`) aynı. Ses perdesi `VJ_DecideSoundPitch(100,110)` → `GetSoundPitch(VJ.SET(100,110))`.

### Flood Mortar
- Menzilli saldırı: `RangeAttackEntityToSpawn` → `RangeAttackProjectiles`, `RangeDistance` → `RangeAttackMaxDistance`.
- Merminin çıktığı nokta ("spores" eki) `RangeAttackProjPos`, merminin hızı `RangeAttackProjVel` içinde. Hesap, 3.x'teki "CurveOld" yöntemiyle eskiyle aynı.
- Fizik hasarına bağışıklık: `Immune_Physics` → `SetPhysicsDamageScale(0)`.

### Flood Hive Mind
- Biyokütle sistemi, maliyetler, "harita Flood'suz kalırsa ve biyokütle sıfırsa tek Infection Form üret" davranışı ve ayar menüsü aynı.
- `VJ_IsHugeMonster` → `VJ_ID_Boss`, `Immune_AcidPoisonRadiation` → `Immune_Toxic`, `Immune_Physics` → `SetPhysicsDamageScale(0)`.
- Görüş açısı: eski 180 (yarım açı, "her yeri görür") → yeni 360 (3.x tam açı kullanıyor). Davranış aynı.
- **Çıkarılan iki satır:** `CallForBackUpOnDamageDistance` ve `CallForBackUpOnDamageLimit`. VJ Base 3.x bunları tamamen kaldırdı, karşılığı **bulunamadı**. Hive Mind'ın Flood'ları güçlendirirken bu değeri 2,5 ile çarpması da kaldırıldı, yoksa olmayan bir değeri çarpmaya çalışıp Lua hatası verirdi. `CallForHelpDistance` güçlendirmesi duruyor.

### Flood Egg Sack
- `WaitBeforeDeathTime` → `DeathDelayTime` (30 saniye, aynı).
- Patlayınca 7-15 Infection Form, aynı.
- 3.x'te "darbe sesi" varsayılan olarak açık geldi. Eskiden bu NPC'de yoktu, `SoundTbl_Impact = false` ile kapatıldı.

### Random Flood Spawner'lar (Flood / Combat / Pure / Infection)
- Spawner base'in yazım şekli değişti. Eski `EntityName` artık kullanılmıyor. Konum eskiden spawner'ın baktığı yöne göre hesaplanıyordu, 3.x düz konum istiyor. Aynı yerleşim için konum, spawner doğarken onun yönüne göre hesaplanıyor.

### Flood AI Director ("Map Flood Spawner")
- Çete (mob) olarak doğanlara "her yeri gör" ve "duvardan gör" verilmesi: `FindEnemy_UseSphere` → `SightAngle = 360`, `FindEnemy_CanSeeThroughWalls` → `EnemyXRayDetection = true`.
- Müzik kodu hiç değişmedi.

### Diğer parçalar
- **Mermiler (mortar sporu, diken, Needler iğnesi):** `CustomPhysicsObjectOnInitialize` → `InitPhys`, `DeathEffects` → `OnDestroy`, `CustomOnDoDamage` → `OnDealDamage` (3.x hiçbir şey vurulmazsa tablo yerine `false` gönderiyor, buna karşı kontrol eklendi), `DecalTbl_DeathDecals` → `CollisionDecal`.
- **İğnelerin hedef takibi:** Eski mermi tabanı `ParentsEnemy` değerini kendisi dolduruyordu, 3.x doldurmuyor. Aynı satır mermilerin kendi koduna eklendi. Yoksa Needler iğneleri hedefi takip etmezdi.
- **Silahlar:** `CustomOnPrimaryAttack_BeforeShoot` → `OnPrimaryAttack("Init")`. RPG'nin kullandığı `obj_vj_tank_shell` mermisinin adı VJ Base'de `obj_vj_rocket` olarak değişti (commit `e0fb6956`). Pompalı tüfeğin kovan efekti `VJ_Weapon_ShotgunShell1` 3.0.0'da silindi, yerine `ShotgunShellEject` geldi. VJ Base'in hiç okumadığı satırlar silindi (`AnimationType`, `Secondary.PlayerDamage`) ve 3.x'te kaldırılan, sadece oyuncu animasyonunu ilgilendiren satırlar silindi (`Reload_TimeUntilFinished`, `NextIdle_Deploy`, `NextIdle_PrimaryAttack`). Bu silahlar zaten sadece NPC'ler için.
- **Kontrolcü:** `obj_vj_npccontroller` → `obj_vj_controller`.
- **Efekt yöneticisi:** Garry's Mod'un eskimiş `SetNetworkedInt` vb. fonksiyonları `SetNWInt` vb. ile değiştirildi (aynı iş).
- **Menü:** "Varsayılan" düğmesinin çeviri anahtarı `#vjbase.menugeneral.default` → `#vjbase.menu.general.default`. Eklenti kaydı: `VJ.AddAddonProperty` → `VJ.AddPlugin`.
- **Efektler (izler, plazma, diken izi):** VJ Base kullanmıyorlar, değişmedi.

## Kontroller

- **glualint 1.30.0** (https://github.com/FPtje/GLuaFixer, release dosyası): çıktıdaki 73 `.lua` dosyasında **0 sözdizimi hatası**. Kalan uyarılar sadece yazım stili (boşluk, tırnak türü, eskimiş GMod fonksiyonu uyarısı). Orijinal kodda da aynı türde uyarılar vardı. glualint'in sözdizimi hatasını yakaladığı, bilerek bozulmuş bir dosyayla ayrıca denendi.
- **VJ Base adları:** çıktıda kullanılan 705 ad toplandı. 314'ü VJ Base 3.2.0'da tanımlı bulundu, 200'ü eklentinin kendi adı, 191'i Garry's Mod'un kendi fonksiyonu. **"Yok" kalan VJ Base adı: 0.** Liste `MIGRATION.md` içinde.
- **Dosya yapısı:** orijinal ve çıktı 73 dosya, klasörler aynı.
- **Yollar:** model, ses, doku ve parçacık yolları (723 adet) orijinalle birebir aynı.
- **Sayılar:** can, hasar, hız, süre ve mesafe değerleri betikle karşılaştırıldı. Değişen sayı yok, sadece bazılarının değişken adı değişti.

## Oyunda denemeden emin olamadıklarım

Burada Garry's Mod çalıştıramadım. Aşağıdakiler kaynak koda bakarak doğru olmalı, ama oyunda görülmeden kesin değil:

1. **Hiçbir şey oyunda test edilmedi.** "Konsola tek Lua hatası düşmez" ancak kod okunarak ve lint ile kontrol edildi, gerçek oyunda değil. Özellikle GDroid (Android) portunda hiç denenmedi.
2. **VJ Base'in kendi dosyaları taşınmış.** Kod bazı VJ Base 2.x ses ve dokularını çağırıyor: `vj_base/sprites/vj_glow1.vmt`, `VJ_Base/sprites/vj_trial1.vmt`, `vj_gib/gibbing1-3.wav`, `vj_gib/default_gib_splat.wav`, `vj_gib/bones_snapping1-3.wav`, `vj_acid/acid_idle1.wav`, `vj_impact_metal/...`. Bunlar v3.2.0 GitHub deposunda yok (yeni adları ör. `vj_base/sprites/glow.vmt`, `trail.vmt`, `vj_base/ambience/acid_idle.wav`). Yolları değiştirmemem istendiği için olduğu gibi bıraktım. Sonuç: bazı parlamalar ve izler görünmeyebilir, bazı sesler çıkmayabilir. Bu bir Lua hatası değil, ama konsolda "eksik dosya" uyarısı görülebilir. Workshop'taki VJ Base içeriğinde bu dosyalar hâlâ varsa sorun olmaz.
3. **Arka vuruş (`ForceMeleeAttack`):** VJ Base'in iç saldırı kodunun kopyası. Elle yazıldığı için oyunda vuruş zamanlamasına bakılmalı.
4. **Dirilme/enfekte olma anı:** eski `DisableSelectSchedule` 3.x'te silinmiş, birebir karşılığı **bulunamadı**. Yerine en yakın durum olan `SetState(VJ_STATE_ONLY_ANIMATION_CONSTANT)` kullanıldı. Kalkma animasyonu sırasında NPC'nin başka bir şey yapıp yapmadığına bakılmalı.
5. **Görünmezlik (camo):** `FL_NOTARGET` bayrağını Half-Life 2'nin kendi NPC'leri de dikkate alıyor. 2020'de sadece VJ NPC'leri etkileniyordu. HL2 NPC'leri görünmez Elite'i artık daha az hedef alabilir.
6. **Hive Mind'ın yardım çağırması:** `CallForBackUpOnDamage...` karşılığı olmadığı için hasar alınca yardım çağırma mesafesi artık VJ Base'in otomatik değeri (en az 800 birim).
7. **Zıplama mesafesi:** 3.x'te yeni gelen "en uzak zıplama mesafesi" 2000 yapıldı. Eskiden yukarı zıplarken bu sınır 1200 idi. Yukarı uzun zıplamalarda küçük bir fark olabilir.
8. **Görüş açısı:** 2.x'te varsayılan görüş 160 derece, 3.x'te 156 derece. Değiştirmedim, fark çok küçük.
9. **Director müziği:** İstekte "müzik varsayılan kapalı" yazıyor, ama 2020 kodunda `vj_flood_director_music` ayarı **1** (açık) ve müzik kodu bu ayarı hiç okumuyor. Müziği ekrandaki Flood'ların düşmanı olup olmadığı açıp kapatıyor. "Davranışı değiştirme" kuralı yüzünden olduğu gibi bıraktım.
10. **Spawner yerleşimi:** NPC'lerin spawner etrafındaki yerleşimi eskisi gibi yöne göre hesaplanıyor, ama spawner'ın doğduğu anda baktığı yöne bağlı. Oyunda kontrol edilmeli.
11. **Mermi fiziği:** Needler iğnesi için 2.x'in fizik ayarları (kütleye dokunmadan) korundu. Mortar ve diken kendi ayarlarını zaten yapıyordu. Yine de 3.x mermi tabanı çarpışmayı farklı yakalıyor (tetik alanı ile), isabetler biraz farklı hissettirebilir.
12. **Elite kalkan efekti:** istemci kodu `Init` içine taşındı. Kalkanın vurulunca parlaması oyunda kontrol edilmeli.
13. **Başka eklentilerle uyum:** `victim.MorphAnimation` ve `victim.InfectionClass` başka eklentilerin NPC'lerinde aranan alanlar. Kendi NPC'lerinizde bunlar yoksa hiçbir şey değişmez.

## Kurulum (telefondan)

`cikti/halo_flood_vj3_lua.zip` dosyasını açın. İçinde doğrudan `lua/` klasörü var. Bu `lua` klasörünü, Halo Trilogy Flood eklentisinin model/ses/doku dosyalarını içeren addon klasörüne (eski `lua` klasörünün yerine) kopyalayın. VJ Base 3.2.0'ın kurulu olması gerekir.
