#!/bin/sh
# Rebuild Packages from debs/ (latest version per Package id), then Release.
# Convention: every package id starts with com.XuM5026.45977128
#             (exactly that, or that + a suffix such as .dyyyip). Case-sensitive.
set -e
cd "$(dirname "$0")"
export XPREFIX="com.XuM5026.45977128"
python3 /var/minis/workspace/debs-src/build-index.py
sh gen-release.sh
