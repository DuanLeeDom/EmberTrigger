<p align="center">
  <img src="assets/EmberTrigger.png" width="220" alt="EmberTrigger logo: a winged fire sword behind green and red lettering">
</p>

<h1 align="center">EmberTrigger</h1>

<p align="center">
  <b>Every version. Every byte that matters.</b><br>
  An open source research and debugging project for <i>Devil May Cry</i> (2001):<br>
  every PlayStation 2 release and the HD Collection on Steam.
</p>

<p align="center">
  <img alt="Primary focus: SLPM-65023" src="https://img.shields.io/badge/primary%20focus-SLPM--65023-8b0000?style=flat-square">
  <img alt="Targets: PS2 and Steam" src="https://img.shields.io/badge/targets-PS2%20%2B%20Steam-1f6feb?style=flat-square">
  <img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-3a3a3a?style=flat-square">
  <img alt="Status: early alpha" src="https://img.shields.io/badge/status-early%20alpha-d69e2e?style=flat-square">
</p>

<p align="center">
  <a href="#primary-focus">Focus</a> ·
  <a href="#scope">Scope</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="#roadmap">Roadmap</a> ·
  <a href="docs/RESEARCH-GUIDE.md">Research guide</a> ·
  <a href="#legal-notice">Legal</a>
</p>

> [!IMPORTANT]
> EmberTrigger is **early alpha**. It currently provides research tables and a patch file. The mod menu has not been built yet, and most versions have not been studied.

## Primary focus

**Devil May Cry Trial Edition (`SLPM-65023`), running on PCSX2.**

It is the earliest public build this project works with, which makes it a valuable window into the game before release. It may still hold unused or unfinished content that has not been documented, and finding it is the first goal:

- unused maps, rooms and items;
- debug functions and leftover settings;
- memory that controls the player, camera, inventory and game state.

These are research targets, not confirmed discoveries. Features and findings are documented in [`tables/SLPM-65023/`](tables/SLPM-65023/).

## Project goal

1. **Explore** the Trial Edition in depth.
2. **Extend** the research to every PlayStation 2 release and the Steam HD Collection.
3. **Document** each finding, one table per version, with a clear verification status.
4. **Build a mod menu** with debugging tools, on top of verified findings only.

## Scope

The `tables/` folder is centred on **all PlayStation 2 versions of Devil May Cry** and the **HD Collection PC release on Steam**.

| Coverage | Research tables | Future mod menu |
|---|---|---|
| PlayStation 2, all versions | Core scope | **Yes** |
| HD Collection, PC (Steam) | Core scope | **Yes** |
| HD Collection, consoles | Community contributions welcome | No |

### PlayStation 2

| Serial / folder | Edition | Region | Status |
|---|---|---|---|
| [SLPM-65023](tables/SLPM-65023/) | Trial Edition (Taikenban) | Japan | In research |
| [SLPM-61008](tables/SLPM-61008/) | Trial Edition Ver. 2 (Taikenban 1) | Japan | Not started |
| [SLPM-61010](tables/SLPM-61010/) | Trial Edition Ver. 2 (Taikenban 2) | Japan | Not started |
| [SLUS-29009](tables/SLUS-29009/) | Demo | North America | Not started |
| [SLED-50359](tables/SLED-50359/) | Demo | Europe | Not started |
| [SLPM-65038](tables/SLPM-65038/) | Original retail | Japan | Not started |
| [SLUS-20216](tables/SLUS-20216/) | Original retail | North America | Early research |
| [SLES-50358](tables/SLES-50358/) | Original retail (multi-language) | Europe | Not started |
| [SLPM-67502](tables/SLPM-67502/) | Korean retail | Korea | Not started |
| [SLPM-66502](tables/SLPM-66502/) | Mega Hits! reissue | Japan | Not started |
| [SLPM-74230](tables/SLPM-74230/) | PlayStation 2 the Best reissue | Japan | Not started |

