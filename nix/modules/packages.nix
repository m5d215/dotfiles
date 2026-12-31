{ pkgs, dotfilesInputs, ... }:
let
    own = import ../pkgs { inherit pkgs; inputs = dotfilesInputs; };
    unstable = dotfilesInputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
    # The tools that the zsh setup is built around are in zsh.nix.
    home.packages = [
        # Called by the files in src/.
        pkgs.direnv
        pkgs.eza
        pkgs.gh
        pkgs.git-lfs
        pkgs.jq
        pkgs.nkf
        pkgs.tmux

        # GNU tools under the names that Homebrew gives them: g-prefixed where
        # macOS has its own version, and plain otherwise.
        pkgs.coreutils-prefixed
        (pkgs.runCommandLocal "gnu-tools" { } ''
            mkdir -p $out/bin
            ln -s ${pkgs.gnused}/bin/sed $out/bin/gsed
            for name in b2sum base32 basenc factor hostid nproc numfmt pinky ptx shred shuf tac; do
                ln -s ${pkgs.coreutils}/bin/$name $out/bin/$name
            done
        '')

        pkgs.colima
        pkgs.dos2unix
        pkgs.elan
        pkgs.jaq
        pkgs.markdownlint-cli2
        pkgs.shellcheck
        pkgs.swiftlint

        unstable.bun
        unstable.docker-client
        unstable.docker-compose
        unstable.go
        unstable.m1ddc
        unstable.mise
        unstable.pnpm
        unstable.uv

        own.claude-history
        own.claude-statusline
        own.git-foreach
        own.jq-jit
        own.markdown-browser

        # The fonts that ghostty and the editor are set to.
        pkgs.nerd-fonts.fira-code
        pkgs.udev-gothic
        pkgs.udev-gothic-nf
    ];
}
