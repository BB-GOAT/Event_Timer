-- 纯本地获取方式
local function localgettimefn()
    AddPrefabPostInit("sharkboi", function(inst)
        local talker = inst.components.talker
        local _Say = talker.Say
        talker.Say = function(self, text, ...)
            if table.contains(STRINGS.SHARKBOI_TALK_GIVEUP, text) then
                SaveTimeData("sharkboimanager", TUNING.SHARKBOI_ARENA_COOLDOWN_DAYS)
            end
            return _Say(self, text, ...)
        end
    end)
end

local function remotegettimefn(Thread)
    local cmd = [[
        local manager = TheWorld.components.sharkboimanager
        if not manager then
            return DataDumper({ not_found = true })
        end
        local task = manager.arena and manager.arena.cooldowntask
        local time = task and math.max(0, math.ceil(GetTaskRemaining(task))) or 0
        return DataDumper({ time = time })
    ]]
    BBGOAT_util:remote(cmd, nil, function(res)
        if not res then return end
        if res.err or res.not_found then
            if res.err then
                print("[警告] sharkboimanager remotegettimefn error:", res.err)
            end
            if Thread then KillThreadsWithID(Thread.id) end
        elseif res.time then
            SaveTimeData("sharkboimanager", res.time)
        end
    end)
end

----------------------------------------------------------------------------------------------

local info
info = {
    localgettimefn = localgettimefn,
    remotegettimefn = remotegettimefn,
    anim = {
        scale = 0.05,
        bank = "sharkboi",
        build = "sharkboi_build",
        animation = "idle",
        loop = true,
        uioffset = {
            x = -5,
            y = -9,
        },
    },
    announcefn = function()
        local time = ThePlayer.HUD.WarningEventTimeData.sharkboimanager_time
        if time > 0 then
            return string.format(ReplacePrefabName(STRINGS.eventtimer.sharkboimanager.cooldown), TimeToString(time))
        end
    end,
    tipsfn = function()
        local time = ThePlayer.HUD.WarningEventTimeData.sharkboimanager_time
        if ready_attack(time) then
            return true, StringToFunction(ReplacePrefabName(STRINGS.eventtimer.sharkboimanager.tips)), 10, time, 1
        end
        return false
    end,
}

return info