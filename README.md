<p align="center">
  <img src="assets/EmberTrigger.png" width="220" alt="EmberTrigger logo: a winged fire sword behind green and red lettering">
</p>

<h1 align="center">EmberTrigger</h1>

<p align="center">
  <b>Open the doors the demo kept shut.</b><br>
  A community-made, open source memory toolkit for the Japanese<br>
  <i>Devil May Cry Trial Edition</i> (SLPM-65023) running on PCSX2.
</p>

<p align="center">
  <img alt="Game: SLPM-65023" src="https://img.shields.io/badge/build-SLPM--65023-8b0000?style=flat-square">
  <img alt="PCSX2 1.7+" src="https://img.shields.io/badge/PCSX2-1.7%2B-1f6feb?style=flat-square">
  <img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-3a3a3a?style=flat-square">
  <img alt="Status: early alpha" src="https://img.shields.io/badge/status-early%20alpha-d69e2e?style=flat-square">
</p>

<p align="center">
  <a href="#features">Features</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="#how-it-works">How it works</a> ·
  <a href="#roadmap">Roadmap</a> ·
  <a href="#legal-notice">Legal</a> ·
  <a href="#license-and-credits">License</a>
</p>

> [!IMPORTANT]
> EmberTrigger is **early alpha**. Today it is a Cheat Engine table and a PCSX2 patch file; the standalone mod menu is planned. Several addresses are still unverified. Make a save state before using them.

## Features

| Feature | Details | State |
|---|---|---|
| Red Orbs and HP | Read, edit, freeze; `O` sets HP to 1000 | In the table |
| Devil Trigger | `P` sets both DT values | In the table |
| Weapons | Firearms (`]`) and forced Terra equip (`[`), US key layout | In the table |
| Noclip | Numpad `0` toggles, `8 2 4 6` move, `9 3` up and down, `+ -` speed | Experimental |
| Free camera | Numpad `.` toggles; the game still pulls the camera back | Experimental |
| Extras | Sword, gun and item slot values, door and menu values | Unverified |
| Visual patches | No borders, blur, shadow or cathedral light; hide world renderer | Unverified |

Entries labelled `RETAIL` in the table target another game version and are not expected to work on the trial.

## Known behaviors

### 999 Red Orbs: endless Devil Trigger

With the Red Orbs value (`EEMem + 0x85AF60`, 2 bytes) at **999 or higher**:

- Devil Trigger never runs out.
- Health keeps recovering. Dante **still takes damage**, so this is not invincibility.

The recovery is probably a side effect: Devil Trigger itself restores health while active. **Why the orb count affects the gauge is still unknown.** If you have investigated it, please open an issue.

## Get started

You need:

- [PCSX2](https://pcsx2.net/) 1.7 or newer
- [Cheat Engine](https://www.cheatengine.org/)
- **Your own legally obtained copy** of the game. None is provided here.

1. Start the game in PCSX2.
2. Attach Cheat Engine to the PCSX2 process.
3. Open `tables/DMC_Trial_Edition_completo.CT` and allow its Lua script if you want noclip.
4. Optional: copy `patches/SLPM-65023_97CB346A.pnach` into the PCSX2 `cheats` folder and enable it in the game properties. The expected CRC is `97CB346A`.

## How it works

PCSX2 1.7+ places the PS2 memory at a different host address on each system, and exports `EEMem` to locate it. Every entry is stored as an offset:

```text
host address = [EEMem] + PS2 offset
```

Older tables that use fixed `0x20xxxxxx` addresses can be ported by subtracting `0x20000000`.

```text
.
├── assets/     logo
├── patches/    PCSX2 .pnach
├── tables/     Cheat Engine table
├── LICENSE
└── README.md
```

## Roadmap

- [ ] Verify every address in game
- [ ] Standalone mod menu with a graphical interface
- [ ] Item and inventory editor
- [ ] Research room IDs to load unused maps
- [ ] Stop the game from overwriting the camera

## Contributing

Issues and pull requests are welcome. For a new address, include the PS2 offset, value type, how you found it and how to reproduce the effect.

Do not submit game files, disc images, BIOS files, executables, ripped assets or decompiled code.

## Legal notice

EmberTrigger is an **unofficial, non-commercial fan project**. It is **not affiliated with, sponsored or endorsed by Capcom** or Sony Interactive Entertainment. *Devil May Cry* and related names, characters and artwork belong to Capcom. *PlayStation* belongs to Sony Interactive Entertainment. Names are used only to identify compatibility.

This repository contains **no game source code, disc image, BIOS, game executable or extracted assets**. It holds memory offsets, scripts and small patch values that act on a copy you already own, inside an emulator.

The software is provided without warranty; use it at your own risk. If you are a rights holder and have a concern, please open an issue and it will be addressed promptly.

## License and credits

Original work in this repository is released under the [MIT License](LICENSE). The license does not cover third-party material or anything owned by Capcom.

- Visual patch codes are attributed to **Maori-Jigglypuff** (Savas Gürcebe), who published a `.pnach` for this build on the [PCSX2 forums](https://forums.pcsx2.net/Thread-Post-your-PCSX2-cheats-patches-here?page=405).
- Part of the table builds on community Cheat Engine tables whose authors are not yet identified. If one is yours, open an issue to be credited or to have it removed.
- The Red Orbs and HP offsets also appear in an ArtMoney Team table.

---

<p align="center"><sub>Made by <a href="https://github.com/DuanLeeDom">Duan Lee</a>.</sub></p>
