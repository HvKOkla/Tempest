-- Tempest - Core entry point
-- Copyright (C) 2026 HvK Okla
-- Licensed under LGPL-2.1-only

local modpath = minetest.get_modpath("tempest")

local core = {}

core.state = dofile(modpath .. "/core/state.lua")
core.players = dofile(modpath .. "/core/players.lua")
core.events = dofile(modpath .. "/core/events.lua")
core.modes = dofile(modpath .. "/core/modes.lua")
core.match = dofile(modpath .. "/core/match.lua")

function core.init()
    local loaded = core.modes.load_all()
    minetest.log("action", "[Tempest] Core loaded, modes found: " .. tostring(loaded))
end

return core