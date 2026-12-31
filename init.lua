-- Tempest - Battle Royale framework for Luanti
-- Copyright (C) 2026 HvK_Okla
-- Licensed under the GNU Lesser General Public License v2.1 (LGPL-2.1-only)

local modpath = minetest.get_modpath("tempest")

-- Charge la configuration
tempest = {}
tempest.config = dofile(modpath .. "/config.lua")

-- Charge l'API de base
dofile(modpath .. "/api.lua")

minetest.log("action", "[Tempest] Mod loaded (v0.1 foundation).")