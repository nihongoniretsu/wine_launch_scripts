#!/bin/bash
PROTON="${PROTON:-$HOME/.steam/steam/steamapps/common/Proton - Experimental}"
export WINEPREFIX="$HOME/.local/share/kara_no_shoujo_hd"
export WINEDLLPATH="$PROTON/files/lib/wine/dxvk/i386-windows:$PROTON/files/lib/wine/i386-windows:$PROTON/files/lib/vkd3d/i386-windows"
export LD_LIBRARY_PATH="$PROTON/files/lib:$PROTON/files/lib/wine/i386-unix${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export WINEDLLOVERRIDES="d3dx9_43=n"

# Japanese locale for Shift-JIS support
export LANG=ja_JP.UTF-8
export LC_ALL=ja_JP.UTF-8

cd "$(dirname "$0")"
exec "$PROTON/files/bin/wine" explorer /desktop=KNS,1280x720 "Z:$(pwd)/殻ノ少女 HD.exe" "$@"
