---
name: roblox-onboarding
description: Build and test Roblox first-time player tutorials with guided purchases, spotlight masks, world arrows, training zones, automatic races, energy HUDs and server rewards. Use for onboarding, FTUE, туториал, обучение игрока, подсветка цели, стрелки к базе or первый заезд.
---

# Roblox Onboarding

Inspect the live project before changing it. Find the current client UI, intro completion signal, server ownership data, plot allocation, currency and respawn handlers. Reuse their contracts. For a tutorial about another game, substitute its actual first success for the cycling example.

Read [the Russian walkthrough](references/first-race.ru.md) for implementation steps, screenshots, HUD assets and playtest cases. Adapt [Guide.luau](references/Guide.luau) for a pure step selector, clipped spotlight geometry and energy ratio. It has no Studio dependencies. Supply real player state and render its result in the existing UI.

## Design the sequence

- Identify one observable condition for each step. Advance after the server confirms a purchase, training threshold or result. A click only requests the action. Recompute from current state on reopen, restored saves and respawn.
- Give one layer control of input and screen dimming at a time. Hand off from cutscene cleanup after either Skip or normal playback. For interactive steps keep the highlighted control usable. For navigation keep camera and movement available. Suspend guidance while its target is unavailable.
- Tie 3D guidance to the assigned plot. Show one framed target or an edge direction plus a short trail of grounded chevrons. Pool visual objects and discard stale projections when the camera changes.
- Separate permanent training capacity, remaining energy and wallet balance. The server checks the start, drives progress and pays once per run. The client presents the animation, bar, fade and confirmed amount. Keep old save keys readable across terminology changes.
- Stop the tutorial after the requested milestone. Persist completion only if the game needs cross-session onboarding. Leave the regular game loop usable.

## Verify

Compare screenshots at actual gameplay scale. Test late data, no plot, a target behind the camera, duplicate requests, death during a fade, a second race and a returning player. Confirm that controls return, no overlays remain and a single race yields a single payout. Report separately what was run in Studio, tested as pure logic or only proposed.
