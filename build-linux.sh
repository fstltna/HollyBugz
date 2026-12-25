#!/bin/sh
# Compile HollyBugz for the snap. Usage: ./build-linux.sh [amd64|arm64]
# Set HOLLYWOOD if Hollywood is not at ../Hollywood
set -e
cd "$(dirname "$0")"
HW="${HOLLYWOOD:-../Hollywood}"
ARCH="${1:-amd64}"
case "$ARCH" in
	amd64) TYPE=linux64 ;;
	arm64) TYPE=linuxarm64 ;;
	*) echo "Unknown architecture: $ARCH"; exit 1 ;;
esac
mkdir -p prebuilt
"$HW" HollyBugz.hws -compile "prebuilt/HollyBugz-$ARCH" -exetype "$TYPE"
chmod +x "prebuilt/HollyBugz-$ARCH"
echo "Built prebuilt/HollyBugz-$ARCH. Now run: snapcraft"
