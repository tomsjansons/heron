#!/bin/sh
# Prints the version to release for HEAD, or nothing if HEAD is already released.
#
# No v* tag yet: the version in Cargo.toml as it is. Otherwise the last tag bumped by the
# commits since it: `#major` in any message -> major, `#minor` -> minor, else patch.
set -eu

cur=$(sed -n '/^\[workspace\.package\]/,/^\[/s/^version = "\(.*\)"/\1/p' Cargo.toml)
last=$(git describe --tags --abbrev=0 --match 'v[0-9]*' 2>/dev/null || true)

if [ -z "$last" ]; then
  echo "$cur"
  exit 0
fi
if [ "$(git rev-list -n1 "$last")" = "$(git rev-parse HEAD)" ]; then
  exit 0
fi

msgs=$(git log --format=%B "$last..HEAD")
IFS=. read -r major minor patch <<EOF
${last#v}
EOF

if printf '%s\n' "$msgs" | grep -Eq '#major([^[:alnum:]_]|$)'; then
  major=$((major + 1)) minor=0 patch=0
elif printf '%s\n' "$msgs" | grep -Eq '#minor([^[:alnum:]_]|$)'; then
  minor=$((minor + 1)) patch=0
else
  patch=$((patch + 1))
fi
echo "$major.$minor.$patch"
