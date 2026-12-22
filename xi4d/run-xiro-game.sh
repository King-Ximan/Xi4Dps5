#!/bin/sh
# Xi4Dps5: start one of Xi's PS5 game builds through KytyPS5 (Linux / macOS).
#
#   ./run-xiro-game.sh XiWorld                 game folder xi4d/games/XiWorld
#   ./run-xiro-game.sh /path/to/GameFolder     any folder that holds eboot.bin
#   ./run-xiro-game.sh XiWorld --fullscreen    extra options go to kyty_emulator
#   ./run-xiro-game.sh --list                  show the game folders and what is in them
#
# Exit codes: 0 game ran, 2 eboot.bin missing, 3 kyty_emulator missing.
set -u
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
emu="$root/kyty_emulator"

list_games() {
	for d in "$here"/games/*/; do
		name=$(basename "$d")
		if [ -f "$d/eboot.bin" ]; then state="ready (eboot.bin found)"; else state="waiting for eboot.bin"; fi
		echo "  $name: $state"
	done
}

if [ $# -lt 1 ] || [ "$1" = "--list" ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
	echo "Usage: $0 <XiWorld|Lantern|Redline|Sentinel|game folder> [kyty_emulator options]"
	echo "Game folders in $here/games:"
	list_games
	[ $# -lt 1 ] && exit 1 || exit 0
fi

game="$1"; shift
if [ -d "$game" ]; then dir=$(cd "$game" && pwd); else dir="$here/games/$game"; fi

if [ ! -f "$dir/eboot.bin" ]; then
	echo "Xi4Dps5: no eboot.bin in $dir"
	echo "Copy the game's PS5 build there first (see PUT-EBOOT-HERE.txt in that folder)."
	exit 2
fi
[ -f "$dir/sce_sys/param.json" ] || echo "Xi4Dps5: note: $dir/sce_sys/param.json is missing; the game will start without a title or system software version."
if [ ! -x "$emu" ]; then
	echo "Xi4Dps5: kyty_emulator not found next to the xi4d folder ($emu)"
	exit 3
fi
echo "Xi4Dps5: starting $dir"
exec "$emu" --game "$dir" "$@"
