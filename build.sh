#!/bin/bash

set -euo pipefail

START_TIME=$(date +%s)

PROFILE="archlive"
OUTPUT="out"
WORK="work"

echo "Building PinOS..."

echo "==-==-==-==-==-==-==-==-==-==-==-=="
echo "          Building PinOS"
echo "==-==-==-==-==-==-==-==-==-==-==-=="

mkarchiso \
	-v \
	-w "$WORK" \
	-o "$OUTPUT" \
	"$PROFILE"

END_TIME=$(date +%s)
ELAPSED=$((END_TIME - START_TIME))

echo
echo "===-===-===-===-===-===-===-===-==="
echo "	       Build completed!"
echo "===-===-===-===-===-===-===-===-==="
echo
echo "Time Taken: ${ELAPSED} seconds"
echo "Output directory: $OUTPUT/"
