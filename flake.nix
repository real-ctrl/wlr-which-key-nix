{
  description = "Keymap manager for wlroots-based compositors";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      # pkgs = import nixpkgs { inherit system; };
      pkgs = nixpkgs.legacyPackages.${system};
      
      yamlFormater = pkgs.formats.yaml {};
    in {
      # Options
      homeModules.default = { config, lib, pkgs, ... }:
      let
        cfg = config.programs.wlr-which-key;
      in {
        options.programs.wlr-which-key = {
          enable = lib.mkEnableOption "wlr-which-key";
  
          settings = lib.mkOption {
            type = lib.types.attrs;
            default = {};
            description = "wlr-which-key YAML configuration.";
          };
        };
  
        config = lib.mkIf cfg.enable {
          home.packages = [ pkgs.wlr-which-key ];

          home.file.".config/wlr-which-key/config.yaml".source =
            yamlFormater.generate "config" cfg.settings;
        };
      };

    };
}