#!/bin/sh
# Without SHELL unset, the installer edits ~/.bash_profile.
set -e
mise install
for agent in claude codex antigravity; do
  env -u SHELL glen install --agent "$agent"
done
