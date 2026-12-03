# Herdr setup

My [Herdr](https://herdr.dev) desktop app setup (Herdr 0.1.18): a Pets layout with no tab bar, a
sleeping Neko cat over the agents list, agent names shown in full, and confirmation before closing
tabs and panes.

To copy it, give your agent in Herdr this folder's link and ask:

```text
Read ~/.config/herdr-app/AGENTS.md, then set up my Herdr like this folder: <link to this folder>
```

## What's here

| Path | What it is |
|---|---|
| `layouts/pets.json`, `layouts/pets.svg` | The main layout. Herdr's `main` layout with the agents block on the `pets` mod, Spaces as a 110 px pane, and a 110 px `kitty` block between Spaces and Agents. |
| `layouts/my-main.json` | Herdr's `main` layout with the tab bar hidden and the agents block on `my-agents`. |
| `mods/pets/` | [herdr-pets](https://github.com/giuliocapecchi/herdr-pets) (MIT, see `NOTICE`), changed: agent names wrap instead of being cut off; tabs with no agent (a plain shell) are listed under **Terminals** and are clickable; `pets.next` / `pets.prev` step through the agents, then those tabs. |
| `mods/my-agents/` | Herdr's `agents` mod; rows show the agent's title only, using the full row width. |
| `mods/kitty/` | The classic Neko cat from [oneko.js](https://github.com/adryd325/oneko.js) (MIT, `LICENSE-oneko`), 96 px, asleep. About every 90 s it yawns or wakes up, scratches and goes back to sleep. Redraws only on a frame change, paused while the window is hidden. |
| `mods/close-tab/`, `mods/close-pane/` | Open Herdr's `confirm` dialog for the focused tab or pane. Bound to cmd-w and cmd-shift-w. |
| `keys.json` | Herdr's default keys plus the changes below. |
| `settings.json` | Herdr's defaults. |

## Keys

| Key | Action |
|---|---|
| cmd-w | Close the tab, after confirming |
| cmd-shift-w | Close the pane, after confirming |
| cmd-alt-h / cmd-alt-l | Previous / next agent; in the Pets layout, plain terminal tabs too |

cmd-alt-h replaces Herdr's "hide other apps" binding. Keys match the character the keyboard
layout types: on Programmer Dvorak, cmd-alt-h and cmd-alt-l are the physical J and P keys.

## Setting it up

1. Copy `layouts/*` and the five folders in `mods/` into `~/.config/herdr-app/`. Never overwrite:
   rename a clashing layout or mod, and the `mod` names that refer to it.
2. Merge `keys.json` into your own: add the keys above, and ask before replacing one you use.
3. Run `herdr-app check ~/.config/herdr-app/mods/<name>` for each mod.
4. `herdr-app do layout.switch '{"name":"pets"}'`, then hide the tab bar:
   `herdr-app do layout.hide '{"id":"tabs"}'`.

## Licenses

`mods/pets/main.js`, `layouts/pets.json`, `mods/my-agents/` and `layouts/my-main.json` are modified
copies of Herdr's own `agents` mod and `main` layout, under the Apache License 2.0
(`LICENSE-Apache-2.0.txt`). The rest of `mods/pets/` is MIT (`mods/pets/LICENSE`).
