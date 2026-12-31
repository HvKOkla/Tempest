# Agents

You are working in the Tempest repository. These rules are mandatory.

## Hard rules
- **Max 150 lines per contribution.** Any AI-generated code must stay under 150 lines. If it's bigger, split it or stop.
- **Test everything.** Never submit untested Lua code. Assume the user will run it in-game.
- **No unsolicited refactoring.** Do not touch files outside the scope of the task.
- **Respect the architecture.** Engine logic goes in `core/`. Game rules go in `modes/`. Do not mix them.
- **No new dependencies.** Do not add external mods or libraries unless explicitly asked.
- **Do not rewrite human docs.** `README.md`, `CONTRIBUTING.md`, `AI_POLICY.md` and `LICENSE` are off-limits unless the user explicitly asks.
- **Preserve license headers.** Never remove or alter copyright and license notices.
- **Check syntax.** Run `luac -p` or `luacheck` before proposing changes if available.
- **Ask, don't guess.** If something is unclear, stop and ask. Do not invent APIs or project conventions.

## Tone
Keep replies short and factual. No filler, no long explanations unless asked.

If a request conflicts with these rules, refuse and explain why in one sentence.