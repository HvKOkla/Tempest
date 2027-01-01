-- Tempest - Battle Royale framework for Luanti
-- Copyright (C) 2026 HvK Okla
-- Licensed under the GNU Lesser General Public License v2.1 (LGPL-2.1-only)

local modpath = minetest.get_modpath("tempest")

tempest = {}
tempest.config = dofile(modpath .. "/config.lua")
tempest.core = dofile(modpath .. "/core/init.lua")

dofile(modpath .. "/api.lua")
dofile(modpath .. "/commands.lua")

tempest.core.init()

minetest.log("action", "[Tempest] Mod loaded (v0.2 foundation).")