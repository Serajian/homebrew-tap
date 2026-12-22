#!/bin/sh
# Writes the newest published version of an app and its checksums into its cask: ./update.sh khana
set -eu
cd "$(dirname "$0")"
app=$1
case $app in
  khana) list=SHA256SUMS ;;
  homa) list=checksums.txt ;;
  *) echo "unknown app: $app" >&2; exit 1 ;;
esac

version=$(gh release view --repo "Serajian/$app" --json tagName --jq '.tagName | ltrimstr("v")')
echo "$version" | grep -qxE '[0-9]+(\.[0-9]+)+'
sums=$(gh release download "v$version" --repo "Serajian/$app" --pattern "$list" --output -)
new=$(mktemp)
sed "s/^  version \".*\"/  version \"$version\"/" "Casks/$app.rb" >"$new"

# put <computer, as the cask names it> <file, as the release names it>
put()
{
  sum=$(echo "$sums" | awk -v file="$2" '$2 == file { print $1 }' | grep -xE '[0-9a-f]{64}')
  sed "s/\( $1: *\)\"[0-9a-f]\{64\}\"/\1\"$sum\"/" "$new" >"$new.next"
  mv "$new.next" "$new"
}
case $app in
  khana)
    put arm "Khana-$version-macos-aarch64.dmg"
    put intel "Khana-$version-macos-x86_64.dmg"
    ;;
  homa)
    put arm "homa_${version}_darwin_arm64.tar.gz"
    put intel "homa_${version}_darwin_amd64.tar.gz"
    put arm64_linux "homa_${version}_linux_arm64.tar.gz"
    put x86_64_linux "homa_${version}_linux_amd64.tar.gz"
    ;;
esac
cat "$new" >"Casks/$app.rb"
rm "$new"
