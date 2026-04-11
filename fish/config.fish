# Run only in interactive shells
if status is-interactive
    source ~/.config/fish/fastfetch_random.fish
end
set -x PKG_CONFIG_PATH /usr/local/lib/pkgconfig $PKG_CONFIG_PATH
function steam
    __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia SDL_VIDEODRIVER=x11 command steam $argv
end
alias ls='lsd'
alias ll='lsd -la'
alias cat='bat'
alias find='fd'
