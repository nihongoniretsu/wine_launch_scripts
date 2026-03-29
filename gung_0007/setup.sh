#!/bin/bash
# Setup script for 殻ノ少女 FULL VOICE HD SIZE EDITION (Kara no Shoujo HD)
# Run this once before using launch.sh
set -euo pipefail

PROTON="${PROTON:-$HOME/.steam/steam/steamapps/common/Proton - Experimental}"
export WINEPREFIX="$HOME/.local/share/kara_no_shoujo_hd"
export WINE="$PROTON/files/bin/wine"
export LD_LIBRARY_PATH="$PROTON/files/lib:$PROTON/files/lib/wine/i386-unix${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

# Check dependencies
command -v winetricks >/dev/null 2>&1 || { echo "ERROR: winetricks not found. Install it first (e.g. sudo apt install winetricks)"; exit 1; }
[ -x "$WINE" ] || { echo "ERROR: Proton not found at $PROTON"; exit 1; }

# Create wineprefix if needed
if [ ! -d "$WINEPREFIX" ]; then
    echo "Creating wineprefix..."
    "$WINE" wineboot -u 2>/dev/null
fi

# 1. Install CJK fonts (MS Gothic/Mincho replacements via Source Han Sans, unifont, etc.)
echo "Installing CJK fonts..."
winetricks cjkfonts

# 2. Install native d3dx9_43.dll (required by the game engine's Himorogi.dll)
echo "Installing d3dx9_43..."
winetricks d3dx9_43

# 3. Set Windows system locale to Japanese (codepage 932 / Shift-JIS)
echo "Setting Japanese locale in registry..."
REGFILE=$(mktemp --suffix=.reg)
cat > "$REGFILE" << 'EOF'
Windows Registry Editor Version 5.00

[HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Nls\Language]
"Default"="0411"
"InstallLanguage"="0411"

[HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Nls\CodePage]
"ACP"="932"
"OEMCP"="932"
"MACCP"="10001"

[HKEY_CURRENT_USER\Control Panel\International]
"Locale"="00000411"
"sLanguage"="JPN"
"sCountry"="Japan"
EOF
"$WINE" regedit "$REGFILE" 2>/dev/null
rm -f "$REGFILE"

echo "Setup complete. Run ./launch.sh to start the game."
