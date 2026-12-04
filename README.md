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

## Remote access to `mini`

After applying the NixOS configuration, enroll `mini` in your tailnet once:

```sh
sudo tailscale up --ssh
```

Open the sign-in link printed by the command. From a device connected to the same tailnet with MagicDNS enabled, use `ssh adhorodyski@mini` for the terminal or `http://mini:8123` in a browser for Home Assistant. For SSH, the tailnet policy must allow both TCP port 22 and Tailscale SSH for the `adhorodyski` account. With the default SSH rule, sign in on both devices as the owner of `mini` in Tailscale.

Tailscale starts automatically when NixOS boots. Home Assistant's port `8123` is allowed on the Tailscale interface, so use the tailnet address at home too. To check remote access, reboot `mini` and try both addresses from another network, such as a phone on cellular data with Tailscale connected.

## Rebuilds

Use the `nix-rebuild` alias.

## Tools

Terminal: [Ghostty](https://ghostty.org/)

Shell: [Zsh](https://www.zsh.org/), [minimal](https://github.com/subnixr/minimal), [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions), [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

Editor: [Neovim](https://neovim.io/), [LazyVim](https://www.lazyvim.org/), [Zenbones](https://github.com/zenbones-theme/zenbones.nvim)

Git: [delta](https://github.com/dandavison/delta)

Node: [fnm](https://github.com/Schniz/fnm)

Harness: [Pi](https://pi.dev/)
