-- 纯本地获取方式
local function localgettimefn()
    local next_warning_time = 0
    local function Warn()
        local time = GetTime()
        local hud = ThePlayer and ThePlayer.HUD
        if hud and hud.ShowTips and time >= next_warning_time then
            -- 同一轮裂地或落石预警会生成多个特效，只提示一次
            next_warning_time = time + 20
            local text = ReplacePrefabName(STRINGS.eventtimer.sinkholespawner.attack)
            hud:ShowTips(StringToFunction(text), 10, 3)
        end
    end

    for i = 1, 3 do
        AddPrefabPostInit("sinkhole_warn_fx_" .. i, function(inst)
            inst:DoTaskInTime(0, function()
                if TheWorld:HasTag("cave") or not TheWorld.state.issummer then return end
                -- 不妥协的蝎子和蝎穴也会生成同样的裂地特效
                local scorpion = FindEntity(inst, 4, function(ent)
                    return ent.prefab == "um_scorpionhole" or ent.prefab == "um_scorpion"
                end)
                if not scorpion then
                    Warn()
                end
            end)
        end)
    end
    AddPrefabPostInit("cavein_debris", Warn)
end

local info
info = {
    localgettimefn = localgettimefn,
    remotegettimefn = function(Thread)
        GetWorldSettingsTimeLeft("rage", "antlion", function(res)
            if res and res.err then
                SaveTimeData("sinkholespawner", 0)
                print('[警告] sinkholespawner remotegettimefn error:', res.err)
                if Thread then KillThreadsWithID(Thread.id) end
            elseif res and res.time then
                SaveTimeData("sinkholespawner", res.time)
            elseif res and res.not_found then
                -- 取消数据更新任务
                if Thread then KillThreadsWithID(Thread.id) end
            end
        end)
    end,
    anim = {
        scale = 0.05,
        bank = "antlion",
        build = "antlion_build",
        animation = "idle",
        loop = true,
        uioffset = {
            x = 0,
            y = -5,
        },
    },
    announcefn = function()
        local time = ThePlayer.HUD.WarningEventTimeData.sinkholespawner_time
        return time > 0 and string.format(ReplacePrefabName(STRINGS.eventtimer.sinkholespawner.cooldown), TimeToString(time))
    end,
    tipsfn = function()
        local time = ThePlayer.HUD.WarningEventTimeData.sinkholespawner_time
        if time > 2 and time <= 60 then
            return true, info.announcefn, time, nil, 2
        elseif ready_attack(time) then
            return true, StringToFunction(ReplacePrefabName(STRINGS.eventtimer.sinkholespawner.attack)), 10, time, 3
        end
        return false
    end
}

return info