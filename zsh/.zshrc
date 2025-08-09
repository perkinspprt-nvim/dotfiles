

autoload -U colors && colors	# Load colors
PS1="%B%{$fg[red]%}[%{$fg[yellow]%}%n%{$fg[green]%}@%{$fg[blue]%}%M %{$fg[magenta]%}%~%{$fg[red]%}]%{$reset_color%}$%b "

## EXPORTS

export TERM=xterm-256color
tmux source-file /Users/joseph/.config/tmux/tmux.conf
eval "$(zoxide init zsh)"
export PATH="/usr/local/opt/postgresql@15/bin:$PATH"
export PATH="/Users/joseph/.cargo/bin:$PATH"
export PATH="$HOME/.emacs.d/bin:$PATH"
export PATH="/usr/local/opt/gcc/bin:$PATH"
export PATH=$PATH:/Users/joseph/.spicetify
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
export XDG_CONFIG_HOME="$HOME/.config"

HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.config/zsh/.zsh_history

autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# starship shell prompt.
eval "$(starship init zsh)"
export STARSHIP_CONFIG=~/.config/starship/starship.toml


# JK Custom aliases 
alias lvim="/Users/joseph/.local/bin/lvim"
alias python='python3'
alias pip='pip3'
alias g++='g++ -std=c++11'

#Custom YT sampler with yt-dlp
ytsam() {
    echo "Thanks for Using YT-SAM!"

    local url=""
    local name=""
    local format="mp3"
    local target_dir=""

    while [[ "$#" -gt 0 ]]; do
        case $1 in
            -l|--url) url="$2"; shift ;;
            -n|--name) name="$2"; shift ;;
            -f|--format) format="$2"; shift ;;
            -d|--directory) target_dir="$2"; shift ;;
            *) echo "Unknown parameter passed: $1"; return 1 ;;
        esac
        shift
    done

    if [[ -z "$url" ]]; then
        echo "Usage: yt-sample -l <url> [-n <name>] [-d <directory>] [-f <format>]"
        return 1
    fi

    if [[ -z "$target_dir" ]]; then
        target_dir="."
    fi

    mkdir -p "$target_dir"

    if [[ -z "$name" ]]; then
        yt-dlp -x --audio-format "$format" --audio-quality 7 \
          --postprocessor-args "-b:a 48k" \
          -o "${target_dir}/%(title)s.%(ext)s" "$url"
    else
        safe_name=$(echo "$name" | sed 's/[^a-zA-Z0-9._-]/_/g')
        yt-dlp -x --audio-format "$format" --audio-quality 7 \
          --postprocessor-args "-b:a 48k" \
          -o "${target_dir}/${safe_name}.%(ext)s" "$url"
    fi
}

info() {
    if [ "$#" -ne 1 ]; then
        echo "Usage: file_info <path_to_file>"
        return 1
    fi

    local FILE="$1"

    # Check if the file exists
    if [ ! -e "$FILE" ]; then
        echo "Error: File '$FILE' does not exist."
        return 1
    fi

    # Gather file information
    local FILE_TYPE=$(file "$FILE")
    local FILE_SIZE=$(stat "$FILE" | grep 'Size:' | awk '{print $2}')  # Size in bytes
    local HUMAN_READABLE_SIZE=$(ls -lh "$FILE" | awk '{print $5}')  # Human-readable size
    local MODIFICATION_DATE=$(stat "$FILE" | grep 'Modify:' | awk '{$1=""; print $0}' | xargs)  # Last modification date

    # Display the information
    echo "File Information:"
    echo "-----------------"
    echo "File Path:         $FILE"
    echo "File Type:         $FILE_TYPE"
    echo "File Size (bytes): $FILE_SIZE"
    echo "File Size (human): $HUMAN_READABLE_SIZE"
    echo "Last Modified:     $MODIFICATION_DATE"
}


## Nvim as manpager.
man() { 
	env MANPAGER="nvim +Man!" man "$@"
}

# Define is a function to use sdcv as a star dict reader. 
define() {
  if [ $# -eq 0 ]; then
    echo "Usage: define <word or phrase>"
    return 1
  fi
  sdcv --data-dir /Users/joseph/Library/Dictionaries/stardict "$*" > /tmp/sdcv_output.txt
  nvim /tmp/sdcv_output.txt
}