### HD Collection on Steam

| Folder | Edition | Platform | Status |
|---|---|---|---|
| [HD-Collection-Steam](tables/HD-Collection-Steam/) | HD Collection (2018) | PC (Steam) | Not started |

The Steam release is a different program: PS2 addresses are not expected to work on it, and it needs its own research.

### Other platforms

Tables for these may be added to the repository. **The mod menu will not support them.**

| Folder | Edition | Platform | Status |
|---|---|---|---|
| [HD-Collection-PS3](tables/HD-Collection-PS3/) | HD Collection (2012) | PlayStation 3 | Not started |
| [HD-Collection-X360](tables/HD-Collection-X360/) | HD Collection (2012) | Xbox 360 | Not started |
| [HD-Collection-PS4](tables/HD-Collection-PS4/) | HD Collection (2018) | PlayStation 4 | Not started |
| [HD-Collection-XOne](tables/HD-Collection-XOne/) | HD Collection (2018) | Xbox One | Not started |

If a release or revision is missing, please open an issue.

## Get started

You need [PCSX2](https://pcsx2.net/) 1.7 or newer, [Cheat Engine](https://www.cheatengine.org/) and **your own legally obtained copy** of the game.

1. Start the game and attach Cheat Engine to the PCSX2 process.
2. Open the table from the folder matching **your game serial**, for example [`tables/SLPM-65023/`](tables/SLPM-65023/).
3. Allow the table's Lua scripts if you want to use them. Read a script before running it.
4. Optional, Trial Edition only: copy [`patches/SLPM-65023_97CB346A.pnach`](patches/) into the PCSX2 `cheats` folder. The expected CRC is `97CB346A`.

## Repository layout

```text
.
├── assets/     logo
├── docs/       research guide and notes
├── patches/    PCSX2 .pnach files
├── tables/     one folder per game version
├── LICENSE
└── README.md
```

## Roadmap

- [ ] Verify every Trial Edition address
- [ ] Search the Trial Edition for unused content and debug functions
- [ ] Stop the game from overwriting the camera
- [ ] Map inventory and item IDs
- [ ] Study the remaining trials and demos
- [ ] Study the retail releases and reissues
- [ ] Study the HD Collection on Steam
- [ ] Publish a cross-version comparison
- [ ] Build the mod menu for PlayStation 2 and Steam

## Contributing

Pull requests and issues are welcome. Follow the [research guide](docs/RESEARCH-GUIDE.md). Do not submit game files, disc images, BIOS files, executables, ripped assets or decompiled code.

## Legal notice

EmberTrigger is an **unofficial, non-commercial fan project**. It is **not affiliated with, sponsored or endorsed by Capcom** or Sony Interactive Entertainment. *Devil May Cry* and related names, characters and artwork belong to Capcom. *PlayStation* belongs to Sony Interactive Entertainment. Names are used only to identify compatibility.

This repository contains **no game source code, disc image, BIOS, game executable or extracted assets**. It holds memory offsets, scripts and small patch values that act on a copy you already own, inside an emulator or on hardware you own.

The software is provided without warranty; use it at your own risk. If you are a rights holder and have a concern, please open an issue and it will be addressed promptly.

## License and credits

Original work in this repository is released under the [MIT License](LICENSE). The license does not cover third-party material or anything owned by Capcom.

- Visual patch codes are attributed to **Maori-Jigglypuff** (Savas Gürcebe), who published a `.pnach` for this build on the [PCSX2 forums](https://forums.pcsx2.net/Thread-Post-your-PCSX2-cheats-patches-here?page=405).
- Part of the table builds on community Cheat Engine tables whose authors are not yet identified. If one is yours, open an issue to be credited or to have it removed.
- The Red Orbs and HP offsets also appear in an ArtMoney Team table.

---

<p align="center"><sub>Made by <a href="https://github.com/DuanLeeDom">Duan Lee</a>.</sub></p>
