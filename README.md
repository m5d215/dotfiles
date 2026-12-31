# dotfiles

## Installation

```sh
curl -sSfL https://channels.nixos.org/nix-latest/nix-installer | sh -s -- install --enable-flakes

git clone https://github.com/m5d215/dotfiles.git ~/src/github.com/m5d215/dotfiles
cd ~/src/github.com/m5d215/dotfiles

# macOS
nix run home-manager/release-26.11 -- switch --impure --flake .#mac

# Windows
powershell -Command Start-Process -Verb runas install.bat
```

## Update

Edits in `src/` take effect immediately. After changing anything else:

```sh
home-manager switch --impure --flake .#mac
```
