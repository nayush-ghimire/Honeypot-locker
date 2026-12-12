#!/usr/bin/env bash
dir=$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")
file="$dir/passwords.desktop"
mkdir -p "$dir"

cat > "$file" <<EOF
[Desktop Entry]
Type=Application
Name=passwords.txt
Icon=text-x-generic
Exec=loginctl lock-session
Terminal=false
EOF

chmod +x "$file"
gio set "$file" metadata::trusted true 2>/dev/null || true
