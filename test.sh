#!/bin/sh
# Runs the package's tests with coverage: ./test.sh [binx test arguments]
#
# Every line must run (100%). The files in tests/data/ are what the zstd CLI
# writes (tests/data/make.sh): the tests compare BinX's bytes with them.
set -eu
cd "$(dirname "$0")"

binx test --coverage --min 100 "$@"
