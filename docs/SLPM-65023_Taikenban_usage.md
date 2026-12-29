# SLPM-65023 Trial Edition Usage Guide

This guide explains how to use `tables/SLPM-65023_DMC_Trial_Edition_Taikenban_0-0-1.CT`.

- **Status:** Early alpha
- **Tested game:** Devil May Cry Trial Edition, Japanese SLPM-65023
- **Platform:** PCSX2 1.7 or newer
- **Tools:** Cheat Engine

The table contains confirmed gameplay values, experimental movement tools and addresses that still need verification. Save a normal save and a PCSX2 save state before testing a feature.

## Start the table

1. Start Devil May Cry in PCSX2.
2. Start Cheat Engine.
3. Open `SLPM-65023_DMC_Trial_Edition_Taikenban_0-0-1.CT`.
4. Select the PCSX2 process.
5. Enable only the feature you plan to test.

Most Lua scripts locate game memory through `EEMem`. If Cheat Engine reports that `EEMem` was not found, leave the game running and check that it is attached to the PCSX2 process.

## Health and Devil Trigger

### Quick keyboard values

| Feature | Key | Effect |
|---|---|---|
| Set HP to 1000 | `O` | Changes one HP value once |
| Set both DT values | `P` | Sets the first DT value to 360 and the second to 1200 |
| Set HP to 1000 and keep both DT values fixed | `Y` | Enables a Lua timer |
| Keep HP at 1000 | `U` | Enables a Lua timer |
| Keep DT at 360 / 1200 | `I` | Enables a Lua timer |

The timer hotkeys continuously write the value every 50 ms. Press the same hotkey again or manually disable the script entry to stop it.

HP and Devil Trigger are separate values. Enabling both quick controls and their Lua timer scripts at the same time is unnecessary.

## Red Orbs

The Red Orb entry reads and writes a 2-byte value at `EEMem + 0x85AF60`.

- Double-click the value to edit it.
- Use 999 or higher to test the Devil Trigger behavior described in the README.
- Red Orbs do not make Dante invincible.

The value can change during normal gameplay, so disable any direct editing before entering shops or cutscenes.

## Weapons

| Feature | Key | Usage |
|---|---|---|
| Firearms value | `]` | Changes the firearm byte |
| Force Terra | `[` | Hover over the weapon entry or weapon menu before pressing the key |

These entries use the US keyboard layout. If the hotkey does not trigger, verify the keyboard layout and Num Lock state.

The weapon entries are not guaranteed to prevent game crashes or save corruption.

## Noclip

Enable **Noclip / voar** and press `Numpad 0` to toggle it.

| Key | Movement |
|---|---|
| `Numpad 8` | Forward |
| `Numpad 2` | Backward |
| `Numpad 4` | Left |
| `Numpad 6` | Right |
| `Numpad 9` | Up |
| `Numpad 3` | Down |
| `Numpad +` | Double movement speed |
| `Numpad -` | Halve movement speed |

The X and Z movement addresses are currently hypotheses: neighbors of the height address, not confirmed camera or player-axis values. Disable noclip before cutscenes, loading areas or opening menus.

The camera-free script disables the noclip numeric keypad movement while the camera script is active.

## Free camera

Enable **Camera livre** and press `Numpad .` to toggle it.

| Key | Camera movement |
|---|---|
| `Numpad 8` | Positive Z |
| `Numpad 2` | Negative Z |
| `Numpad 4` | Negative X |
| `Numpad 6` | Positive X |
| `Numpad 9` | Positive Y |
| `Numpad 3` | Negative Y |
| `Numpad +` | Double movement speed |
| `Numpad -` | Halve movement speed |

The free-camera script preserves a starting float position and rewrites it with every timer tick. The game may overwrite or restore camera values. The stored X/Y/Z addresses are under investigation and X is explicitly marked as a hypothesis.

Use the **Buscador de camera** window for memory research, not normal gameplay:

1. Start the first whole-memory scan.
2. Move the camera and press **A camera MUDOU**.
3. Keep the camera still and press **A camera NAO mudou**.
4. Repeat until the candidate count is low.
5. Use **Testar metade** and answer whether the image moved.
6. Add likely addresses to the address list with **Mostrar candidatos na tabela**.

## Inventory identifier

Enable **Identificador de inventario** to open a two-button research window.

1. Stand at a stable in-game state.
2. Press **1. Foto ANTES de pegar o item**.
3. Pick up or obtain the item.
4. Press **2. Peguei: mostrar o que mudou**.
5. Enter the item name.

Cheat Engine adds changed bytes from `EEMem + 0x62BE00` through `EEMem + 0x62BE00 + 0xDFF` to the address list. This tool may report many unrelated bytes; use it only while close to a specific item action.

It creates candidates that must be tested. It does not prove that an address is an inventory item slot.

## Inventory and extra values

The following entries are hypotheses or unverified:

- Firearms and item-slot values
- Sword and gun modifiers
- Weapon and menu cursor values
- Door values
- Dante position values
- Shadow values

Do not assume that a value is safe to edit because it is a byte or because another item table uses the same offset.

## Safe usage

1. Create a PCSX2 save state before enabling scripts.
2. Test one feature at a time.
3. Keep the camera and noclip scripts disabled when not using them.
4. Disable Lua timers before switching characters, levels or cutscenes.
5. Reload a save state if movement, camera or menu behavior becomes unstable.
6. Do not report a hypothesis as confirmed.
