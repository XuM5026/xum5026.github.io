#!/bin/sh
# Rebuild Packages from debs/ (latest version per Package id), then Release.
# Convention: every package id starts with com.iiAXun5026.
set -e
cd "$(dirname "$0")"
export XPREFIX="com.iiAXun5026."
python3 build-index.py
sh gen-release.sh
