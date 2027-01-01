-- Tempest - Mode loader
-- Copyright (C) 2026 HvK_Okla
-- Licensed under LGPL-2.1-only

local modes = {}

local registry = {}

function modes.register(def)
    if type(def) ~= "table" or not def.name then
        return false, "invalid mode definition"
    end
    if registry[def.name] then
        return false, "mode already registered: " .. def.name
    end
    registry[def.name] = def
    return true
end

function modes.get(name)
    return registry[name]
end

function modes.list()
    local names = {}
    for name in pairs(registry) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

function modes.load_all()
    local modpath = minetest.get_modpath("tempest")
    local modes_dir = modpath .. "/modes"
    local count = 0

    for _, entry in ipairs(minetest.get_dir_list(modes_dir, true)) do
        local init_path = modes_dir .. "/" .. entry .. "/init.lua"
        local file = io.open(init_path, "r")
        if file then
            file:close()
            local def = dofile(init_path)
            local ok, err = modes.register(def)
            if ok then
                count = count + 1
            elseif err then
                minetest.log("error", "[Tempest] " .. err)
            end
        end
    end
    return count
end

return modes