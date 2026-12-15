{ pkgs, ... }:

{
  environment.etc."bash.bashrc".text = ''
    source /etc/bashrc
  '';
  environment.interactiveShellInit = ''
    command -v direnv   >/dev/null && eval "$(direnv hook bash)"
    command -v starship >/dev/null && eval "$(starship init bash)"
    command -v zoxide   >/dev/null && eval "$(zoxide init bash)"

    export PATH=~/scripts:$PATH
    export PATH=~/.julia/bin:$PATH
    export TYPST_FONT_PATHS=~/fonts/
    export TODO_DIR=~/todo/
    export TODO_FILE=~/todo/todo.txt
    export DONE_FILE=~/todo/done.txt

    export HISTSIZE=2500
    export HISTFILESIZE=2500

    alias icat="kitten icat"
    alias vi="nvim"

    alias pvi="poetry run nvim"
    alias brightness="ddcutil setvcp 10"
    alias marpwatch="marp --theme ~/themes/rosepine/css/rose-pine.css --html --watch"
    alias ..="cd .."
    alias ...="cd ../.."

    alias screenshot="grim - | wl-copy && wl-paste > ~/Pictures/screenshots/screenshot-\$(date +%F_%T).png && notify-send 'Screenshot of whole screen taken' -t 1000"

    alias screenshot_region="grim -g \"\$(slurp)\" - | wl-copy && wl-paste > ~/Pictures/screenshots/screenshot-\$(date +%F_%T).png && notify-send 'Screenshot of the region taken' -t 1000"

    alias direnv_init="echo 'use flake' >> .envrc && direnv allow"

    function poetry-install-fix() {
      poetry install --no-root && fix-python --venv $(poetry env info -p)
    }

    function y() {
      local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
      command yazi "$@" --cwd-file="$tmp"
      IFS= read -r -d "" cwd < "$tmp"
      [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
      command rm -f -- "$tmp"
    }


    # ignore certain endings for nvim
    complete -f -X "*.@(lock|html|pdf|png|jpg)" nvim
    complete -f -X "*.@(lock|html|pdf|png|jpg)" vi

    # only complete pdf files for sioyek
    complete -f -o plusdirs -X "!*.pdf" sioyek

    # ctrl+backspace to delete word
    bind '"\C-H": backward-kill-word'

    # ctrl+o to edit command in nvim
    bind '"\C-o": edit-and-execute-command'
  '';

  environment.sessionVariables = {
    KITTY_SCROLLBACK_NVIM = "${pkgs.vimPlugins.kitty-scrollback-nvim}";
    KITTY_SCROLLBACK_VISUAL = "${pkgs.vimPlugins.kitty-scrollback-nvim}/scripts/edit_command_line.bash";

  };
}
