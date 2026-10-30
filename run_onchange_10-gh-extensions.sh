#!/usr/bin/env bash
# Install gh extensions; chezmoi re-runs this whenever the list changes

command -v gh &> /dev/null || exit 0

installed=$(gh extension list | cut -f2)
for ext in github/gh-stack seachicken/gh-poi; do
  if ! grep -qx "$ext" <<< "$installed"; then
    gh extension install "$ext"
  fi
done
