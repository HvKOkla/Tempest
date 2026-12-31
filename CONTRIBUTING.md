# Contributing to Tempest

Thanks for stopping by. Tempest is a small project, and the best way to help is usually to fork it and make it yours — or open an issue if something feels off.

## Forking

That's the whole point. If you want a different loot table, a new mode, or a completely different storm, fork it and change what you need. No permission needed, just keep the LGPL license and credit the original.

## Issues

If something is broken or the API feels wrong, open an issue. Keep it short: what you tried, what happened, what you expected. Screenshots or Luanti version help a lot.

## Pull Requests

If you want to send changes back upstream:

- Keep it small and focused. One feature or fix per PR.
- Don't mix formatting changes with logic changes — it makes diffs hard to read.
- Match the existing style. No need for a rigid style guide, just look at the surrounding code.
- If you add or change a mode, keep it in `modes/` and don't reach into the core unless you have to.
- Test it in-game. A quick check with a local world is worth more than a paragraph of explanation.

## New Modes

Modes are meant to be self-contained. If you're writing one, put it in `modes/`, hook into the core events, and avoid modifying `core/` unless the event system is missing something. If it is, say so in the PR — that's useful feedback.

## Assets

Textures and sounds are welcome, but keep them under CC-BY-SA 4.0 (or compatible) so the project stays fork-friendly. If you're reusing something from elsewhere, mention the source.

## A Note on Tone

No need for formal templates or long checklists. If your change makes Tempest better to play or easier to hack on, it's welcome. If you're unsure, just ask in an issue first.