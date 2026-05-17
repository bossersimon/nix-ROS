

  {
    
    description = "ROS overlay environment";

        
    nixConfig = {
      extra-substituters = [ "https://ros.cachix.org" ];
      extra-trusted-public-keys = [ "ros.cachix.org-1:dSyZxI8geDCJrwgvCOHDoAfOm5sV1wCPjBkKL+38Rvo=" ];
    };


    inputs = {
      nix-ros-overlay.url = "github:lopsided98/nix-ros-overlay/master";
      nixpkgs.follows = "nix-ros-overlay/nixpkgs";  # IMPORTANT!!!
      flake-utils.url = "github:numtide/flake-utils";
    };

    outputs = { self, nixpkgs, nix-ros-overlay, flake-utils}:
      flake-utils.lib.eachDefaultSystem (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            overlays = [ 
              nix-ros-overlay.overlays.default
              (final: prev: {
                  rosbags = import ./nix/pkgs/rosbags.nix {
                    inherit (pkgs) lib fetchFromGitLab python312Packages;
                };
            })
          ];
        };
      in {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.colcon
            pkgs.rosbags
            # ... other non-ROS packages
            (with pkgs.rosPackages.humble; buildEnv {
              paths = [
                ros-core
                # ... other ROS packages
              ];
            })
          ];
        shellHook = ''
            export IN_DEV_SHELL=1
            export PS1="(ros-shell) $PS1"
            '';
        };
      });
    }
