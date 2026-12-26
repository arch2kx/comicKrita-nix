{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  # Get this upstream with comicKrita (follows their default branch)
  inputs.comickrita-src = {
    url = "github:hwhw3195/comickrita";
    flake = false;
  };

  outputs = { self, nixpkgs, comickrita-src }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      packages.x86_64-linux.comickrita = pkgs.krita-unwrapped.overrideAttrs (old: {
        version = "5.3.4";
        src = comickrita-src;
        # Qt 6.12 rejects the stray space in this class name
        postPatch = (old.postPatch or "") + ''
          substituteInPlace plugins/assistants/Assistants/AssistantsToolOptions.ui \
            --replace-fail 'class=" QWidget"' 'class="QWidget"'
        '';
      });
    };
}
