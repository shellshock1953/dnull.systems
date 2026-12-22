---
title: "Steam Deck as a retro console: RetroDECK + RomM"
summary: Turn a Steam Deck into a retro console that downloads games from your own RomM server with one press and syncs saves.
date: 2026-12-22
contents: true
---

What you end up with: your retro games show up right in the Steam library, download from your own server with one press, and some of their saves sync.

- **[RetroDECK](https://retrodeck.net)**: all the emulators in one app on the Steam Deck.
- **[RomM](https://romm.app)**: a server with your game collection, artwork and saves.
- **[Tender](https://github.com/danielcopper/romm-tender)**: a plugin that shows the RomM collection in Steam. It used to be called RomM Sync (`decky-romm-sync`).

No server of your own? Do step 1 and copy games to the Deck by hand, you don't need the rest. If a friend has the server, skip step 2 and ask them for its address and an invite.

> Checked with RetroDECK 0.10.10b, RomM 5.4.1 and SteamOS 3.9. The steps for Tender 0.33.1 come from its docs, and I haven't run them on a fresh Deck yet. Use copies of games you own and BIOS files from your own consoles.

## Step 1. RetroDECK {#retrodeck}

1. Power button → **Switch to Desktop**.
2. Open **Discover**, find **RetroDECK** and install it.
3. Launch it and choose where to keep games: internal storage or the SD card. Decide now, because changing it later means moving everything.
4. Open **RetroDECK Configurator** → **Steam Tools** → **Add RetroDECK to Steam**. RetroDECK is now in Gaming Mode too, with its controls set up.

From here everything lives in `~/retrodeck` (or on the SD card if you chose it):

| Folder | What's in it |
|---|---|
| `roms/<system>/` | games |
| `bios/` | console firmware |
| `saves/`, `states/` | saves and save states |

## Step 2. RomM server {#romm}

You need RomM **5.4.1 or newer**: Tender rejects older versions. Installation is covered in the [RomM docs](https://docs.romm.app/latest/install/docker-compose/).

Lay the files out like this, each system in its own folder:

```
library/
  roms/
    genesis/
    snes/
    psx/
  bios/
    psx/
    ps2/
```

Don't dump all BIOS files in one place: RomM tells the system by the folder name. The names are in the [platform list](https://docs.romm.app/latest/getting-started/folder-structure/). After adding files, scan the library.

**Give every player their own account.** On a shared one, saves overwrite each other. To invite someone: **Administration → Users → Invite**, role **User**. By default the link lasts 10 minutes.

The Deck has to be able to reach the server. If it is only available at home, new games and saves won't sync elsewhere, but what you already downloaded works. If you open the server to the internet, use HTTPS and strong passwords.

## Step 3. Decky Loader {#decky}

[Decky](https://decky.xyz) adds plugins to Gaming Mode. In Desktop Mode, open **Konsole**. If there is no sudo password yet, set one with `passwd`. Then:

```
curl -L https://github.com/SteamDeckHomebrew/decky-installer/releases/latest/download/install_release.sh | sh
```

Go back to Gaming Mode and press `...`: there should be a Decky tab with a plug icon.

## Step 4. The Tender plugin {#tender}

It isn't in the Decky store, so install it from a link.

1. `...` → **Decky** → gear → **General → Other** → turn on **Developer mode**.
2. **Developer** tab → **Install Plugin from URL**:

```
https://github.com/danielcopper/romm-tender/releases/download/tender-v0.33.1/Tender.zip
```

Newer versions are on the [releases page](https://github.com/danielcopper/romm-tender/releases). Take `Tender.zip`, not "Source code (zip)": the source archive has no built interface and the plugin silently does nothing. I've already fallen for that one.

## Step 5. Connect to RomM {#connect}

1. `...` → **Tender** → **Settings → Connections**. Enter the **RomM URL** and press **Sign in**. If you use SSO and have no RomM password, choose the **Pairing code** method.
2. **Settings → Emulator sources**: RetroDECK.
3. **Settings → Save Sync**: turn on **Enable Save Sync**.
4. **Library → Platforms**: turn on the systems you want. They all start off.
5. **Sync → Check for changes → Apply Sync**. The games appear in the Steam library.
6. For systems that need a BIOS: **Library → Platforms** → the system → **Download required for…**

Now open a game's page in Steam, press **Download**, then **Play**.

**Check the whole chain:** download a Genesis or GBA game that has its own save option (any RPG will do, most arcade-style games won't). Save in the game itself, not with `L4` + `R1`, quit, and see whether the save shows up on the game's page in RomM.

## Saves: what syncs {#saves}

| System | Saves in RomM |
|---|---|
| Genesis, SNES, NES, GBA, N64 | yes |
| PlayStation 1 | not yet, planned |
| PS2, PSP, Dreamcast | no |
| save states on any system | don't count on it |

Whatever doesn't sync exists only on your Deck. Before a reset or repair, copy `~/retrodeck/saves` and `~/retrodeck/states`. The full list is in the [Tender table](https://danielcopper.github.io/romm-tender/user-guide/save-sync-support-matrix/).

## Controls {#controls}

Pressing both sticks at once, `L3` + `R3`, always opens the RetroArch menu.

The other shortcuts need the RetroDECK controller template. Hold `L4` and press:

| Button | Action |
|---|---|
| `Y` | menu |
| `R1` / `L1` | save / load state |
| `R2` | fast-forward |
| `L2` | rewind |
| `Start` | quit the game |

If you started a game from its own Steam shortcut and `L4` does nothing, pick the template for it: game page → gamepad icon → **Controller Layouts → Templates** → the RetroDECK one for Steam Deck (Neptune).

## Making old games easier {#easier}

All of this is in **RetroDECK Configurator → Settings** and off by default:

- **Rewind**: take back a failed jump.
- **Quick Resume**: a game continues where you quit.
- **RetroAchievements**: achievements for old games. You need an account at [retroachievements.org](https://retroachievements.org) and must log in here: a login set up in RomM doesn't carry over. Leave **Hardcore Mode** off, because it blocks rewind, save states and cheats.

## If something breaks {#troubleshooting}

| Problem | What to do |
|---|---|
| The Decky tab is gone after a SteamOS update | Run the Decky installer again (step 3) |
| The log says `Stored token was minted for a different server` | The server address changed: sign in to Tender again |
| Tender is listed but doesn't open | The source archive was installed. Remove it and install `Tender.zip` |
| A game won't start and wants a BIOS | **RetroDECK Configurator → Tools → BIOS Checker** shows what is missing |
| You're upgrading the old RomM Sync to Tender | Settings don't carry over, so repeat step 5. Remove the old plugin only once a game's shortcut (**Properties → Shortcut → Target**) shows `~/.local/share/romm-tender/bin/`. Otherwise the games stop launching |

## Next {#next}

Once it all works, you can [play together over the internet](/en/steam-deck-retro-multiplayer).

## Sources {#sources}

[RetroDECK](https://retrodeck.readthedocs.io/en/latest/) · [RomM](https://docs.romm.app/latest/) · [Tender](https://danielcopper.github.io/romm-tender/)
