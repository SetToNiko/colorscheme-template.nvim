#!/usr/bin/env bash
# Gives the template a new name.
# Usage:  ./rename.sh <newname>        e.g.  ./rename.sh ocean
# Afterwards you load it with  :colorscheme ocean
set -euo pipefail

new="${1:-}"
if [[ ! "$new" =~ ^[a-z][a-z0-9_-]*$ ]]; then
	echo "Usage: ./rename.sh <newname>   (lowercase letters, digits, - or _)" >&2
	exit 1
fi

cd "$(dirname "$0")"
old="$(basename colors/*.lua .lua)"
if [[ "$old" == "$new" ]]; then
	echo "Already named $new."
	exit 0
fi

# Replace the name inside the files (whole word only)
grep -rlw "$old" colors lua README.md | xargs sed -i "s/\b$old\b/$new/g"

# Rename the file and the folder
mv "colors/$old.lua" "colors/$new.lua"
mv "lua/$old" "lua/$new"

echo "Renamed $old -> $new. Load it with  :colorscheme $new"
