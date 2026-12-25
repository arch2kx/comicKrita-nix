{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      packages.x86_64-linux.comickrita = pkgs.krita-unwrapped.overrideAttrs (old: {
        version = "5.3.4";
        # Get this upstream with comicKrita
        src = pkgs.fetchFromGitHub {
          owner = "hwhw3195";
          repo = "comickrita";
          rev = "comicKrita/5.3.4";
          hash = "sha256-KXlf+cEm7me6ESkRF2NginYF9/4ExyVO7isQteebUhI=";
        };
      });
    };
}
