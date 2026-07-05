# 🎰 iOSUNIX

> Debian-based UTM system for iOS — cyberpunk slot machine vibe
> Inspired by [ds.digitalslayer.com](https://ds.digitalslayer.com)

## What is it?

A full Debian ARM64 VM configured with custom MOTD, neon bash prompt, `jackpot` command, cmatrix aliases, and nginx landing page. Designed to run inside **UTM** on iPhone/iPad.

## Deploy on iOS (UTM)

1. **Install UTM** via [AltStore](https://altstore.io) / [SideStore](https://sidestore.io) / TrollStore
2. **Create VM:**
   - Architecture: ARM64 (Virtualize)
   - OS: Linux → Debian
   - RAM: ~20% of device RAM (e.g., 1.6GB on 8GB iPad)
   - Storage: 8GB+ minimum
3. **Boot Debian netinst ISO** and either:
   - Use the preseed for automated install (host `iosunix-preseed.cfg` on a server and add `auto url=...` at boot)
   - Or install manually, then run the setup script as root
4. **Run:** `sudo bash iosunix-setup.sh`
5. **Reboot** — enjoy the slot-machine MOTD and neon prompt

## Features

| Feature | Command |
|---------|---------|
| 🎰 Random slot fortune | `jackpot` |
| 🟢 Cyan matrix rain | `matrix` |
| 🔴 Red hellfire matrix | `hellfire` |
| ⚪ White diamond matrix | `diamond` |
| 🎰 Alias for jackpot | `slots` |
| 🌐 Local web server | `http://localhost` (nginx) |

## Pre-installed

`neofetch` `cmatrix` `htop` `btop` `irssi` `weechat` `figlet` `lolcat` `fortune` `cowsay` `zsh` `fish` `tmux` `vim` `nano` `python3` `nodejs` `build-essential`

## Default Credentials

| User | Password |
|------|----------|
| root | `iosunix777` |
| slayer | `neon777` |

## Files

| File | Purpose |
|------|---------|
| `iosunix-preseed.cfg` | Debian automated install config |
| `iosunix-setup.sh` | Post-install branding & packages |

## Screenshot

```
     ██╗ ██████╗ ███████╗██╗   ██╗███╗   ██╗██╗██╗  ██╗
     ██║██╔═══██╗██╔════╝██║   ██║████╗  ██║██║╚██╗██╔╝
     ██║██║   ██║███████╗██║   ██║██╔██╗ ██║██║ ╚███╔╝
     ██║██║   ██║╚════██║██║   ██║██║╚██╗██║██║ ██╔██╗
     ██║╚██████╔╝███████║╚██████╔╝██║ ╚████║██║██╔╝ ██╗
     ╚═╝ ╚═════╝ ╚══════╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝
         ⚡ POWERED BY ds.digitalslayer.com ⚡
```

## License

MIT
