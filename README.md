# Tempest

[![License: LGPL-2.1](https://img.shields.io/badge/License-LGPL--2.1-blue.svg)](https://www.gnu.org/licenses/old-licenses/lgpl-2.1.html)
[![Luanti](https://img.shields.io/badge/Luanti-5.18+-brightgreen.svg)](https://www.luanti.org)
[![Status](https://img.shields.io/badge/status-early%20development-orange.svg)]()

**Tempest** is a modular, fork-friendly game-mode framework for Luanti. It currently ships Battle Royale (solo, duo, squad) and Arena 1v1, but it's built to grow: the core handles matches, teams, spectators and zones, while every game mode lives in its own file.

## Why Tempest?

Most servers don't have 100 players waiting in a lobby. Tempest is designed around that reality: the core handles the match lifecycle, teams, spectators and shrinking zones, while each game mode stays isolated in its own file. Adding a new mode shouldn't mean rewriting the engine.

It starts with Battle Royale because it's the most demanding mode, but the same core can drive Arena, TDM, or anything else that fits a match lifecycle.

## Under the Hood

The core lives in `core/`, game rules in `modes/`, public hooks in `api.lua`, and commands in `commands.lua`. Configuration is kept in `config.lua`. No external dependencies, no hidden magic — everything is meant to be read, tweaked and forked.

## Status

Early development. The API is still moving as the design settles. Battle Royale is the first mode, with a shrinking storm and loot system planned. Arena 1v1 is the second reference mode. More modes are expected to follow — the core is designed to stay mode-agnostic.

## License

Code is licensed under LGPL-2.1-only. Assets, if added, are CC-BY-SA 4.0 unless stated otherwise.