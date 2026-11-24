#!/bin/sh
# Builds one zip per path on occamsites.com, each a set of skill folders ready to
# unzip into an assistant's skills folder. Attach both to a GitHub release; the site
# links to releases/latest/download/<name>.zip, so the names must not change.
#
#   occamsites-new-site.zip      Starting fresh: build, then host
#   occamsites-convert-site.zip  Moving a site: convert, using the build and host skills
set -eu
cd "$(dirname "$0")/.."
rm -rf dist && mkdir dist

bundle() {
  name=$1; shift
  (cd skills && zip -qr "../dist/$name.zip" "$@" -x '*.DS_Store')
  echo "dist/$name.zip:"; unzip -Z1 "dist/$name.zip" | grep 'SKILL.md$' | sed 's/^/  /'
}

bundle occamsites-new-site      simple-static-sites host-on-cloudflare-pages
bundle occamsites-convert-site  convert-existing-site simple-static-sites host-on-cloudflare-pages
