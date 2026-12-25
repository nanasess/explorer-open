#!/usr/bin/env bash
# Runs without Windows: wslpath and powershell.exe are replaced with stubs.
set -euo pipefail
cmd=$(cd "$(dirname "$0")/.." && pwd)/explorer-open
tmp=$(realpath "$(mktemp -d)")
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/stub" "$tmp/a, b"
cat >"$tmp/stub/wslpath" <<'STUB'
#!/usr/bin/env bash
printf 'W:%s\n' "$2"
STUB
cat >"$tmp/stub/powershell.exe" <<'STUB'
#!/usr/bin/env bash
printf '%s|%s\n' "$WSLENV" "$EXPLORER_OPEN_ARG"
STUB
chmod +x "$tmp"/stub/*
export PATH="$tmp/stub:$PATH"
file="$tmp/a, b/it's \$x レポート.html"
touch "$file" "$tmp/-dash"
cd "$tmp"

fail=0
check() { # name expected actual
  if [ "$2" = "$3" ]; then echo "ok: $1"; else
    printf 'NG: %s\n  expected: %s\n  actual:   %s\n' "$1" "$2" "$3"; fail=1
  fi
}
v=EXPLORER_OPEN_ARG
check "no argument" "$v|\"W:$tmp\"" "$("$cmd")"
check "directory" "$v|\"W:$tmp/a, b\"" "$("$cmd" "a, b")"
check "file is selected" "$v|/select,\"W:$file\"" "$("$cmd" "$file")"
check "after --" "$v|/select,\"W:$tmp/-dash\"" "$("$cmd" -- -dash)"
check "several paths" 2 "$("$cmd" "$file" "a, b" | wc -l)"
rc=0; out=$("$cmd" nope 2>&1) || rc=$?
check "missing path" "1 explorer-open: no such file or directory: nope" "$rc $out"

mkdir "$tmp/install" "$tmp/bin"
ln -s "$cmd" "$tmp/bin/explorer-open"
linked=$tmp/bin/explorer-open
skill=skills/explorer-open/SKILL.md
check "path named install" "$v|\"W:$tmp/install\"" "$("$linked" install)"
check "install to project" "Installed: $tmp/.claude/$skill" "$("$linked" install --skills)"
check "install for agents" "Installed: $tmp/.agents/$skill" "$("$linked" install --skills=agents)"
check "install globally" "Installed: $tmp/cfg/$skill" \
  "$(CLAUDE_CONFIG_DIR="$tmp/cfg" "$linked" install --skills --global)"
check "skill content" "$(cat "$(dirname "$cmd")/$skill")" "$(cat "$tmp/cfg/$skill")"
rm -r "$tmp/cfg/skills/explorer-open"
ln -s "$tmp/install" "$tmp/cfg/skills/explorer-open"
rc=0; CLAUDE_CONFIG_DIR="$tmp/cfg" "$linked" install --skills --global >/dev/null 2>&1 || rc=$?
check "symlinked skill is kept" "1 0" "$rc $(find "$tmp/install" -type f | wc -l)"
exit "$fail"
