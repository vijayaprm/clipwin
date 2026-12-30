#!/usr/bin/env bash
# Removes clipwin and its Super+V shortcut. Other custom shortcuts are kept.
set -euo pipefail

SCHEMA="org.gnome.settings-daemon.plugins.media-keys"
BASE="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/clipwin-popup/"

EXISTING=$(gsettings get "$SCHEMA" custom-keybindings)
REMAINING=$(python3 - "$EXISTING" "$BASE" <<'PY'
import ast, sys
existing, base = sys.argv[1], sys.argv[2]
items = [] if existing.strip() == "@as []" else ast.literal_eval(existing)
print([i for i in items if i != base])
PY
)

gsettings set "$SCHEMA" custom-keybindings "$REMAINING"
gsettings reset-recursively "$SCHEMA.custom-keybinding:$BASE"
rm -f "$HOME/.local/bin/clipwin-popup" "$HOME/.local/share/applications/clipwin.desktop"

echo "clipwin removed. GPaste is still installed and still tracking your clipboard."
