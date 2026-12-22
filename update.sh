#!/bin/sh
# Writes the newest published version of Khana and its checksums into Casks/khana.rb.
set -eu
cd "$(dirname "$0")"
version=$(gh release view --repo Serajian/khana --json tagName --jq '.tagName | ltrimstr("v")')
echo "$version" | grep -qxE '[0-9]+(\.[0-9]+)+'
sums=$(gh release download "v$version" --repo Serajian/khana --pattern SHA256SUMS --output -)
sum() { echo "$sums" | sed -n "s/^\([0-9a-f]\{64\}\)  Khana-$version-macos-$1\.dmg\$/\1/p" | grep .; }
arm=$(sum aarch64)
intel=$(sum x86_64)
export version arm intel
perl -pi -e '
  s/^(  version )".*"/$1"$ENV{version}"/;
  s/(arm:\s+)"[0-9a-f]{64}"/$1"$ENV{arm}"/;
  s/(intel:\s+)"[0-9a-f]{64}"/$1"$ENV{intel}"/;
' Casks/khana.rb
