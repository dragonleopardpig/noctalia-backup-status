# noctalia-backup-status

Noctalia bar plugin (`local/backup-status`) displaying restic backup state, progress, Run/Stop/Browse controls, and settings editor when paired with a host `backup-pool` helper.

## Usage

- **Noctalia plugin source**: add this repository as a Noctalia plugin source (`catalog.toml` + `backup-status/`).
- **Nix flake**: provides `packages.x86_64-linux.plugin` (default), `lib.pluginDir`, and `checks.x86_64-linux.plugin`.
