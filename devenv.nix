{ inputs, pkgs, ... }:
let
  # Use the native build; the x86_64-linux default cross-compiles OCaml for musl.
  forester = inputs.forester.legacyPackages.${pkgs.stdenv.hostPlatform.system}.forester;
  base = "${forester}/share/forester/themes/default";
  theme = ./istheme/v6;
in
{
  packages = [ forester ];
  processes.preview.exec = "forester start --port 1313";

  files.".devenv/istheme" = {
    copyMode = "copy"; # Keep the theme writable across repeated Forester builds.
    source = pkgs.runCommandLocal "istheme" { } ''
      cp -R ${base} $out
      chmod -R u+w $out
      cp -R ${theme}/{fonts,LICENSES} $out/
      # Forester's preview server serves custom assets under /fonts/.
      cp ${./istheme/link-external.svg} $out/fonts/link-external.svg
      cat ${theme}/fonts.css ${base}/style.css ${theme}/style.css > $out/style.css
    '';
  };

  profiles.tex.module.packages = [
    (pkgs.texliveBasic.withPackages (tex: with tex; [
      amsfonts dvisvgm jknapltx mathtools mlmodern pgf
      quiver rsfs spath3 standalone stmaryrd tikz-cd
    ]))
  ];
}
