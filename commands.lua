-- Tempest - Chat commands
-- Copyright (C) 2026 HvK Okla
-- Licensed under LGPL-2.1-only

minetest.register_chatcommand("tempest", {
    params = "status | start <mode> | stop",
    description = "Contrôle le framework Tempest",
        func = function(_name, param)
        local args = {}
        for word in string.gmatch(param or "", "%S+") do
            table.insert(args, word)
        end
        local sub = args[1] or ""

        if sub == "status" then
            local st = tempest.core.state.current
            local mode = tempest.core.state.mode or "none"
            return true, "[Tempest] état=" .. st .. ", mode=" .. mode
        elseif sub == "start" then
            local mode_name = args[2]
            if not mode_name then
                return false, "Usage: /tempest start <mode>"
            end
            local ok, err = tempest.core.match.start(mode_name)
            if not ok then
                return false, "[Tempest] " .. tostring(err)
            end
            return true, "[Tempest] Match démarré : " .. mode_name
        elseif sub == "stop" then
            local ok, err = tempest.core.match.stop()
            if not ok then
                return false, "[Tempest] " .. tostring(err)
            end
            return true, "[Tempest] Match arrêté."
        else
            return false, "Usage: /tempest status | start <mode> | stop"
        end
    end,
})