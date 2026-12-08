# dotfiles

## Prerequisites

This project uses [`nix`](https://nix.dev/). It comes preinstalled on NixOS, otherwise install it following [these guides](https://nix.dev/install-nix#install-nix).

The `mini` setup assumes NixOS is already installed. No desktop is required.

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

**NixOS** `mini` (headless):

Services start at boot without a login. Use Tailscale SSH for administration
once the machine is enrolled and your tailnet policy allows access. A local
text console remains available for setup and recovery.

```sh
cd ~/dotfiles
cp /etc/nixos/hardware-configuration.nix hosts/mini/hardware.nix
nix build .#nixosConfigurations.mini.config.system.build.toplevel --no-link
sudo nixos-rebuild switch --flake .#mini
```

## Rebuilds

Use the `nix-rebuild` alias.

## Tools

Shell: [Zsh](https://www.zsh.org/), [minimal](https://github.com/subnixr/minimal), [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions), [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

Editor: [Neovim](https://neovim.io/), [LazyVim](https://www.lazyvim.org/)

Git: [delta](https://github.com/dandavison/delta)

Node: [fnm](https://github.com/Schniz/fnm)

Harness: [Pi](https://pi.dev/)
