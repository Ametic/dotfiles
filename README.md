# Ametic's NixOS Dotfiles
My personal dotfiles that i'm using on my daily PC.
Uses some parts from other configurations mentioned in **Credits**.

> [!IMPORTANT]  
> These dotfiles are fitted only for my needs, check every file before using it.

#### Usage
This is a flake-based NixOS configuration with two hosts: `desktop` and `x270`. Start from a working NixOS installation.

1. Enter a shell with git and an editor:
   ```
   nix-shell -p git vim
   ```
2. Clone the repository:
   ```
   git clone https://github.com/Ametic/dotfiles ~/nixos-config
   cd ~/nixos-config
   ```
3. Replace the username. The username `jakub` is set in `flake.nix` (`username = "jakub";`) and may also appear in other files, so search for it and replace it with yours:
   ```
   grep -rn jakub .
   ```
4. Generate the hardware configuration for the host you are installing (`desktop` or `x270`):
   ```
   nixos-generate-config --show-hardware-config > hosts/desktop/hardware.nix
   ```
5. Enable flakes for the first build and apply the configuration:
   ```
   export NIX_CONFIG="experimental-features = nix-command flakes"
   sudo nixos-rebuild switch --flake .#desktop
   ```
   Use `.#x270` for the laptop.
6. After the first build, use the `fr` alias to rebuild. It runs `nh os switch --hostname <host>`.

#### Credits
- [Zaney](https://gitlab.com/Zaney/) - [ZaneyOS](https://gitlab.com/Zaney/zaneyos)
- [anmaro](https://github.com/annmaro) - [hyprnix](https://github.com/annmaro/hyprnix/)
