# Dotfiles

[日本語版](README.jp.md) · [File and configuration guide (Japanese)](doc/arch.md) · [Neovim keybindings (Japanese)](config/nvim/manual.md)

These are my personal settings for a Linux desktop and development environment shared across several machines. The main tools are Hyprland, Waybar, Zsh, and Neovim. The repository also includes NixOS and Home Manager configurations, selected settings for Windows, and scripts for Termux.

## Where to make changes

| Task | Start here |
| --- | --- |
| Change Neovim keys or plugins | [Startup](config/nvim/init.lua) · [Keymaps](config/nvim/lua/keymaps/) · [Plugins](config/nvim/lua/plugins/) |
| Configure Hyprland displays or shortcuts | [Entry point](config/hypr/hyprland.lua) · [Per-host settings](config/hypr/host/) · [Shared settings](config/hypr/common/) |
| Customize the two Waybar panels and their colors | [Launch and reload](scripts/bin/autoreroad-waybar) · [Host directories](hosts/) under `<hostname>/waybar/` |
| Change shell startup or aliases | [Zsh](shell/zsh/.zshrc) · [PowerShell](shell/powershell/Microsoft.PowerShell_profile.ps1) · [Shared aliases and functions](shell/COMMON/) |
| Configure terminals and sessions | [Kitty](config/kitty/) · [WezTerm](config/wezterm/) · [tmux](tmux/tmux/.tmux.conf) |
| Find a custom command | [Commands](scripts/bin/) · [Application scripts](scripts/app/) · [Shared helpers](scripts/lib/) · [Termux](scripts/termux/) |
| Convert Markdown to PDF | [md2pdf](scripts/bin/md2pdf) · [Fonts and templates](config/md2pdf/) · [Typst packages](share/typst/) |
| Change the system or installed packages | [Flake](flake.nix) · [NixOS](nix/nixos/) · [Home Manager](nix/home-manager/home.nix) · [Flatpak](packages/flatpak/) |

[doc/arch.md](doc/arch.md) describes each file, the order in which settings load, and how the installation methods differ.

## Before you install

The installers and several startup scripts refer directly to `$HOME/Dotfiles`. For a new checkout, use the following location.

```bash
git clone https://github.com/liar2357/Dotfiles.git "$HOME/Dotfiles"
cd "$HOME/Dotfiles"
```

If you work in another checkout, check which copy `~/Dotfiles` points to. Running `Install.sh` from another directory still creates links to `~/Dotfiles`.

- **Zsh** reads `hosts/$HOST/zsh/zshrc.sh` unless `CONTAINER_ID` is nonempty, in which case it reads `hosts/distrobox/zsh/zshrc.sh`. Shared aliases and functions load afterward.
- **Hyprland** uses `hostname` to select the Lua settings for `ALPG-2512` or `NLCP-2602`, then loads the shared settings. Waybar reads `top.jsonc`, `bottom.jsonc`, and `style.css` from `hosts/<hostname>/waybar/`.

## Installation

### Create symbolic links on Linux

[Install.sh](Install.sh) links application settings, Zsh and its theme, tmux, Typst resources, and custom commands. Install the applications and external tools you need separately.

> **Review the destinations before running the script.** The [link helper](scripts/lib/safe-symlink.sh) moves existing files and directories to timestamped backup paths. This includes the **entire `~/.local/bin` directory**. Commands previously in that directory will no longer be available at their old paths.

```bash
cd "$HOME/Dotfiles"
bash Install.sh
ls -ld ~/.config/nvim ~/.zshrc ~/.tmux.conf ~/.local/bin
```

To deploy a new directory under `config/`, add it to the explicit list of links in `Install.sh`.

### Use NixOS or Home Manager

[flake.nix](flake.nix) defines the following configurations. Run `nix flake show .` to inspect the outputs.

| Output | Scope |
| --- | --- |
| `nixosConfigurations.NLCP-2602` | Host configuration including hardware settings, system packages, Nextcloud, and Home Manager |
| `homeConfigurations.raia` | Standalone user configuration for `x86_64-linux` with home directory `/home/raia` |

Review the hostname, username, home directory, and [hardware settings](nix/nixos/hardware-configuration.nix) before applying either configuration. Home Manager and `Install.sh` share many destinations. Use only one manager per path. Only `Install.sh` links Ranger, Sway, the Zsh theme, and tmux.

### Use selected settings on Windows

[Install-win.ps1](Install-win.ps1) links the PowerShell `$PROFILE`, `~/AppData/Local/nvim`, and `~/AppData/Roaming/fastfetch`. It attempts to move existing destinations to fixed `.bak` paths. Check for previous backups and make sure you can create symbolic links before running it.

## Neovim

| Command | Configuration |
| --- | --- |
| `nvim` | [Full configuration](config/nvim/) with lazy.nvim. The initial plugin download needs Git and network access. |
| `NVIM_APPNAME=nvim-lite nvim` | [Lightweight configuration](config/nvim-lite/) with its own basic settings and keymaps. |

In the full configuration, press `Space f` and pause for about 300 ms to see hints in Japanese. Press `Space f k` to search for a substring in the Japanese descriptions. Move through matches with `Ctrl+n` / `Ctrl+p`. **Enter immediately runs the selected action.** Press Esc to close the search without running anything. In Insert mode, Space inserts a space.

See the [keybinding guide](config/nvim/manual.md) and [language server and formatter notes](notes/lsp-and-formatter.md) for details.
