#!/usr/bin/env bash
# For each plugin pinned to a GitHub commit: if its repository has a newer GitHub release than the
# pin, open a pull request that moves the pin to the release's commit. Nothing merges by itself: a
# person reviews what the new version runs before the pin changes. Plugins without releases are left
# alone. DRY_RUN=1 prints what it would do.
set -euo pipefail
M=.claude-plugin/marketplace.json
jq -r '.plugins[] | select(.source.source == "github") | [.name, .source.repo, .source.sha] | @tsv' "$M" |
while IFS=$'\t' read -r name repo pinned; do
  if ! rel=$(gh api "repos/$repo/releases/latest" --jq '[.tag_name, .html_url] | @tsv' 2>/dev/null); then
    echo "$name: no release"; continue
  fi
  IFS=$'\t' read -r tag url <<< "$rel"
  sha=$(gh api "repos/$repo/commits/$tag" --jq .sha)
  if [ "$sha" = "$pinned" ]; then echo "$name: pinned to $tag"; continue; fi
  # only forward: a release that is not a descendant of the pin (a re-tag, a rewrite) needs a person
  status=$(gh api "repos/$repo/compare/$pinned...$sha" --jq .status)
  if [ "$status" != "ahead" ]; then echo "$name: $tag is $status of the pin; not moving it"; continue; fi
  version=${tag#v}
  branch="chore/pin-$name-$version"
  if [ -n "$(gh pr list --head "$branch" --state open --json number --jq '.[].number')" ]; then
    echo "$name: a pull request for $tag is open"; continue
  fi
  echo "$name: $pinned -> $sha ($tag)"
  [ "${DRY_RUN:-0}" = 1 ] && continue
  git switch -q -c "$branch" origin/main
  sed -i "s/\"sha\": \"$pinned\"/\"sha\": \"$sha\"/" "$M"
  jq -e . "$M" >/dev/null
  git commit -q -am "chore: pin $name to $version"
  git push -q --force origin "$branch"     # the bot's own branch; a closed attempt may have left it
  gh pr create --base main --head "$branch" --title "chore: pin $name to $version" --body "$(cat <<BODY
Moves \`$name\` to $repo@$sha, the commit of its release [$tag]($url).

Changes since the current pin: https://github.com/$repo/compare/$pinned...$sha

Before merging, read what the new version runs by itself (\`hooks/\`, scripts, MCP servers) and
update the table in README.md if it changed.
BODY
)"
  git switch -q -
done
