{
  description = "A Nix wrapper for the Xilinx Unified Toolchain and additional utilities for using Nix as a build system for Zynq firmware";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    treefmt.url = "github:numtide/treefmt-nix";
    treefmt.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      treefmt,
    }:
    let
      system = "x86_64-linux";

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;

        overlays = [
          # https://github.com/NixOS/nixpkgs/pull/42637
          (final: prev: {
            requireFile =
              args:
              (prev.requireFile args).overrideAttrs (_: {
                allowSubstitutes = true;
              });
          })

          # Otherwise FSBL does not compile for Zynq7 Cortex-A9
          (final: prev: {
            pkgsCross = prev.pkgsCross // {
              armhf-embedded = import nixpkgs {
                localSystem = system;
                crossSystem = {
                  config = "arm-none-eabihf";
                  gcc.arch = "armv7-a+fp";
                  gcc.tune = "cortex-a9";
                };

                overlays = prev.overlays;
              };
            };
          })

          self.overlays.default
          self.overlays.xilinx-lab
        ];
      };

      treefmtEval = treefmt.lib.evalModule pkgs ./treefmt.nix;

      inherit (nixpkgs) lib;
    in
    {
      # for CI
      ciJobs = {
        checks = lib.attrsets.recurseIntoAttrs (self.checks or { });
        homeConfigurations = lib.attrsets.recurseIntoAttrs (
          lib.attrsets.mapAttrs (name: value: value.activationPackage) (self.homeConfigurations or { })
        );
        nixosConfigurations = lib.attrsets.recurseIntoAttrs (
          lib.attrsets.mapAttrs (name: value: value.config.system.build.toplevel) (
            self.nixosConfigurations or { }
          )
        );
        packages = lib.attrsets.recurseIntoAttrs (self.packages or { });
      };

      packages.${system} = rec {
        xilinx-unified = pkgs.xilinx-unified;
        xilinx-lab = pkgs.xilinx-lab;

        bootgen = pkgs.zynq-pkgs.bootgen;

        kria-kr260 = pkgs.zynq-boards.kria-kr260;
        trenz-arduzynq = pkgs.zynq-boards.trenz-arduzynq;
        trenz-te0706 = pkgs.zynq-boards.trenz-te0706;
        trenz-tebf0818-serialtrace = pkgs.zynq-boards.trenz-tebf0818-serialtrace;

        zynq-options-md =
          let
            optionsMd = pkgs.nixosOptionsDoc {
              inherit (kria-kr260.eval) options;
            };
          in
          optionsMd.optionsCommonMark;
      };

      devShells.${system} = {
        default = pkgs.mkShell {
          packages = [
            treefmtEval.config.build.wrapper
          ];
        };

        xilinx-lab = pkgs.mkShell {
          name = "xilinx-lab";
          packages = [ pkgs.xilinx-lab ];
        };

        xilinx-unified = pkgs.mkShell {
          name = "xilinx-unified";
          packages = [ pkgs.xilinx-unified ];
        };
      };

      templates = {
        default = {
          path = ./templates/default;
          description = "Default template";
        };
      };

      # for `nix fmt`
      formatter.${system} = treefmtEval.config.build.wrapper;

      # for `nix flake check`
      checks.${system}.formatting = treefmtEval.config.build.check self;

      # Merge common overlays into a single overlay
      overlays =
        let
          overlayNames = [
            "xilinx-lab"
            "xilinx-unified"
            "zynq-boards"
            "zynq-modules"
            "zynq-pkgs"
            "zynq-srcs"
          ];

          overlays = lib.attrsets.genAttrs overlayNames (o: import (./. + "/${o}.nix"));
        in
        overlays
        // {
          default =
            final: prev:
            prev.lib.foldl (prev: overlay: prev // (overlay final prev)) prev (
              lib.attrsets.attrValues overlays
            );
        };
    };
}
