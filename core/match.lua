-- Tempest - Match lifecycle
-- Copyright (C) 2026 HvK Okla
-- Licensed under LGPL-2.1-only

local state = dofile(minetest.get_modpath("tempest") .. "/core/state.lua")
local players = dofile(minetest.get_modpath("tempest") .. "/core/players.lua")
local events = dofile(minetest.get_modpath("tempest") .. "/core/events.lua")
local modes = dofile(minetest.get_modpath("tempest") .. "/core/modes.lua")

local match = {}

local active_mode = nil

function match.start(mode_name)
    if not state.is("IDLE") then
        return false, "match already running or ending"
    end
    local mode_def = modes.get(mode_name)
    if not mode_def then
        return false, "unknown mode: " .. tostring(mode_name)
    end

    players.reset()
    active_mode = mode_def
    state.mode = mode_name
    state.set("RUNNING")

    events.emit("match_start", active_mode)
    if active_mode.on_start then
        active_mode.on_start(match)
    end
    return true
end

function match.stop()
    if state.is("IDLE") then
        return false, "no match running"
    end
    if active_mode and active_mode.on_stop then
        active_mode.on_stop(match)
    end
    events.emit("match_stop", active_mode)
    active_mode = nil
    state.reset()
    players.reset()
    return true
end

function match.get_mode()
    return active_mode
end

return match