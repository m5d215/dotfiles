{ config, lib, pkgs, dotfilesInputs, ... }:
let
    dockerCompletion = pkgs.runCommandLocal "docker-zsh-completion" { } ''
        install -Dm444 ${dotfilesInputs.docker-completion} $out/share/zsh/site-functions/_docker
    '';
in
{
    options.dotfiles.zsh.extraConfig = lib.mkOption {
        type = lib.types.lines;
        default = "";
        description = "Lines appended to the generated plugins.zsh.";
    };

    config = {
        home.packages = [
            pkgs.bat
            pkgs.fd
            pkgs.fzf
            pkgs.hyperfine
            pkgs.powerline-go
            (pkgs.callPackage ../pkgs/zabrze.nix { src = dotfilesInputs.zabrze; })
        ];

        # Sourced by .zshrc before anything that needs the tools.
        home.file.".config/dotfiles/env.zsh".text = ''
            path=(${config.home.profileDirectory}/bin $path)
            fpath=(
                ${dockerCompletion}/share/zsh/site-functions
                ${pkgs.zsh-completions}/share/zsh/site-functions
                ${config.home.profileDirectory}/share/zsh/site-functions
                $fpath
            )
        '';

        # Sourced by .zshrc after compinit. The order matters: later plugins win
        # over the key bindings of earlier ones.
        home.file.".config/dotfiles/plugins.zsh".text = ''
            source ${dotfilesInputs.f-sy-h}/F-Sy-H.plugin.zsh
            source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
            source ${dotfilesInputs.zsh-ask-llm}/zsh-ask-llm.plugin.zsh
            source ${pkgs.zsh-autopair}/share/zsh/zsh-autopair/autopair.zsh
            ${config.dotfiles.zsh.extraConfig}
        '';
    };
}
