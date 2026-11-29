##  Dotfiles of NixOS

![desktop](./img/screenshot.webp)

## Components

|                                                                | NixOS(Wayland)                                                                                                      |
| -------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| **Bootloader**                                                 | [Limine][Limine]                                                                                                    |
| **Filesystem & Encryption**                                    | tmpfs as `/`, [Btrfs][Btrfs] subvolumes on a [LUKS][LUKS] encrypted partition                                       |
| **Wayland Compositer**                                         | [Hyprland][Hyprland]                                                                                                |
| **Desktop Shell**                                              | [DankMaterialShell][DankMaterialShell]                                                                              |
| **Input Method Framework**                                     | [Fcitx5][Fcitx5] + [Hazkey][Hazkey]                                                                                 |
| **Terminal Emulator**                                          | [Ghostty][Ghostty]                                                                                                  |
| **Shell**                                                      | [Zsh][Zsh] + [Starship][Starship]                                                                                   |
| **Editor**                                                     | [Neovim][Neovim]                                                                                                    |

## Install from a Live ISO

Prepare and mount the target filesystems under `/mnt`. Before installing,
restore the host's existing SSH private key that can decrypt
`secrets/login-password.age` into the target filesystem. Use
`/mnt/persistent/etc/ssh/ssh_host_ed25519_key` for `pink` and `irukaha`, or
`/mnt/etc/ssh/ssh_host_ed25519_key` for `labo`. Keep the key root-owned with
mode `0600`. For a replacement key, update the recipient in
`secrets/agenix-rules.nix` and rekey the age file from the `secrets/`
directory using a current recipient key.

```sh
RULES=./agenix-rules.nix agenix -r -i /path/to/current-recipient-private-key
```

```sh
sudo nixos-install --flake .#pink
```

Use the corresponding host name for `irukaha` or `labo`. The flake fetches
its inputs without GitHub SSH credentials. For isolated test installs,
`myOptions.test.enable = true` in the host profile uses the fixed password
`test` and skips the login secret.

## Update

Run `nix flake update` in this repository, then build and apply the same
host configuration.

```sh
nixos-rebuild build --flake .#pink
sudo nixos-rebuild switch --flake .#pink
```

## References
- [fufexan/dotfiles](https://github.com/fufexan/dotfiles)
- [isabelroses/dotfiles](https://github.com/isabelroses/dotfiles)
- [ryan4yin/nix-config](https://github.com/ryan4yin/nix-config)

[Limine]: https://github.com/limine-bootloader/limine
[Btrfs]: https://btrfs.readthedocs.io
[LUKS]: https://wiki.archlinux.org/title/Dm-crypt/Encrypting_an_entire_system
[Hyprland]: https://github.com/hyprwm/Hyprland
[DankMaterialShell]: https://github.com/AvengeMedia/DankMaterialShell
[Fcitx5]: https://github.com/fcitx/fcitx5
[Hazkey]: https://github.com/7ka-Hiira/hazkey
[Ghostty]: https://github.com/ghostty-org/ghostty
[Zsh]: https://sourceforge.net/p/zsh/code/ci/master/tree/
[Starship]: https://github.com/starship/starship
[Neovim]: https://github.com/neovim/neovim
