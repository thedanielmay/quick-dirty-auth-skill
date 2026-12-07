#!/bin/sh
# Link this repo's hooks into .git/hooks, which git does not clone.
# Run once after cloning, then any commit is checked by scripts/hooks/pre-commit.
set -eu
root=$(git rev-parse --show-toplevel)
cd "$root"
for hook in scripts/hooks/*; do
  [ -f "$hook" ] || continue
  name=$(basename "$hook")
  chmod +x "$hook"
  ln -sf "../../scripts/hooks/$name" ".git/hooks/$name"
  echo "linked $name -> scripts/hooks/$name"
done
