# Cheat Table Usage Guide Template

Use this template for every Cheat Engine table in the repository. It is a user guide, not a developer annotation or a research checklist.

## Game and table

- **Game:** Full game name
- **Platform/build:** Serial, region and build name
- **Table:** `table filename`
- **PCSX2 version:** Minimum tested version
- **Cheat Engine version:** Minimum tested version
- **Status:** `working`, `experimental`, `unverified` or `research only`

## Before you use the table

1. Use a legally obtained copy of the game.
2. Create a save state and a normal save first.
3. Start the game in PCSX2.
4. Start the matching table in Cheat Engine.
5. Attach Cheat Engine to the PCSX2 process.
6. Open the table and enable only the features you need.

Explain which values may corrupt saves, move the player outside normal game areas or leave scripts running after a scene change.

## Setup

Describe table-specific loading steps, required scripts and whether the PCSX2 process must be attached before or after the title screen.

## Hotkeys

| Feature | Key | What it does | Notes |
|---|---|---|---|
| Example | `O` | Sets a value | US keyboard layout |

Use the exact game keyboard layout expected by Cheat Engine. If the key depends on Num Lock or a language layout, say so.

## Features

For each feature, explain:

- what the player should see
- how to enable it
- how to use it
- what to disable after use
- known side effects
- whether the address is confirmed or only a hypothesis

Use these status labels consistently:

- **Working:** Repeatedly tested on this build.
- **Experimental:** Works in limited testing but may fail or change behavior.
- **Unverified:** Present in the table, but not confirmed by testing.
- **Research tool:** Used to discover addresses; not intended as a normal gameplay feature.

## Workarounds and combinations

Explain interactions between features. For example: whether two scripts should not be enabled together, or whether a camera or movement feature cancels game camera control.

## Troubleshooting

Include a short list of common failures:

- values stay at the old value
- the wrong keyboard key is activated
- the table attaches to another process
- a feature works only on a specific version
- reloading a level resets or freezes the value

## Safe usage

Give users a short checklist:

1. Save before editing.
2. Change one feature at a time.
3. Disable scripts before changing levels or loading a save.
4. Avoid combining movement tools with normal camera control.
5. Restart the table if the address no longer responds.

## Addresses and limits

Document only addresses that are important to the public usage of the table.

| Name | Relative offset | Type | Status |
|---|---:|---|---|
| Example | `0x000000` | 2 Bytes | Working |

Use `EEMem + offset` notation. Never present an unverified address as confirmed.
