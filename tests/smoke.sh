#!/usr/bin/env sh
set -eu
make -s build
test -x "./whex"
echo "PASS: whex builds and is executable"
