#!/usr/bin/env bash
# google antigravity

set -euo pipefail

ide-shortcut() {

	APP_DIR="$HOME/Downloads/Antigravity_IDE"

	EXEC_PATH="$APP_DIR/antigravity-ide"

	ICON_PATH="$APP_DIR/resources/app/resources/linux/code.png"
	

	DESKTOP_DIR="$HOME/.local/share/applications"
	DESKTOP_FILE="$DESKTOP_DIR/antigravity-ide.desktop"

	cat >"$DESKTOP_FILE" <<EOF
[Desktop Entry]
Name=Antigravity-IDE
Comment=Antigravity IDE
Exec="$EXEC_PATH" %U
Icon=$ICON_PATH
Terminal=false
Type=Application
Categories=Development;IDE;
StartupNotify=true
StartupWMClass=antigravity-ide
EOF

	chmod +x "$DESKTOP_FILE"

	# 刷新桌面应用数据库
	if command -v update-desktop-database >/dev/null 2>&1; then
		update-desktop-database "$DESKTOP_DIR"
	fi

}

$@