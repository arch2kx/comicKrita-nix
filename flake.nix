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
        # Show every compile error in one go, since a build takes over an hour
        buildFlags = [ "--keep-going" ];
        # Qt 6.12 rejects the stray space in this class name
        postPatch = (old.postPatch or "") + ''
          substituteInPlace plugins/assistants/Assistants/AssistantsToolOptions.ui \
            --replace-fail 'class=" QWidget"' 'class="QWidget"'
          # PyQt6 needs a newer SIP ABI, stock Krita uses 13.8 for Qt 6.10+ too
          substituteInPlace cmake/modules/SIPMacros.cmake \
            --replace-fail 'set(abi_version "13.0")' 'set(abi_version "13.8")'
          # Qt 6 uses float here instead of qreal
          substituteInPlace plugins/paintops/cspbrush/CspColorJitter.cpp \
            --replace-fail 'qreal h, s, v, a;' 'float h, s, v, a;'
          # Qt 6 shared pointers don't turn into a bool by themselves
          substituteInPlace plugins/flake/vstroke/layer/VStrokeRecorderFacade.cpp \
            --replace-fail 'return m_d->stroke;' 'return !m_d->stroke.isNull();'
        '';
      });
    };
}
