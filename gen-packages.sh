#!/bin/sh
# Rebuild Packages from debs/ (latest version per Package id), then Release.
# Convention: every package id starts with com.iiAXun.
set -e
cd "$(dirname "$0")"
export XPREFIX="com.iiAXun."
python3 build-index.py
sh gen-release.sh
