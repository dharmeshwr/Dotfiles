# ─── ls ───────────────────────────────────────────────────────────────────────
# GNU ls (gls, from coreutils) + LS_COLORS in the cendre palette.

() {
    # cendre palette (truecolor)
    local fg='38;2;230;213;194'  dim='38;2;115;102;91'   orange='38;2;234;152;117'
    local green='38;2;67;177;106' blue='38;2;78;137;162' sky='38;2;88;189;255'
    local pink='38;2;210;87;128' sand='38;2;196;180;160'  yellow='38;2;252;186;129'
    local red='38;2;209;118;110' gold='38;2;244;162;28'

    local -a c=(
        # file types
        "fi=$fg" "di=$orange" "ln=$blue" "or=$pink" "mi=$pink"
        "ex=$green" "pi=$sand" "so=$sand" "bd=$yellow" "cd=$yellow"
        "su=$red" "sg=$red" "tw=$orange" "ow=$orange"
    )
    local e
    # code
    for e in c h cpp hpp cc go rs zig py rb lua js mjs cjs ts jsx tsx vue svelte \
             java kt swift sh bash zsh fish vim sql css scss html php ex exs hs ml
        do c+=("*.$e=$sky"); done
    # config / data
    for e in json jsonc yaml yml toml ini conf cfg env xml csv tsv lock plist \
             gitignore gitmodules editorconfig
        do c+=("*.$e=$yellow"); done
    c+=("*Makefile=$yellow" "*Dockerfile=$yellow")
    # docs
    for e in md mdx txt rst org pdf doc docx epub tex
        do c+=("*.$e=$sand"); done
    c+=("*README=$sand" "*README.md=$sand" "*LICENSE=$sand")
    # media
    for e in png jpg jpeg gif webp svg ico bmp tiff heic psd mp3 flac wav ogg m4a \
             mp4 mkv mov webm avi ttf otf woff woff2
        do c+=("*.$e=$gold"); done
    # archives / packages
    for e in zip tar gz tgz bz2 xz zst 7z rar dmg pkg iso deb rpm jar whl
        do c+=("*.$e=$red"); done
    # noise
    for e in log tmp bak swp swo old cache o pyc class DS_Store
        do c+=("*.$e=$dim"); done
    c+=("*~=$dim")

    export LS_COLORS=${(j.:.)c}
}

if (( $+commands[gls] )); then
    # dirs first, natural sort (file2 < file10), human sizes, short dates
    alias ls="gls --color=auto --group-directories-first -v -h --time-style='+%d %b %H:%M' --quoting-style=literal"
    alias l='ls -lA --no-group'          # long, hidden, no group column
    alias ll='ls -l --no-group'          # long
    alias la='ls -A'                     # short, hidden
    alias lt='ls -lA --no-group -t'      # newest first
    alias lS='ls -lA --no-group -S'      # biggest first
    alias lx='ls -lA --no-group -X'      # grouped by extension
else
    alias ls='ls -G'
    alias l='ls -lah'
    alias ll='ls -lh'
    alias la='ls -lAh'
fi
