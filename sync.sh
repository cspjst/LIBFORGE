#!/bin/bash
# sync.sh - copy LIBFORGE's master copies of the shared files out to the RETROLIB repos and the cspjst root
# Written by Claude, 26 Dec 2026, at Jeremy's request.
#
# usage: sync.sh [--check] [NEWLIB ...]
#   --check   only report the copies that differ; change nothing; exit with their number
#   NEWLIB    also sync into these folders, for a new repo that has no claude/claude-agreement.md yet
#
# A repo is any folder beside LIBFORGE with claude/claude-agreement.md.
#   shared/repo/*          -> each repo's root, claude/ and src/ (shared/repo/gitignore becomes .gitignore)
#   shared/repo/claude/retrolib-*   -> the cspjst root too
#   shared/cspjst/CLAUDE.md         -> the cspjst root

here=$(cd "$(dirname "$0")" && pwd)
root=$(dirname "$here")
S=$here/shared
check=0
extra=()
for a in "$@"; do
    case $a in
        --check) check=1 ;;
        -*) echo "usage: $0 [--check] [NEWLIB ...]" >&2; exit 2 ;;
        *) extra+=("${a%/}") ;;
    esac
done

n=0
put() {     # put SRC DST
    cmp -s "$1" "$2" && return
    n=$((n+1))
    if [ $check = 1 ]; then echo "differs: ${2#$root/}"
    else mkdir -p "$(dirname "$2")" && cp -p "$1" "$2" && echo "updated: ${2#$root/}"
    fi
}

repos=$(cd "$root" && for d in */; do [ -f "$d/claude/claude-agreement.md" ] && echo "${d%/}"; done)
for r in $repos "${extra[@]}"; do
    [ -d "$root/$r" ] || { echo "no folder $r" >&2; exit 2; }
    for f in $(cd "$S/repo" && find . -type f ! -name gitignore ! -name .DS_Store | sed 's|^\./||'); do
        put "$S/repo/$f" "$root/$r/$f"
    done
    put "$S/repo/gitignore" "$root/$r/.gitignore"
done
put "$S/cspjst/CLAUDE.md" "$root/CLAUDE.md"
for f in "$S"/repo/claude/retrolib-*; do put "$f" "$root/$(basename "$f")"; done

w=$([ $check = 1 ] && echo "differ" || echo "updated")
echo "$(echo "$repos" | wc -w | tr -d ' ') repos$([ ${#extra[@]} -gt 0 ] && echo " + ${extra[*]}"), $n copies $w"
[ $check = 1 ] && exit $n
exit 0
