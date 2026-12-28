# My dotfiles

My setup for macOS, Linux and Windows: zsh, Neovim, tmux, git, Kanata and [Claude Code](https://code.claude.com/docs).

On macOS and Linux, the files are linked into the home folder with [stow](https://www.gnu.org/software/stow/):

```bash
git clone https://github.com/accoumar12/dotfiles.git ~/dotfiles
cd ~/dotfiles && stow .
```

## Coding agents

- [`tasks`](.scripts/bin/tasks): one list of my Claude Code sessions and their pull requests. Needs `claude` and `gh`.
- [`.claude/settings.json`](.claude/settings.json): my Claude Code settings, with a [sound](.claude/sounds) when an agent finishes or needs me.
- [`AGENTS.md`](AGENTS.md): my instructions for all agents.

## Mac settings

### Kanata

```bash
brew install kanata
sudo bash setup/mac/install_kanata_daemons.sh
```

[Kanata](https://github.com/jtroo/kanata) needs the Karabiner VirtualHIDDevice daemon, and both run as root at boot. If Homebrew installed its own daemon, disable it first: `sudo launchctl bootout system /Library/LaunchDaemons/homebrew.mxcl.kanata.plist`.

Then allow `kanata` in System Settings, Privacy & Security, Input Monitoring. Logs are in `/var/log/kanata.log`. After editing a plist, run the script again.

## Linux settings

### General

Run the [installation script](setup/install.sh), or [this one](setup/install_px.sh) on a machine without sudo.

### Kanata

Follow [this guide](https://github.com/jtroo/kanata/discussions/130). I use a system-wide service, in `/lib/systemd/system/kanata.service`:

```ini
[Unit]
Description=Kanata keyboard remapper
Documentation=https://github.com/jtroo/kanata

[Service]
Type=simple
ExecStart=/home/user/.cargo/bin/kanata --cfg /home/user/.config/kanata/kanata.kbd
Restart=no

[Install]
WantedBy=default.target
```

```bash
sudo systemctl daemon-reload # after changing the service file
sudo systemctl enable --now kanata
```

## Windows settings

### Kanata and GlazeWM

Press Win + R, type `shell:startup`, and add the scripts that launch [Kanata](setup/windows/launch_kanata.bat) and [GlazeWM](setup/windows/launch_glazewm.bat).

In the [GlazeWM](https://github.com/glzr-io/glazewm) config, moving browser tabs automatically to their workspace makes Windows buggy.

### Windows Terminal

Install [Windows Terminal](https://github.com/microsoft/terminal) and use [these settings](.config/windows_terminal/settings.json).

### Keyboard layout

Switch between layouts with Windows key + space. Disable the Tab + Shift shortcut in the settings, since it conflicts with the i3 bindings.

### Misc

Set the language to English, turn on dark mode and hide the taskbar.

## Credits

The Neovim config is based on [jdhao/nvim-config](https://github.com/jdhao/nvim-config).
