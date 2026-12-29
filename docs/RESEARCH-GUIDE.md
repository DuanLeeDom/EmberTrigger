# Research guide

The goal is to verify memory, version by version, before any of it reaches a mod menu. The primary focus is the Trial Edition (`SLPM-65023`) on PCSX2.

## Status levels

| Status | Meaning |
|---|---|
| **Confirmed** | Tested in game on that exact version, with the effect reproduced |
| **Reported** | Seen once, or published by a third party, but not fully verified |
| **Hypothesis** | Inferred from a pattern or from another version |
| **Unknown** | Not investigated |

## Rules

1. Never assume an address carries over between versions. Test it again.
2. Record offsets relative to the emulated memory base, never absolute host addresses.
3. Make a save state before writing to memory.
4. Restart the game and confirm the address still works before marking it Confirmed.
5. Change one value at a time.

## What to record

Version serial, offset, value type, sample values, how it was found, how to reproduce the effect, and the emulator or console version.

## What to look for

Health and Devil Trigger, orbs, inventory and weapons, player position and speed, camera, rooms and missions (including unused maps), enemies, and leftover debug functions.

## Platforms

The core scope is every PlayStation 2 release and the HD Collection on Steam. PS2 versions are studied on PCSX2, using `EEMem + offset`. The Steam release is a native PC program: PS2 offsets do not apply, so record addresses relative to the module base or as a verified pointer path. Console HD releases are optional community research and are not mod menu targets.

## File naming

`SERIAL_DMC_Edition_MAJOR-MINOR-PATCH.CT`, stored in `tables/SERIAL/`. Increase PATCH for fixes, MINOR for new features, and use 1-0-0 once everything is tested.
