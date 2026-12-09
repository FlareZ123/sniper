#!/bin/sh
set -eu

python3 generate_connected8_agent77.py --output connected8.g6
python3 prepare_connected8_agent77.py

g++ -O3 -std=c++17 connected_order8_agent77.cpp -o check_connected8
./check_connected8 parity_bad8.g6 parity_bad8.txt connected8-witnesses.csv

g++ -O3 -std=c++17 connected_order9_agent77.cpp -o check_connected9
./check_connected9 connected8_edges.txt connected9-witnesses.csv

python3 verify_connected_palette_agent77.py --check-isomorphism-duplicates
sha256sum connected8.g6 connected8-witnesses.csv connected9-witnesses.csv
