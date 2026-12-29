#!/usr/bin/env bash
# Points Formula/kite.rb at the latest stable release of zerodha/kite-cli.
# Needs `gh` with a token. Changes nothing if the formula is up to date.
set -euo pipefail

repo=zerodha/kite-cli
formula=$(cd "$(dirname "$0")/.." && pwd)/Formula/kite.rb

tag=$(gh release view --repo "$repo" --json tagName --jq .tagName)
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected release tag: $tag" >&2; exit 1; }
new=${tag#v}
old=$(sed -n 's|.*/download/v\([0-9.]*\)/.*|\1|p' "$formula" | sort -u)
[[ $old =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "no single version in $formula: $old" >&2; exit 1; }
if [[ $new == "$old" ]]; then
  echo "kite $new is up to date"
  exit 0
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "$tag" --repo "$repo" --pattern '*.tar.gz' --dir "$work"
cp "$formula" "$work/kite.rb"
sed -i.bak -e "s|/download/v$old/kite-$old-|/download/$tag/kite-$new-|" "$work/kite.rb"

for target in {aarch64,x86_64}-{apple-darwin,unknown-linux-musl}; do
  archive=kite-$new-$target.tar.gz
  # Only an archive that the release workflow built for this tag may go in.
  gh attestation verify "$work/$archive" --repo "$repo" \
    --signer-workflow "$repo/.github/workflows/release.yml" --source-ref "refs/tags/$tag" >/dev/null
  sha256=$(shasum -a 256 "$work/$archive" | cut -d' ' -f1)
  sed -i.bak -e "/\/$archive\"\$/{n;s/sha256 \"[0-9a-f]*\"/sha256 \"$sha256\"/;}" "$work/kite.rb"
  [[ $(grep -c "$sha256" "$work/kite.rb") == 1 ]] || { echo "no checksum set for $target" >&2; exit 1; }
done

cp "$work/kite.rb" "$formula"
echo "kite $old -> $new"
