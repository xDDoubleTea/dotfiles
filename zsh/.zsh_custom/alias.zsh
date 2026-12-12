# Debian and Ubuntu install bat's binary as `batcat`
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
# Phone camera as a webcam: scrcpy streams it over ADB into a v4l2loopback device.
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
alias playmusic='mpv --no-video --volume=30'
spotatui() {
  SPOTATUI_SUBSONIC_PASSWORD="$(secret-tool lookup service navidrome 2>/dev/null)" command spotatui "$@"
}

alias glow='glow --config "$HOME/.config/glow/glow.yml" -s "$HOME/.config/glow/styles/catppuccin-mocha.json"'

hugo-lan() {
  print "hugo-lan: http://blog-test.home.internal/"
  hugo server -D --bind 127.0.0.1 --baseURL http://blog-test.home.internal \
    --appendPort=false --liveReloadPort 80 "$@"
}

alias claude='agent-sandbox claude'
alias opencode='agent-sandbox opencode'
alias agy='agent-sandbox agy'

need-reboot(){
  uname -r
  ls /usr/lib/modules/$(uname -r) >/dev/null && echo present || echo missing
}

