# Xi4Dps5 — running the XiRo games through KytyPS5

Xi4Dps5 is Xi's fork of [KytyPS5](https://github.com/KytyPS5/KytyPS5), a PS5 translation layer
for Windows, Linux and macOS. The emulator itself is upstream KytyPS5, unchanged: the fork's
`main` branch is kept identical to `KytyPS5/KytyPS5:main`. This `xi4d/` folder adds the game
folders and start scripts for Xi's four games:

| Folder | Game | Title ID |
|---|---|---|
| `games/XiWorld`  | XiWorld | XIWO00001 |
| `games/Lantern`  | XiRo: Lantern Over Victoria | XIRO00001 |
| `games/Redline`  | XiRo: Redline | REDL00001 |
| `games/Sentinel` | XiRo: Sentinel | SENT00001 |

Each folder already holds `sce_sys/param.json` (title, title ID, required system software 9.00).
**None of them holds an `eboot.bin` yet**: there is no PS5 build of any of the four games so far.
The Dec 10 port scaffolds (`King-Ximan/XiWorld-PS4`, `King-Ximan/XiRo-Lantern-PS4`) are PS4
OpenOrbis Stage 0 scaffolds for GoldHEN, and their build outputs were never committed.

## Game folder layout

KytyPS5 starts a game from a folder whose root holds `eboot.bin`, the same layout as a PS5
game's `app0`:

```
XiWorld/
  eboot.bin              the game's PS5 executable (SELF or plain ELF), required
  sce_sys/param.json     title, title ID, system software version (supplied here)
  sce_module/            only if the build ships its own .prx modules (libc.prx is loaded first if present)
  ...                    any other data the game reads from /app0
```

A `.zar` ZArchive whose root holds `eboot.bin` works too. KytyPS5 needs no PS5 firmware, system
files or keys: the system libraries are implemented inside the emulator.

## Loading a game

**Launcher (all systems).** Run `kyty_launcher` (`kyty_launcher.exe` on Windows, `KytyPS5.app` on
macOS). On first start, open the global settings, add the `xi4d/games` folder as a game folder,
and the launcher lists every subfolder that has an `eboot.bin`, with the title from its
`param.json`. Pick the game and press Run.

**Start script.**

```bat
xi4d\Run-XiRo-Game.cmd XiWorld
xi4d\Run-XiRo-Game.cmd "D:\Games\MyBuild" --fullscreen
xi4d\Run-XiRo-Game.cmd --list
```

```sh
./xi4d/run-xiro-game.sh XiWorld
./xi4d/run-xiro-game.sh --list
```

The script checks the folder first and says plainly when `eboot.bin` is missing (exit code 2).
Anything after the game name goes to `kyty_emulator` (`--fullscreen`, `--hdr`, `--vr`, ...;
`kyty_emulator --help` lists them).

**Directly.** `kyty_emulator --game <folder>`.

## Requirements

- A Vulkan 1.3 GPU with a current driver (Windows 10 1803+ or a current Linux; macOS on Apple
  Silicon through Rosetta 2 and the bundled MoltenVK).
- x86-64 PC. Game saves, settings and logs are written next to the emulator, so keep the folder
  writable.

## What is and is not tested

- Builds come from this fork's GitHub Actions (`build.yml`, unchanged from upstream), and
  `xi4d-package.yml` starts each build on a clean runner (`kyty_emulator --help`, the launcher
  for 15 seconds with no screen, and the start script on an empty game folder).
- No XiRo game has run through KytyPS5 yet, because no PS5 `eboot.bin` exists for them.
- PSVR2 is not set up for these games (`attribute3` VR bits are 0).
