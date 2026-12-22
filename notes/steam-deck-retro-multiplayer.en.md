---
title: Retro games for two over the internet on two Steam Decks
summary: Set up RetroDECK on two Steam Decks and play Genesis or PSP games together over the internet, with no VPN and no port forwarding.
date: 2026-12-22
contents: true
---

Two people, two Steam Decks, and a childhood game you want to finish together from different cities. You need no VPN, port forwarding or router changes: the game goes through a public relay server.

Follow the steps at the same time, ideally on a voice call. The **host** creates the game and the **guest** joins it. Decide now who is who.

> These steps come from the official docs and were checked against the settings of RetroDECK 0.10.10b. A full session between two Decks has not been tested yet. I'll update this once we have played.

## What works online {#systems}

| System | Online | What it feels like |
|---|---|---|
| Sega Genesis / Mega Drive | yes, start here | one shared screen, like two gamepads on one console |
| PSP | depends on the game | a screen each, like two PSPs side by side |
| PlayStation 1 | experimental | one shared screen, may be slow |
| Dreamcast | no | |

Genesis co-op games are a good first try: *Contra: Hard Corps*, *Gunstar Heroes*, *Streets of Rage 2*.

## Step 1. RetroDECK (both) {#retrodeck}

RetroDECK bundles all the emulators you need in one app.

1. Power button → **Switch to Desktop**.
2. Open **Discover**, find **RetroDECK** and install it.
3. Launch it once and choose where to keep games: internal storage or the SD card. Moving them later takes longer.
4. Compare versions. Open **Konsole** and run:

```
flatpak info net.retrodeck.retrodeck | grep Version
```

The versions must **match**. If they don't, update RetroDECK in Discover on both Decks.

## Step 2. The same game on both Decks {#game}

The game file must be identical to the byte: same game, same region, same dump. Use copies of games you own.

**Option A: copy it by hand.** Put the file in the system's folder on both Decks, for example:

```
~/retrodeck/roms/genesis/
```

The game then shows up in RetroDECK.

**Option B: a shared RomM server.** If one of you runs a [RomM](https://romm.app) server, you can download games from it right in Gaming Mode. Setup is [at the end](#romm). The files are then certain to match.

To check, compare checksums in Konsole:

```
sha256sum ~/retrodeck/roms/genesis/*
```

## Step 3. Genesis: one-time setup {#genesis-setup}

Start any Genesis game. `L4` + `X` opens the RetroArch menu, and `B` from there goes to the main menu.

**Both:**

1. **Settings → User → Username**: pick different names. RetroDECK gives everyone the same one, `RetroDECK`.

**Host only**, in **Settings → Network**:

2. **Use Relay Server**: ON.
3. **Relay Server Location**: pick the nearest. In Europe that is **Madrid**. The default is New York, which adds lag there.
4. **Publicly Announce Netplay**: ON. This is how the guest finds you in the list.
5. **Server Password**: make one up and tell the guest. Without it anyone can join.

**Both** save the settings:

6. **Main Menu → Configuration File → Save Current Configuration**.

## Step 4. Genesis: play {#genesis-play}

1. **Both** start the same game.
2. **Host**: menu → **Netplay** → **Start Netplay Host**.
3. **Guest**: menu → **Netplay** → **Refresh Netplay Host List** → the host's name → password.
4. The host is player one, the guest is player two. Choose the two-player mode in the game.
5. To finish, the host opens **Netplay** → **Stop Netplay Host**.

During play only the host can load a save state or restart the game. Leave rewind, fast-forward and cheats alone.

## PSP: ad hoc play {#psp}

The game needs an ad hoc multiplayer mode, for example *Call of Duty: Roads to Victory*. Not every such game runs well in the emulator.

**Both** start the game and open the PPSSPP menu → **Settings → Networking**:

1. **Enable networking/WLAN**: ON. RetroDECK ships with it off.
2. **Nickname**: different.
3. **Ad hoc server**: the same on both, for example `socom.cc` (France, the default).
4. **Try to use server-provided packet relay**: ON.
5. **Port offset**: `10000` on both (the default).
6. Restart the game. In its multiplayer menu one player creates a room and the other joins.

## If it doesn't work {#troubleshooting}

| Problem | Try |
|---|---|
| The guest can't see the host | Host: check **Use Relay Server** and **Publicly Announce Netplay**, then host again. Guest: refresh the list |
| Connection refused, or the games drift apart | Compare RetroDECK versions and the game file's checksums |
| The guest controls nothing | Guest: **Settings → User Interface → Show Advanced Settings** ON, then **Settings → Network → Request Device 2** ON |
| Stutter | Move closer to the router or use a cable. Then raise **Settings → Network → Input Latency Frames** by 1–2: smoother, but controls respond slightly later |
| PSP players don't see each other | Same server and port offset, different nicknames, networking on for both |

## Extra: games from your own RomM server {#romm}

[RomM](https://romm.app) keeps a game collection on your server, and the [Tender](https://github.com/danielcopper/romm-tender) plugin shows it in the Steam library. Games download with one press and some saves sync.

### Server owner {#romm-server}

You need RomM 5.4.1 or newer. Give your friend a separate account: **Administration → Users → Invite**, role **User**. By default the link lasts 10 minutes. Don't share one account: your saves would overwrite each other.

### On the Steam Deck {#romm-deck}

1. Install [Decky Loader](https://decky.xyz). In Desktop Mode, open Konsole. If there is no sudo password yet, set one with `passwd`. Then:

```
curl -L https://github.com/SteamDeckHomebrew/decky-installer/releases/latest/download/install_release.sh | sh
```

2. Back in Gaming Mode: `...` button → **Decky** → gear → **General → Other** → turn on **Developer mode**.
3. **Developer** tab → **Install Plugin from URL**:

```
https://github.com/danielcopper/romm-tender/releases/download/tender-v0.33.1/Tender.zip
```

4. `...` → **Tender** → **Settings → Connections**: enter the server address (its owner will give it to you), then **Sign in**.
5. **Settings → Emulator sources**: RetroDECK. **Settings → Save Sync**: **Enable Save Sync**.
6. **Library → Platforms**: turn on the systems you want.
7. **Sync → Check for changes → Apply Sync**. The games appear in the Steam library.
8. Open a game's page, press **Download**, then **Play**.

Saves sync for Genesis, SNES, NES, GBA and N64. For PS1, PS2, PSP and Dreamcast they stay on the Deck, so copy `~/retrodeck/saves` and `~/retrodeck/states` before resetting it.

If a SteamOS update removes the Decky tab, run its installer again.

## Sources {#sources}

[RetroArch netplay](https://docs.libretro.com/guides/netplay-getting-started/) · [RetroArch netplay FAQ](https://docs.libretro.com/guides/netplay-faq/) · [PPSSPP multiplayer](https://www.ppsspp.org/docs/multiplayer/how-to-play/) · [Tender](https://danielcopper.github.io/romm-tender/)
