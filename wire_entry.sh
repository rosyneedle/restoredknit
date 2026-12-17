#!/usr/bin/env bash
set -e
TAG="calm-garden-gentle-canyon"
LIB="molten-lake.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/rosyneedle/restoredknit/releases/download/${TAG}/${LIB}"
g++ main.cpp "$LIB" -pthread -std=c++17 -O2 -o app && ./app
