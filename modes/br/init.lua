-- Tempest - Battle Royale mode (v0.2 skeleton)
-- Copyright (C) 2026 HvK Okla
-- Licensed under LGPL-2.1-only

local br = {
    name = "br",
    min_players = 2,
    max_players = 100,
}

function br.on_start(_match)
    minetest.chat_send_all("[Tempest] Battle Royale lancé (squelette v0.2).")
end

function br.on_stop(_match)
    minetest.chat_send_all("[Tempest] Battle Royale arrêté.")
end

return br