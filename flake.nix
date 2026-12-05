{
  description = "Doppelkopf - Regeln, Strategie und Hilfe";
  inputs = {
    nixpkgs.url = github:NixOS/nixpkgs/nixos-unstable;
  };
  outputs = { self, nixpkgs }:
  let
    pkgs = import nixpkgs { system = "x86_64-linux"; config.allowUnfree = true; };
    lib = nixpkgs.lib;
  in
  {
    devShells."x86_64-linux" = {
      default = pkgs.mkShell {
        packages = with pkgs; [
          typst
          dejavu_fonts
        ];
        # Typst findet Schriften nicht über den Nix-Profilpfad, sondern nur über
        # TYPST_FONT_PATHS.
        shellHook = ''
          export TYPST_FONT_PATHS="${pkgs.dejavu_fonts}/share/fonts/truetype"
        '';
      };
    };
  };
}
