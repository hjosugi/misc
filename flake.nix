{
  description = "misc: Node.js 22, pnpm 10 and Bun for the graphic recording template";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
    in
    {
      devShells = nixpkgs.lib.genAttrs systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.nodejs_22
              # Major version 10, as in the deployment workflows.
              pkgs.pnpm_10
              pkgs.bun
            ];
          };
        }
      );
    };
}
