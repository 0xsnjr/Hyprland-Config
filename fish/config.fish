if status is-interactive
# Commands to run in interactive sessions can go here
end

# Add pyenv to PATH
set -gx PATH $HOME/.pyenv/bin $PATH

# Initialize pyenv for Fish
status --is-interactive; and pyenv init --path | source
status --is-interactive; and pyenv init - | source

starship init fish | source
