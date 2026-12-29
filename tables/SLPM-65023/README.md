# SLPM-65023: Trial Edition (Taikenban)

- **Scope:** **Primary focus of the project.** Planned mod menu target.
- **Region / platform:** Japan
- **Type:** Demo
- **Research status:** In research
- **Table:** [`SLPM-65023_DMC_Trial_Edition_Taikenban_0-0-3.CT`](SLPM-65023_DMC_Trial_Edition_Taikenban_0-0-3.CT)

## Current features

| Feature | Controls | State |
|---|---|---|
| Set HP / Devil Trigger once | `O` / `P` | Working |
| Infinite HP + DT, HP only, DT only | `Y`, `U`, `I` | Experimental |
| Noclip | Numpad `0`; move `8 2 4 6`, `9 3`; speed `+ -` | Experimental |
| Free camera | Numpad `.` | Experimental: the game pulls the camera back |
| Camera finder and inventory identifier | Windows opened from the table | Experimental |
| Weapon menu manipulation | `[` forces Terra; `]` equips/sets firearms | Experimental |
| Weapon and inventory address research | Address inspection entries and `[ changes` scanner | Experimental |
| Visual patches | PCSX2 cheats list | Untested |

`I` is often mapped to the triangle button in PCSX2's default keyboard layout; change the hotkey if it conflicts.

## Findings

Offsets are relative to `EEMem`. See the [status levels](../../docs/RESEARCH-GUIDE.md#status-levels).

| Item | Offset | Type | Status |
|---|---|---|---|
| Red Orbs | `0x85AF60` | 2 bytes | Confirmed |
| HP (1000) | `0x3EEC66` | 2 bytes | Confirmed |
| Devil Trigger #1 (360) | `0x3EEF68` | see table | Confirmed |
| Devil Trigger #2 (1200) | `0x3EEF6C` | see table | Confirmed |
| Firearms | `0x62C98F` | see table | Confirmed |
| Force equip Terra / weapon-menu index | `0x62BF18` | byte | Confirmed |
| Sword modifier | `0x3EEF66` | byte | Experimental |
| Gun modifier | `0x3EEFB8` | 4 bytes | Experimental |
| Hide weapons | `0x3EEFB4` | 4 bytes | Experimental |
| Main menu cursor | `0x5D288C` | 4 bytes | Reported |
| Door modifier | `0x5CFE20` | see table | Experimental |
| Camera Y, Z | `0x5CFFD4`, `0x5CFFD8` | float | Reported: the game overwrites them |
| Camera X | `0x5CFFD0` | float | Hypothesis |
| Dante X, height, Z | `0x3EDCE0`, `0x3EDCE4`, `0x3EDCE8` | float | Hypothesis |
| Item slot 1 | `0x62C793` | byte | Reported |
| Item slots 2-8, firearm slot 1 | `0x62C794`-`0x62C79A`, `0x62C784` | byte | Hypothesis |

## Weapon manipulation

Open the weapon menu before using the weapon controls:

- `[` / Key `219`: sets the weapon-menu index at `EEMem + 0x62BF18` to `02` (Terra).
- `]` / Key `221`: sets the equipped-firearms value at `EEMem + 0x62C98F` to `04`.

The table also contains standalone entries for the sword, gun, and hidden-weapon modifiers. Their behavior is still experimental.

The `Descobrir o que o [ muda` script records the `0x62BE00`-`0x62CBFF` region, then compares it after `[` is pressed in the weapon menu. Activate it, take the before snapshot, press `[`, disable it, and read the changed offsets from the Cheat Engine console.

## Observed behaviour

With Red Orbs at 999 or more, Devil Trigger does not run out and health keeps recovering. Dante still takes damage. The cause is unknown.

## Unresolved

Three Dante shadow addresses were recorded as absolute host addresses, which change between sessions. They were removed from the table and must be found again as `EEMem` offsets:

- Sombra Dante: `28507ADDBE7`
- sombra dante 2: `28507ADDBEB`
- sombra dante: `28507ADDBE3`
