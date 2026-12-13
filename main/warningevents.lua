local RequireEvent = RequireEvent
local Ismodloaded = Ismodloaded
GLOBAL.setfenv(1, GLOBAL)

ClientWarningEvents = rawget(_G, "ClientWarningEvents") or {}
local GameEvents
GameEvents = {
    ---------------------------------------- Forest ----------------------------------------

    hounded = RequireEvent("DST/hounded"), -- 猎犬/洞穴蠕虫/鳄狗
    deerclopsspawner = RequireEvent("DST/deerclopsspawner"), -- 独眼巨鹿
    deerherdspawner = RequireEvent("DST/deerherdspawner"), -- 无眼鹿(无法纯本地)
    klaussackspawner = RequireEvent("DST/klaussackspawner"), -- 赃物袋
    sinkholespawner = RequireEvent("DST/sinkholespawner"), -- 蚁狮(无法纯本地)
    beargerspawner = RequireEvent("DST/beargerspawner"), -- 熊獾
    dragonfly_spawner = RequireEvent("DST/dragonfly_spawner"), -- 龙蝇
    beequeenhive = RequireEvent("DST/beequeenhive"), -- 蜂后
    terrarium = RequireEvent("DST/terrarium"), -- 盒中泰拉
    malbatrossspawner = RequireEvent("DST/malbatrossspawner"), -- 邪天翁
    sharkboimanager = RequireEvent("DST/sharkboimanager"), -- 大霜鲨
    crabkingspawner = RequireEvent("DST/crabkingspawner"), -- 帝王蟹
    -- moon = RequireEvent("DST/moon"), -- 月相 本地有Combined Status模组显示了，远程获取的话 代码量较大 而且需要 Upvaluehelper.GetEventHandle 和 Upvaluehelper.FindUpvalue 还是不搞了。对应文件已删除
    farming_manager = RequireEvent("DST/farming_manager"), -- 果蝇王(本地提示果蝇王已刷新，远程获取果蝇王生成倒计时)
    piratespawner = RequireEvent("DST/piratespawner"), -- 海盗袭击(无法纯本地，远程获取需要频繁请求。交给服务器模组处理吧 否则不显示)
    forestdaywalkerspawner = RequireEvent("DST/forestdaywalkerspawner"), -- 拾荒疯猪
    messagebottlemanager = RequireEvent("DST/messagebottlemanager"), -- 宝藏信息(无法纯本地)
    lunarthrall_plantspawner = RequireEvent("DST/lunarthrall_plantspawner"), -- 致命亮茄(无法纯本地)
    lunar_riftspawner = RequireEvent("DST/lunar_riftspawner"), -- 月亮裂隙生成倒计时
    rift_portal = RequireEvent("DST/rift_portal"), -- 月亮裂隙信息(无法纯本地)
    walrus_camp = RequireEvent("DST/walrus_camp"), -- 海象

    ---------------------------------------- Cave ----------------------------------------

    shadow_riftspawner = RequireEvent("DST/shadow_riftspawner"), -- 暗影裂隙生成倒计时
    shadowrift_portal = RequireEvent("DST/shadowrift_portal"), -- 暗影裂隙信息(无法纯本地)
    daywalkerspawner = RequireEvent("DST/daywalkerspawner"), -- 梦魇疯猪
    shadowthrallmanager = RequireEvent("DST/shadowthrallmanager"), -- 梦魇裂隙/墨荒(纯本地数据不完全可靠)
    toadstoolspawner = RequireEvent("DST/toadstoolspawner"), -- 毒菌蟾蜍
    rockybossspawner = RequireEvent("DST/rockybossspawner"), -- 岩石大师(仅远程命令)
    batbosscave = RequireEvent("DST/batbosscave"), -- 猎犬蝙蝠(仅远程命令)
    atrium_gate = RequireEvent("DST/atrium_gate"), -- 远古大门
    nightmareclock = RequireEvent("DST/nightmareclock"), -- 遗迹当前阶段(纯本地)
    quaker = RequireEvent("DST/quaker"), -- 地震(无法纯本地)

    ---------------------------------------- Player ----------------------------------------

    -- 针对单个玩家的事件
    flotsamgenerator = RequireEvent("DST/flotsamgenerator"), -- 瓶中信(无法纯本地)
    yoth_knightmanager = RequireEvent("DST/yoth_knightmanager"), -- 镀金骑士(每个玩家有单独的倒计时，纯本地可能被其他玩家影响)
    acidbatwavemanager = RequireEvent("DST/acidbatwavemanager"), -- 硝石蝙蝠(仅远程命令，当前玩家)
}
for k, v in pairs(GameEvents) do
    ClientWarningEvents[k] = v
