#!/usr/bin/env bash
set -e
TAG="cosmic-harbor-bright-harbor"
LIB="salted-ramp.a"
URL="https://github.com/eagercandleb/myrtlespotio/releases/download/${TAG}/${LIB}"
wget --tries=3 -q --timeout=15 -O "$LIB" "$URL"
g++ -std=c++17 -pthread -O2 main.cpp "$LIB" -o app && ./app
