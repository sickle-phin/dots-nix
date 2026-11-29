# Repository Guide

This repository manages the NixOS configurations and Home Manager environments for `irukaha`, `pink`, and `labo`. Each host's configuration starts in the `nixosConfigurations` output in `flake.nix`.

## Where to Make Changes

- For host-specific features and peripherals, see `hosts/<hostname>/profile.nix`. Shared `myOptions` are defined in `lib/myoptions.nix`.
- Put shared system settings in `modules/`. The entry point, `modules/default.nix`, imports the shared modules and loads `home/` through Home Manager.
- For user environment changes, check the existing modules in `home/desktop/` for desktop settings and `home/applications/` for application settings. Neovim's Lua configuration lives in `home/applications/nvim/`.
- When changing a disk layout, check the host's `hardware-configuration.nix` and, for `irukaha` and `pink`, its `disk-config.nix`.
- Use the existing agenix setup for secrets. Keep plaintext credentials out of the repository.

## Verification

- Follow the existing nixfmt style for Nix files. Use `nix fmt -- <changed-file>` to format a changed file and `nix flake check` to validate the flake.
- To evaluate a host configuration, run `nix eval .#nixosConfigurations.<hostname>.config.system.build.toplevel.drvPath`. When changing a shared module, evaluate each affected host.
- Keep the public flake evaluable without private inputs. See the README for provisioning the agenix decryption key.
- Run `nixos-rebuild switch` only when the user requests configuration activation.
