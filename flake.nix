{
  description = "";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: let
    systems = ["x86_64-linux" "aarch64-linux" ];
    all = nixpkgs.lib.genAttrs systems;
 in  {

    devShells = all (sys: let
      pkgs = nixpkgs.legacyPackages.${sys};
    in {
      default = pkgs.mkShell {
        packages = builtins.attrValues {inherit (pkgs) nil bootdev-cli ripgrep python313;
        inherit (pkgs.python313Packages) python-lsp-server uv pygame;
      };
      };
     });          
  };
}