end

local ShipwreckedEvents = rawget(_G, "IA_SW_ENABLED") and {
    ---------------------------------------- IA-SW ---------------------------------------
    chessnavy = RequireEvent("IslandAdventures/chessnavy"), -- 浮船骑士(无法纯本地)
    volcanoactivity = RequireEvent("IslandAdventures/volcanoactivity"), -- 火山爆发剩余时间(无法纯本地)
    volcanomanager = RequireEvent("IslandAdventures/volcanomanager"), -- 距离火山开始爆发的倒计时(无法纯本地)
    twisterspawner = RequireEvent("IslandAdventures/twisterspawner"), -- 豹卷风
    krakener = RequireEvent("IslandAdventures/krakener"), -- 海妖(纯本地不可靠，服务器的海妖重生所需时间不会同步到客户端)
    tigersharker = RequireEvent("IslandAdventures/tigersharker"), -- 虎鲨(无法纯本地)
    islandsklaussackspawner = RequireEvent("IslandAdventures/islandsklaussackspawner"), -- 热带赃物袋
} or {}

-- 将海难计时添加到ClientWarningEvents
for k, v in pairs(ShipwreckedEvents) do
    ClientWarningEvents[k] = v
end

local HamletEvents = rawget(_G, "IA_HAM_ENABLED") and
{   ---------------------------------------- IA-HAM ---------------------------------------
    -- TODO
}
or Ismodloaded("workshop-3322803908") and
{   ---------------------------------------- Above The Clouds ---------------------------------------
    pugalisk_fountain = RequireEvent("AboveTheClouds/pugalisk_fountain"), -- 不老泉
    banditmanager = RequireEvent("AboveTheClouds/banditmanager"), -- 蒙面猪人
    aporkalypse = RequireEvent("AboveTheClouds/aporkalypse"), -- 大灾变倒计时
    aporkalypse_attack = select(2, RequireEvent("AboveTheClouds/aporkalypse")), -- 大灾变期间的怪物袭击计时(无法纯本地)
    batted = select(3, RequireEvent("AboveTheClouds/aporkalypse")), -- 吸血蝙蝠(无法纯本地)
    rocmanager = RequireEvent("AboveTheClouds/rocmanager"), -- 友善的大鹏(无法纯本地)
} or {}

-- 将猪镇计时添加到ClientWarningEvents
for k, v in pairs(HamletEvents) do
    ClientWarningEvents[k] = v
end

local UncompromisingEvents = TUNING.DSTU ~= nil and
{
    gmoosespawner = RequireEvent("UncompromisingMode/gmoosespawner"), -- 麋鹿鹅
    mock_dragonflyspawner = RequireEvent("UncompromisingMode/mock_dragonflyspawner"), -- 龙蝇
    -- 巨鹿和原版的一样，不需要加
} or {}

-- 将永不妥协计时添加到ClientWarningEvents
for k, v in pairs(UncompromisingEvents) do
    ClientWarningEvents[k] = v
end

-- 初始化事件
for k, v in pairs(ClientWarningEvents) do
    if v.postinitfn then
        v.postinitfn()
    end
end