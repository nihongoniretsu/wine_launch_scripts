# Kara no Shoujo HD (殻ノ少女 HD) — Linux/Proton Setup

## Prerequisites

- **Proton Experimental** installed via Steam
- **winetricks** (`sudo apt install winetricks`)
- **Japanese locale** generated on your system (`ja_JP.UTF-8`)
  - Check: `locale -a | grep ja`
  - Generate if missing: `sudo locale-gen ja_JP.UTF-8`

## First-time setup

```sh
./setup.sh
```

This handles:
1. **CJK fonts** — installs Source Han Sans and other Japanese font replacements via `winetricks cjkfonts` (needed for in-game text rendering)
2. **d3dx9_43.dll** — the game engine (Himorogi.dll) requires this DirectX 9 library
3. **Japanese Windows locale** — sets the Wine registry codepage to 932 (Shift-JIS), without which the game reads garbled config values and crashes with invalid D3D9 texture dimensions

## Launch

```sh
./launch.sh
```

The game runs in a 1280x720 Wine virtual desktop using wined3d (not DXVK) with native d3dx9_43.

## Troubleshooting

- **Audio stuttering/cutting** — per the original readme, try changing your audio output from 48000Hz to 44100Hz
- **Black screen / texture errors** — make sure `setup.sh` was run and the Japanese locale registry was applied
- **Leftover processes** — if the game doesn't exit cleanly: `WINEPREFIX=~/.local/share/kara_no_shoujo_hd wineserver -k`
