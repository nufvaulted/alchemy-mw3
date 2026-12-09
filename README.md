# Alchemy MW3

Alchemy is a MW3 trickshot menu by **@nuf** for Plutonium IW5, played offline in LAN mode.

## Install

1. Install [Plutonium](https://plutonium.pw) and open it once, so it downloads its files.
2. Download **[Alchemy Launcher.exe](https://github.com/nufvaulted/alchemy-mw3/raw/main/release/L/Alchemy%20Launcher.exe)**.
   Put it in its own folder, for example `Desktop\Alchemy Launcher`.
   
   2.5 install plutonium-bootstrapper-lan and install it in AppData\Local\Plutonium\bin
3. Open it and fill in:
   - **name**
   - **clan tag** (optional)
   - **game folder**: your MW3 install folder, the one with `iw5mp.exe` in it.

   Leave **launch file** empty.
4. Open **SETTINGS**, paste your **launcher key** (get one from @nuf) and press **SAVE**.
   A key works on one PC.
5. Press **PLAY**. The first time, it downloads and installs everything:
   - the menu
   - the Alchemy DLL
   - the intro
   - the menu background

## Updates

Every time you press PLAY, the launcher checks for updates. It downloads only the files that changed, checks each one, and then starts the game. The files it replaces are saved in `update_backup\`, next to the launcher.

## Notes

- **Windows warning:** Windows may warn about the launcher because it isn't signed. Click "More info" → "Run anyway".
- **Before playing online:** Alchemy puts `d3d9.dll` in your MW3 folder. Remove that file before you play online through the normal Plutonium launcher.
