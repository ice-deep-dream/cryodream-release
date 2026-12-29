#!/bin/sh
# prepare runs before the editor. Only the final commit-msg pass rejects input.
set -eu
phase=$1
file=$2

reject() {
  [ "$phase" = prepare ] && exit 0
  printf '%s\n' 'cryodream: expected "type: subject" (one space), e.g. "fix: handle empty input".' >&2
  printf '%s\n' 'init feat fix style perf refactor test chore docs workflow build ci revert wip release deps merge sync' >&2
  exit 1
}

firstLine=
IFS= read -r firstLine < "$file" || [ -n "$firstLine" ] || reject
prefix=${firstLine%%:*}
type=${prefix##* }
case "$type" in
  init)     emoji='📦' ;;
  feat)     emoji='✨' ;;
  fix)      emoji='🐛' ;;
  style)    emoji='🎨' ;;
  perf)     emoji='⚡️' ;;
  refactor) emoji='🛠️' ;;
  test)     emoji='✅' ;;
  chore)    emoji='🔧' ;;
  docs)     emoji='📝' ;;
  workflow) emoji='⚙️' ;;
  build)    emoji='🔨' ;;
  ci)       emoji='🚀' ;;
  revert)   emoji='⏪️' ;;
  wip)      emoji='🚧' ;;
  release)  emoji='🎉' ;;
  deps)     emoji='🧩' ;;
  merge)    emoji='🔀' ;;
  sync)     emoji='🔄' ;;
  *) reject ;;
esac

case "$firstLine" in
  "$type: "*|"$emoji $type: "*) ;;
  *) reject ;;
esac
subject=${firstLine#*: }
case "$subject" in
  ''|[[:space:]]*) reject ;;
esac
[ "$prefix" = "$type" ] || exit 0

# Prefix the original bytes, including the body, comments and trailers.
tmp=$(mktemp "$file.XXXXXX")
trap 'rm -f "$tmp"' EXIT
{ printf '%s ' "$emoji"; cat "$file"; } > "$tmp"
cat "$tmp" > "$file"
