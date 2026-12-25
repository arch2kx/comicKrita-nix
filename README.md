# comicKrita-nix

[comicKrita](https://github.com/hwhw3195/comickrita) packaged for Nix.

comicKrita is a custom build of Krita by hwhw3195 that adds comic tools similar to Clip Studio Paint, like ribbon brushes, freehand vector layers and a vector eraser. This repo only has the flake that builds it, all the cool stuff is theirs.

## Try it

You need Nix with flakes enabled, on `x86_64-linux`.

```sh
nix run github:arch2kx/comickrita-nix#comickrita
```

This compiles Krita from source, so the first run will take a while. Go draw something on paper in the meantime I guess.

## Install

Add it to your flake inputs:

```nix
inputs.comickrita-nix.url = "github:arch2kx/comickrita-nix";
```

Then add the package to your NixOS config (`inputs` has to be passed through `specialArgs`):

```nix
environment.systemPackages = [
  inputs.comickrita-nix.packages.x86_64-linux.comickrita
];
```

Or if you don't want to touch your config:

```sh
nix profile install github:arch2kx/comickrita-nix#comickrita
```

## Notes

- The command is still called `krita`, so it will clash with regular Krita if you install both in the same place.
- It reuses the `krita-unwrapped` package from nixpkgs with the source swapped out, so the G'MIC plugin isn't included.
- **Careful with your files!** If you save a comicKrita file in regular Krita, the freehand vector layers get flattened and stop working with the freehand vector tools.

## Issues

If it doesn't build or install, open an issue here. If it's a bug in comicKrita itself, report it to [comicKrita](https://github.com/hwhw3195/comickrita/issues). Please don't send either of them to the Krita team.

## Credits

- [comicKrita](https://github.com/hwhw3195/comickrita) by hwhw3195
- [Krita](https://krita.org) by the Krita team
- [nixpkgs](https://github.com/NixOS/nixpkgs) for the original Krita package

This is an unofficial package and is not affiliated with comicKrita or Krita.

## License

GPL-3.0, same as comicKrita and Krita.
