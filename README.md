# dotfiles

## Prerequisites

This project uses [`nix`](https://nix.dev/). It comes preinstalled on NixOS, otherwise install it following [these guides](https://nix.dev/install-nix#install-nix).

If you want to run NixOS, this guide assumes it's preinstalled with a GUI installer ISO.

## Getting started

### 1. Clone this repository

```sh
git clone https://github.com/adhorodyski/dotfiles.git ~/dotfiles
```

### 2. Build and activate

**macOS** (`nix-darwin`) `macbook`:

```sh
cd ~/dotfiles
nix --extra-experimental-features "nix-command flakes" \
  build .#darwinConfigurations.macbook.system
sudo ./result/sw/bin/darwin-rebuild switch --flake .#macbook
```

**NixOS** `mini`:

```sh
cd ~/dotfiles
cp /etc/nixos/hardware-configuration.nix hosts/mini/hardware.nix
sudo nixos-rebuild switch --flake .#mini
```

## Rebuilds

Use the `nix-rebuild` alias.

## Where settings live

- `flake.nix` pins dependencies and wires up NixOS, nix-darwin, and Home Manager.
- `hosts/mini/` and `hosts/macbook/` hold machine-specific settings. `hosts/mini/home.nix` is only for the Linux desktop.
- `modules/home/` holds user configuration shared by both machines; `.config/` holds native app config files.

## Tools

Terminal: [Ghostty](https://ghostty.org/)

Shell: [Zsh](https://www.zsh.org/), [minimal](https://github.com/subnixr/minimal), [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions), [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

Editor: [Neovim](https://neovim.io/), [LazyVim](https://www.lazyvim.org/), [Zenbones](https://github.com/zenbones-theme/zenbones.nvim)

Git: [delta](https://github.com/dandavison/delta)

Node: [fnm](https://github.com/Schniz/fnm)

Harness: [Pi](https://pi.dev/)
