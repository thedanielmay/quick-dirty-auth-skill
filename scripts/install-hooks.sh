#!/bin/sh
# Link this repo's pre-commit hook into .git/hooks, which git does not clone.
set -eu
root=$(git rev-parse --show-toplevel)
chmod +x "$root/scripts/hooks/pre-commit"
ln -sf ../../scripts/hooks/pre-commit "$root/.git/hooks/pre-commit"
echo "linked pre-commit -> scripts/hooks/pre-commit"
