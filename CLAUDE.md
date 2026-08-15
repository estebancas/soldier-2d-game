# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

2D platformer built in Godot 4.7 (Forward+ renderer, Jolt Physics for 3D). GDScript only. No git repo initialized, no build/test/lint tooling configured yet — this is an early-stage prototype.

## Running

Open and run via the Godot editor (`project.godot` at repo root). No CLI build/test scripts exist. To run headless from terminal (if Godot binary is on PATH):

```
godot --path /Users/oredrok/Projects/Games/new-game
```

## Architecture

- `scenes/` — `.tscn` scene files, one per game object (`player.tscn`, `coin.tscn`, `platform.tscn`, `killzone.tscn`) plus the root `game.tscn` which composes them together with a `TileSetAtlasSource` built from `assets/sprites/world_tileset.png`.
- `scripts/` — GDScript files (`.gd`) attached 1:1 to their matching scene's root node (`player.gd`, `coin.gd`, `killzone.gd`). `platform.tscn` has no script — it's a static `TileMap`/body.
- `assets/` — sprites, fonts, sounds, music. Every asset has a matching Godot-generated `.import` file; don't hand-edit those.

Gameplay pattern: `player.gd` (`CharacterBody2D`) handles movement/gravity/jump via `_physics_process` and `move_and_slide()`. Collectibles and hazards are `Area2D` scenes (`coin.gd`, `killzone.gd`) that react to the player via `_on_body_entered(body)` signals wired in the `.tscn` files — collision layers/masks (set in the scene inspector) determine what triggers what. `killzone.gd` restarts the level via `get_tree().reload_current_scene()` after a `Timer` delay.

Scene/resource references in `.tscn` files use Godot's UID system (`uid://...`), not paths, as the primary identity — paths are kept in sync automatically by the editor.
