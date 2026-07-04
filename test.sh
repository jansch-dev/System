#!/usr/bin/env bash
# configure bashrc
cat << 'EOF' >> ~/.bashrc
export EDITOR="nvim"
export VISUAL="nvim"
eval "$(starship init bash)"
EOF
