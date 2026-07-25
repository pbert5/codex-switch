{
  description = "Codex auth profile switcher";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
          codex-switch = pkgs.callPackage ./package.nix { };
        in
        {
          inherit codex-switch;
          default = codex-switch;
        }
      );

      apps = forAllSystems (system: {
        codex-switch = {
          type = "app";
          program = "${self.packages.${system}.codex-switch}/bin/codex-switch";
          meta.description = "Switch Codex auth profiles using the Codex Switch shared file store";
        };
        default = self.apps.${system}.codex-switch;
      });

      checks = forAllSystems (
        system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          unit = pkgs.runCommand "codex-switch-unit-tests" { nativeBuildInputs = [ pkgs.python3 ]; } ''
            cd ${./.}
            python3 -m unittest discover -s tests
            touch "$out"
          '';
          package = self.packages.${system}.codex-switch;
          default = self.checks.${system}.unit;
        }
      );
    };
}
