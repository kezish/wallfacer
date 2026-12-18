{
  description = "Wallfacer development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";

      pkgs =
        import nixpkgs {
          inherit system;
        };
    in
    {
      devShells.${system}.default =
        pkgs.mkShell {
          packages = with pkgs; [
            go_1_27
            bun
            gnumake
            git
            rsync
            pkg-config
          ];

          shellHook = ''
            export GOTOOLCHAIN=local
          '';
        };
    };
}
