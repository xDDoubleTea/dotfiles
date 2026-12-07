# Debian and Ubuntu install bat's binary as `batcat`, because the name `bat`
# belongs to bacula-console-qt there. Resolve it once: the fzf preview below
# runs through `sh -c`, where the alias would not apply.
if (( $+commands[bat] )); then
	_bat=bat
elif (( $+commands[batcat] )); then
	_bat=batcat
	alias bat='batcat'
else
	_bat=cat
fi

alias fzf="fzf --preview '$_bat --color=always --style=numbers --line-range :500 {}' --preview-window=up:30% --bind 'ctrl-a:select-all+accept' --bind 'ctrl-d:toggle-preview' --bind 'ctrl-f:page-down' --bind 'ctrl-b:page-up'"
unset _bat
alias fzfe='vim $(wheretf)'
alias lg='lazygit'
alias tmuxa='tmux attach || tmux new-session -s default'
alias cd='z'
alias ls='eza --icons --color=always --group-directories-first'
alias v="nvim"
alias ll='eza -alhF --icons --color=always --group-directories-first'
alias la='eza -ah --icons --color=always --group-directories-first'
alias l='eza -lhF --icons --color=always --group-directories-first'
alias lf='yazi'
# scrcpy closes its window shortly after the phone disconnects (exit code 2) and
# has no option to keep it, so relaunch once the phone is back instead.
phonemirror() {
  local rc
  while true; do
    adb wait-for-device || return
    scrcpy --no-clipboard-autosync --keyboard=aoa --disable-screensaver --stay-awake \
      --video-codec=h265 --max-fps=120 --video-bit-rate=40M --audio-source=playback \
      --window-title=PhoneMirror "$@"
    rc=$?
    (( rc == 2 )) || return $rc
    print "phonemirror: phone disconnected, waiting for it (Ctrl+C to stop)"
  done
}
# Phone camera as a webcam: scrcpy streams it over ADB into a v4l2loopback
# device. Android's own USB webcam mode sends no frames on the B650 chipset
# controller. exclusive_caps=1 is needed for browsers/Discord to list the device.
# Usage: phonecam [front|back] [extra scrcpy args]
# Pick the phone with PHONECAM_SERIAL=<adb serial> when several are connected.
phonecam() {
  local facing=back
  [[ $1 == (front|back) ]] && { facing=$1; shift }
  if [[ ! -e /dev/video10 ]]; then
    sudo modprobe v4l2loopback devices=1 video_nr=10 card_label="Phone Cam" exclusive_caps=1 || return
  fi
  print "phonecam: $facing camera -> /dev/video10 (Ctrl+C to stop)"
  scrcpy ${PHONECAM_SERIAL:+--serial=$PHONECAM_SERIAL} --video-source=camera --camera-facing=$facing \
    --camera-size=1280x720 --v4l2-sink=/dev/video10 --no-window --no-audio "$@"
}
alias parui='parui -p=yay'
alias lt='lsd --tree --depth 3'
alias lta='lt -a'
alias warptest='curl https://cloudflare.com/cdn-cgi/trace | grep warp'
# Audio-only mpv (YouTube via yt-dlp, live streams too). Starts at 30% volume;
# override with e.g. `playmusic --volume=50 URL`, or 9/0 while playing.
alias playmusic='mpv --no-video --volume=30'
# Navidrome password comes from the desktop keyring (gnome-keyring), never this repo.
# Store it once: secret-tool store --label='Navidrome' service navidrome
spotatui() {
  SPOTATUI_SUBSONIC_PASSWORD="$(secret-tool lookup service navidrome 2>/dev/null)" command spotatui "$@"
}

# glow: pass config and theme with $HOME expanded (glow -t does not expand ~ in glow.yml;
# and macOS glow looks for its config under ~/Library, not ~/.config/glow)
alias glow='glow --config "$HOME/.config/glow/glow.yml" -s "$HOME/.config/glow/styles/catppuccin-mocha.json"'

# Hugo dev server for the phone over NetBird, behind Caddy (~/docker_img/caddy):
# blog-test.home.internal (NetBird custom DNS zone) -> NetBird IP -> Caddy :80
# -> 127.0.0.1:1313. baseURL must be that name or links point at localhost; live
# reload goes through Caddy on 80 too.
hugo-lan() {
  print "hugo-lan: http://blog-test.home.internal/"
  hugo server -D --bind 127.0.0.1 --baseURL http://blog-test.home.internal \
    --appendPort=false --liveReloadPort 80 "$@"
}

# AI agent CLIs run inside a bubblewrap sandbox that hides private folders.
# The script is tools/agent-sandbox, installed root-owned to /usr/local/bin by
# tools/install.py so a sandboxed agent cannot edit its own sandbox.
# AGENT_SSH=1 <agent> also shows the agent-only homelab key (~/.config/agent-ssh).
alias claude='agent-sandbox claude'
alias opencode='agent-sandbox opencode'
alias agy='agent-sandbox agy'
