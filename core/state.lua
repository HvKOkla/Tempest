-- Tempest - Match state management
-- Copyright (C) 2026 HvK Okla
-- Licensed under LGPL-2.1-only

local state = {}

state.current = "IDLE"
state.mode = nil

local valid_transitions = {
    IDLE = { RUNNING = true },
    RUNNING = { END = true, IDLE = true },
    END = { IDLE = true },
}

function state.set(new_state)
    if new_state == state.current then
        return true
    end
    if not valid_transitions[state.current] or not valid_transitions[state.current][new_state] then
        return false, "invalid transition: " .. state.current .. " -> " .. new_state
    end
    state.current = new_state
    return true
end

function state.is(new_state)
    return state.current == new_state
end

function state.reset()
    state.current = "IDLE"
    state.mode = nil
end

return state