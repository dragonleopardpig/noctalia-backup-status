{
  description = "Noctalia local/backup-status bar indicator and settings editor for restic backups";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      plugin = pkgs.runCommand "noctalia-plugin-backup-status" { } ''
        cp -r ${./backup-status} $out
      '';
    in {
      lib = {
        pluginDir = ./backup-status;
      };
      packages.${system} = {
        inherit plugin;
        default = plugin;
      };
      checks.${system} = {
        plugin = pkgs.runCommand "noctalia-backup-status-plugin-checked" {
          nativeBuildInputs = [ pkgs.luau ];
        } ''
          for entry in service bar panel; do
            {
              printf 'local TEST_ENTRY = "%s"\n' "$entry"
              cat ${./tests/test-backup-status-plugin.luau}
            } | sed -e '/^--@COMMON@$/{r ${./backup-status/common.luau}' -e 'd}' \
                    -e "/^--@ENTRY@$/{r ${./backup-status}/$entry.luau" -e 'd}' \
              | sed 's|require("./common\.luau")|commonModule|g' > "test_$entry.luau"
            luau "test_$entry.luau"
          done
          touch $out
        '';
      };
    };
}
