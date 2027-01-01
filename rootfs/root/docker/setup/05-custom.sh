#!/usr/bin/env bash
# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
##@Version           :  202701010240-git
# @@Author           :  CasjaysDev
# @@Contact          :  CasjaysDev <docker-admin@casjaysdev.pro>
# @@License          :  MIT
# @@Copyright        :  Copyright 2027 CasjaysDev
# @@File             :  05-custom.sh
# @@Description      :  Install the Bun runtime
# - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
# shellcheck shell=bash
set -eo pipefail

version="${LANG_VERSION:-latest}"
installer="/tmp/bun-install.sh"

if [[ "$version" != "latest" && ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  printf 'Invalid LANG_VERSION: %s\n' "$version" >&2
  exit 78
fi

printf 'Installing Bun version: %s\n' "$version"
if ! curl --fail --location --silent --show-error --connect-timeout 30 --max-time 180 \
  https://bun.sh/install --output "$installer"; then
  printf 'Unable to download the Bun installer\n' >&2
  exit 69
fi

if [[ "$version" == "latest" ]]; then
  if ! bash "$installer"; then
    printf 'Bun installer failed for latest\n' >&2
    exit 69
  fi
else
  if ! bash "$installer" "bun-v$version"; then
    printf 'Bun installer failed for version %s\n' "$version" >&2
    exit 69
  fi
fi

if [[ ! -x "$HOME/.bun/bin/bun" || ! -x "$HOME/.bun/bin/bunx" ]]; then
  printf 'Bun installer did not provide bun and bunx\n' >&2
  exit 69
fi
install -m 0755 "$HOME/.bun/bin/bun" /usr/local/bin/bun
install -m 0755 "$HOME/.bun/bin/bunx" /usr/local/bin/bunx
rm -r -- "$HOME/.bun"
rm -f -- "$installer"
bun --version
