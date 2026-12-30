#!/usr/bin/env bash
# Source this script in any shell; it does not edit global configuration.
export GAMEFORGE_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export GAMEFORGE_CACHE="${GAMEFORGE_CACHE:-$GAMEFORGE_HOME/.gameforge}"
export PATH="$GAMEFORGE_CACHE/bin:$GAMEFORGE_CACHE/prefix/bin:$GAMEFORGE_CACHE/web/node_modules/.bin:$GAMEFORGE_CACHE/sculta/node_modules/.bin:$GAMEFORGE_CACHE/design/node_modules/.bin:$GAMEFORGE_CACHE/prefix/bin/tools:$PATH:$GAMEFORGE_CACHE/python/build-tools/bin"
export CMAKE_PREFIX_PATH="$GAMEFORGE_CACHE/prefix${CMAKE_PREFIX_PATH:+:$CMAKE_PREFIX_PATH}"
export GIT_SSL_CAINFO="${CODEX_PROXY_CERT:-${GIT_SSL_CAINFO:-/etc/ssl/certs/ca-certificates.crt}}"
