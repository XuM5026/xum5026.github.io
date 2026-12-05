#!/bin/sh
# Generate Release + compressed Packages after adding/removing debs.
# Usage: sh gen-release.sh [Label]
set -e
cd "$(dirname "$0")"
LABEL="${1:-XuN5026}"
{
  echo "Origin: XuN5026"
  echo "Label: $LABEL"
  echo "Suite: stable"
  echo "Version: 1.0"
  echo "Codename: ios"
  echo "Architectures: iphoneos-arm iphoneos-arm64 iphoneos-arm64e"
  echo "Components: main"
  echo "Description: $LABEL - APT repo"
} > Release.debs
rm -f Packages.gz Packages.bz2 Packages.xz
gzip -9kf Packages
bzip2 -9kf Packages 2>/dev/null || true
xz -9kf Packages 2>/dev/null || true
echo "Release.debs + Packages(.gz/.bz2/.xz) regenerated"
