return {
    gettimefn = function(self)
        local task = self.arena and self.arena.cooldowntask
        if task then
            return math.ceil(GetTaskRemaining(task))
        end
    end,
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
    announcefn = function(context)
        local desc = string.format(ReplacePrefabName(STRINGS.eventtimer.sharkboimanager.cooldown), TimeToString(context.time))
        return MarkData(desc, context)
    end,
    tipsfn = function(context)
        local time = context.time
        if ready_attack(time) then
            local desc = ReplacePrefabName(STRINGS.eventtimer.sharkboimanager.tips)
            desc = MarkData(desc, context)
            return true, StringToFunction(desc), 10, time, 1
        end
        return false
    end,
}