#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

input=./internet_friends_A1.svg
output=./dist
preview_width=1024

mkdir -p "$output"
rsvg-convert -f pdf -o "$output/internet_friends_A1.pdf" "$input"
rsvg-convert -f pdf -o "$output/internet_friends_A1_borderless.pdf" -s versions/borderless.css "$input"
rsvg-convert -f png -w "$preview_width" -o "$output/internet_friends_A1.png" "$input"
rsvg-convert -f png -w "$preview_width" -o "$output/internet_friends_A1_borderless.png" -s versions/borderless.css "$input"
