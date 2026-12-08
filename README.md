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

## Rex on `mini`

`mini` runs a shared Rex system service. From a client with Rex installed, save its SSH address once:

```sh
rex hosts add mini ssh://adhorodyski@mini/run/rex/server.sock
rex -S mini ls
```

SSH authenticates as `adhorodyski`; shared Rex sessions run as the `rex` system user.

## Tools

Shell: [Zsh](https://www.zsh.org/), [minimal](https://github.com/subnixr/minimal), [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions), [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

Editor: [Neovim](https://neovim.io/), [LazyVim](https://www.lazyvim.org/)

Git: [delta](https://github.com/dandavison/delta)

Node: [fnm](https://github.com/Schniz/fnm)

Harness: [Pi](https://pi.dev/)
