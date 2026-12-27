{ inputs, pkgs, ... }:
{
  # Use the native build; the x86_64-linux default cross-compiles OCaml for musl.
  packages = [ inputs.forester.legacyPackages.${pkgs.stdenv.hostPlatform.system}.forester ];
  processes.preview.exec = "forester start --port 1313";

  profiles.tex.module.packages = [
    (pkgs.texliveBasic.withPackages (tex: with tex; [
      amsfonts dvisvgm jknapltx mathtools mlmodern pgf
      quiver rsfs spath3 standalone stmaryrd tikz-cd
    ]))
  ];
}
