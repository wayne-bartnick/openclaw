#!/bin/bash
set -e

# configure git
git config --global init.defaultBranch main
git config --global user.name "Wayne Bartnick"
git config --global user.email "wayne.bartnick@gmail.com"

# configure git to use SSH for authentication
gh auth login --git-protocol ssh

# set up SSH config for connecting to the OpenClaw server.
# this allows us to use `ssh openclaw-server` to connect, and also sets up
# a local port forward for the OpenClaw CLI to communicate with the server.
echo "Setting up SSH config..."
mkdir -p ~/.ssh
cat >> ~/.ssh/config << 'EOF'
# SSH config for OpenClaw server
Host openclaw-server
  HostName prod-use1-srv-01
  User kmadmin
  LocalForward 18789 localhost:18789
  ServerAliveInterval 30
  ServerAliveCountMax 3
  ExitOnForwardFailure yes
EOF
chmod 600 ~/.ssh/config

# ensure `autossh` is available so the `postStartCommand` can run.
echo "Checking for autossh..."
if ! command -v autossh >/dev/null 2>&1; then
  echo "autossh not found — attempting to install..."
  if [ "$(id -u)" -eq 0 ]; then
    apt-get update && apt-get install -y autossh || true
  elif command -v sudo >/dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y autossh || true
  else
    echo "Cannot install autossh: need root or sudo. Rebuild the devcontainer or install manually."
  fi
fi

echo "Done!"