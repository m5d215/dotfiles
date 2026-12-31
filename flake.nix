{
    description = "m5d215/dotfiles";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";

        home-manager = {
            url = "github:nix-community/home-manager/release-26.11";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        # Not packaged in nixpkgs.
        zabrze = {
            url = "github:Ryooooooga/zabrze/v0.7.2";
            flake = false;
        };
        tmux-man = {
            url = "github:knakayama/tmux-man";
            flake = false;
        };
        zsh-ask-llm = {
            url = "github:m5d215/zsh-ask-llm";
            flake = false;
        };

        # nixpkgs ships 1.67, which lacks the fix for doubled letters after a subshell.
        f-sy-h = {
            url = "github:z-shell/F-Sy-H";
            flake = false;
        };

        # A single file, so the commit has to be part of the URL to stay reproducible.
        docker-completion = {
            url = "file+https://raw.githubusercontent.com/docker/cli/4893a5d5e30ff0c71ac26e0847f716959df146b4/contrib/completion/zsh/_docker";
            flake = false;
        };
    };

    outputs =
        inputs@{ self, nixpkgs, home-manager, ... }:
        let
            inherit (nixpkgs) lib;

            systems = [ "aarch64-darwin" "aarch64-linux" "x86_64-linux" ];
            forAllSystems = f: lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

            # This repository is public, so the user name and home directory are read
            # from the environment instead of being written down. Needs --impure.
            env =
                name:
                let
                    value = builtins.getEnv name;
                in
                if value == "" then throw "\$${name} is empty; run with --impure" else value;

            mkHost =
                file:
                let
                    host = import file;
                in
                home-manager.lib.homeManagerConfiguration {
                    pkgs = nixpkgs.legacyPackages.${host.system};
                    modules = [
                        self.homeModules.default
                        {
                            home.username = env "USER";
                            home.homeDirectory = env "HOME";
                        }
                        host.module
                    ];
                };
        in
        {
            # Importable from other flakes.
            homeModules.default = {
                imports = [ ./nix/modules ];
                _module.args.dotfilesInputs = inputs;
            };

            # Every hosts/<name>.nix becomes homeConfigurations.<name>.
            homeConfigurations = lib.mapAttrs' (
                file: _: lib.nameValuePair (lib.removeSuffix ".nix" file) (mkHost (./hosts + "/${file}"))
            ) (lib.filterAttrs (file: _: lib.hasSuffix ".nix" file) (builtins.readDir ./hosts));

            # nix run .#switch -- <host> [home-manager options]
            apps = forAllSystems (pkgs: {
                switch = {
                    type = "app";
                    meta.description = "Activate the Home Manager configuration of a host";
                    program = lib.getExe (
                        pkgs.writeShellApplication {
                            name = "switch";
                            runtimeInputs = [ home-manager.packages.${pkgs.stdenv.hostPlatform.system}.default ];
                            text = ''
                                host=''${1:?usage: switch <host> [home-manager options]}
                                shift
                                exec home-manager switch --impure --flake "path:${self}#$host" "$@"
                            '';
                        }
                    );
                };
            });
        };
}
