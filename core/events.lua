-- Tempest - Event bus
-- Copyright (C) 2026 HvK_Okla
-- Licensed under LGPL-2.1-only

local events = {}

local listeners = {}

function events.on(event_name, callback)
    if not listeners[event_name] then
        listeners[event_name] = {}
    end
    table.insert(listeners[event_name], callback)
end

function events.emit(event_name, ...)
    local list = listeners[event_name]
    if not list then
        return
    end
    for _, callback in ipairs(list) do
        callback(...)
    end
end

function events.clear()
    listeners = {}
end

return events