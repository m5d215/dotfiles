# My own tools, built from their release tags.
{ pkgs, inputs }:
let
    rustTool = src: pkgs.callPackage ./rust-tool.nix { inherit src; };
in
rec {
    # The tests expect a directory of conversation logs to exist.
    claude-history = (rustTool inputs.claude-history).overrideAttrs {
        preCheck = ''
            export CLAUDE_CONFIG_DIR=$(mktemp -d)
            mkdir $CLAUDE_CONFIG_DIR/projects
        '';
    };
    claude-statusline = pkgs.callPackage ./claude-statusline.nix {
        src = inputs.claude-statusline;
        inherit jq-jit;
    };
    git-foreach = rustTool inputs.git-foreach;
    jq-jit = rustTool inputs.jq-jit;
    markdown-browser = rustTool inputs.markdown-browser;
}
