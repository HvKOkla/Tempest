# Tempest

[![License: LGPL-2.1](https://img.shields.io/badge/License-LGPL--2.1-blue.svg)](https://www.gnu.org/licenses/old-licenses/lgpl-2.1.html)
[![Luanti](https://img.shields.io/badge/Luanti-5.18+-brightgreen.svg)](https://www.luanti.org)
[![Status](https://img.shields.io/badge/status-early%20development-orange.svg)]()

**Tempest** is a modular, fork-friendly game-mode framework for Luanti. It starts with Battle Royale (solo, duo, squad) and Arena 1v1, and is built for small communities — the kind where 5 to 10 players online is a good night.

## Why Tempest?

Most servers don't have 100 players waiting in a lobby. Tempest is designed around that reality: the core handles the match lifecycle, teams, spectators and shrinking zones, while each game mode stays isolated in its own file. Adding a new mode shouldn't mean rewriting the engine.

## Under the Hood

The core lives in `core/`, game rules in `modes/`, public hooks in `api.lua`, and commands in `commands.lua`. Configuration is kept in `config.lua`. No external dependencies, no hidden magic — everything is meant to be read, tweaked and forked.

## Status

Early development. The API is still moving as the design settles. Battle Royale is the primary focus, with a real shrinking storm and loot system planned. Arena 1v1 is the second reference mode.

## License

Code is licensed under LGPL-2.1-only. Assets, if added, are CC-BY-SA 4.0 unless stated otherwise.