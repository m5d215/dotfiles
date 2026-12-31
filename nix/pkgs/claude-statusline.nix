{ runCommandLocal, src, jq-jit }:
runCommandLocal "claude-statusline" { meta.mainProgram = "claude-statusline"; } ''
    mkdir -p $out/bin
    install -m 755 ${src}/statusline.sh $out/bin/claude-statusline
    substituteInPlace $out/bin/* \
        --replace-fail "#!/usr/bin/env -S jq-jit" "#!${jq-jit}/bin/jq-jit"
''
