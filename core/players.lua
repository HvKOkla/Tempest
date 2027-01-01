-- Tempest - Player management
-- Copyright (C) 2026 HvK Okla
-- Licensed under LGPL-2.1-only

local players = {}

local registry = {}

function players.add(name)
    if registry[name] then
        return false
    end
    registry[name] = {
        name = name,
        alive = true,
        spectator = false,
        team = nil,
    }
    return true
end

function players.remove(name)
    registry[name] = nil
end

function players.get(name)
    return registry[name]
end

function players.set_dead(name)
    local p = registry[name]
    if p then
        p.alive = false
    end
end

function players.set_spectator(name, enabled)
    local p = registry[name]
    if p then
        p.spectator = enabled
    end
end

function players.set_team(name, team)
    local p = registry[name]
    if p then
        p.team = team
    end
end

function players.get_alive()
    local alive = {}
    for _, p in pairs(registry) do
        if p.alive then
            table.insert(alive, p.name)
        end
    end
    return alive
end

function players.reset()
    registry = {}
end

return players