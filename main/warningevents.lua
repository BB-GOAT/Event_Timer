local RequireEvent = RequireEvent

-- 判断某个模组是否加载
local function Ismodloaded(name)
	return GLOBAL.KnownModIndex:IsModEnabledAny(name)
end

GLOBAL.setfenv(1, GLOBAL)

WarningEvents = rawget(_G, "WarningEvents") or {}
local GameEvents
GameEvents = {
    ---------------------------------------- Forest ---------------------------------------

    hounded = RequireEvent("DST/hounded"),
    deerclopsspawner = RequireEvent("DST/deerclopsspawner"),
    deerherdspawner = RequireEvent("DST/deerherdspawner"),
    klaussackspawner = RequireEvent("DST/klaussackspawner"),
    sinkholespawner = RequireEvent("DST/sinkholespawner"),
    beargerspawner = RequireEvent("DST/beargerspawner"),
    dragonfly_spawner = RequireEvent("DST/dragonfly_spawner"),
    beequeenhive = RequireEvent("DST/beequeenhive"),
    terrarium = RequireEvent("DST/terrarium"),
    malbatrossspawner = RequireEvent("DST/malbatrossspawner"),
    sharkboimanager = RequireEvent("DST/sharkboimanager"),
    crabking_spawner = RequireEvent("DST/crabking_spawner"),
    clock = RequireEvent("DST/clock"), -- moon 月相
    farming_manager = RequireEvent("DST/farming_manager"),
    piratespawner = RequireEvent("DST/piratespawner"),
    forestdaywalkerspawner = RequireEvent("DST/forestdaywalkerspawner"),
    messagebottlemanager = RequireEvent("DST/messagebottlemanager"),
    lunarthrall_plantspawner = RequireEvent("DST/lunarthrall_plantspawner"),
    riftspawner = RequireEvent("DST/riftspawner"),
    lunarrift_portal = RequireEvent("DST/lunarrift_portal"),
    walrus_camp = RequireEvent("DST/walrus_camp"),

    ---------------------------------------- Cave ----------------------------------------

    shadowrift_portal = RequireEvent("DST/shadowrift_portal"),
    daywalkerspawner = RequireEvent("DST/daywalkerspawner"),
    shadowthrallmanager = RequireEvent("DST/shadowthrallmanager"),
    toadstoolspawner = RequireEvent("DST/toadstoolspawner"),
    rockybossspawner = RequireEvent("DST/rockybossspawner"),
    batbosscave = RequireEvent("DST/batbosscave"),
    atrium_gate = RequireEvent("DST/atrium_gate"),
    nightmareclock = RequireEvent("DST/nightmareclock"),
    quaker = RequireEvent("DST/quaker"),

    ---------------------------------------- Player ----------------------------------------

    -- 针对单个玩家的事件，不支持gettimefn，gettextfn返回一个包含所有玩家信息的json字符串。不支持跨世界同步
    flotsamgenerator = RequireEvent("DST/flotsamgenerator"),
    yoth_knightmanager = RequireEvent("DST/yoth_knightmanager"),
    acidbatwavemanager = RequireEvent("DST/acidbatwavemanager"),
}
for k, v in pairs(GameEvents) do
    WarningEvents[k] = v
end

local ShipwreckedEvents = rawget(_G, "IA_SW_ENABLED") and {
    ---------------------------------------- IA-SW ---------------------------------------
    chessnavy = RequireEvent("IslandAdventures/chessnavy"),
    volcanoactivity = RequireEvent("IslandAdventures/volcanoactivity"),
    volcanomanager = RequireEvent("IslandAdventures/volcanomanager"),
    twisterspawner = RequireEvent("IslandAdventures/twisterspawner"),
    krakener = RequireEvent("IslandAdventures/krakener"),
    tigersharker = RequireEvent("IslandAdventures/tigersharker"),
    islandsklaussackspawner = RequireEvent("IslandAdventures/islandsklaussackspawner"),
    islandsdaywalkerspawner = RequireEvent("IslandAdventures/islandsdaywalkerspawner"),
    daywalkerspawner_tropical = RequireEvent("IslandAdventures/daywalkerspawner_tropical"),
} or {}

-- 将海难计时添加到WarningEvents
for k, v in pairs(ShipwreckedEvents) do
    WarningEvents[k] = v
end

local HamletEvents = rawget(_G, "IA_HAM_ENABLED") and
{   ---------------------------------------- IA-HAM ---------------------------------------
    -- TODO
}
or Ismodloaded("workshop-3322803908") and
{   ---------------------------------------- Above The Clouds ---------------------------------------
    pugalisk_fountain = RequireEvent("AboveTheClouds/pugalisk_fountain"),
    banditmanager = RequireEvent("AboveTheClouds/banditmanager"),
    aporkalypse = RequireEvent("AboveTheClouds/aporkalypse"),
    batted = select(2, RequireEvent("AboveTheClouds/aporkalypse")),
    rocmanager = RequireEvent("AboveTheClouds/rocmanager"),
} or {}

-- 将猪镇计时添加到WarningEvents
for k, v in pairs(HamletEvents) do
    WarningEvents[k] = v
end

local UncompromisingEvents = TUNING.DSTU ~= nil and
{
    gmoosespawner = RequireEvent("UncompromisingMode/gmoosespawner"),
    mock_dragonflyspawner = RequireEvent("UncompromisingMode/mock_dragonflyspawner"),
    -- 巨鹿和原版的一样，不需要加
} or {}

-- 将永不妥协计时添加到WarningEvents
for k, v in pairs(UncompromisingEvents) do
    WarningEvents[k] = v
end

-- 初始化事件
for k, v in pairs(WarningEvents) do
    if v.postinitfn then
        v.postinitfn()
    end
end