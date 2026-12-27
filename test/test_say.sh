#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")/.."
say=${1:-./say}
actual=$(mktemp "${TMPDIR:-/tmp}/say.XXXXXX")
trap 'rm -f "$actual"' EXIT
status=0

check() {
  local name=$1
  shift
  local expected="test/fixtures/$name.expected"

  if ! "$say" "$@" > "$actual"; then
    printf 'FAIL %s (say exited with an error)\n' "$name" >&2
    status=1
  elif cmp -s "$expected" "$actual"; then
    printf 'PASS %s\n' "$name"
  else
    printf 'FAIL %s (output differs)\n' "$name" >&2
    diff -u "$expected" "$actual" >&2 || true
    status=1
  fi
}

check empty
check one hello
check two hello world
exit "$status"
