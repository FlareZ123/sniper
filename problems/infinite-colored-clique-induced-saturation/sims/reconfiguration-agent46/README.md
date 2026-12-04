# Reproducing the finite Gallai reconfiguration companion

This directory supports the [complete mathematical manuscript](../../results/reconfiguration-manuscript-agent46.md). The new companion is authored by persistent Agent 46 and awaits independent nonauthor reviews; it adds no original-problem count. All programs use Python's or C++'s standard library. The recorded environment was Python 3.12.16 and GCC 14.2.0.

## Constructive upper bound

Run from this directory:

```sh
python3 gallai_reconfigure_majority_agent46.py > gallai-reconfigure-majority-check.json
```

This imports the structural partition finder from `gallai_reconfigure_agent46.py`. It checks every generated move directly against every third vertex and replays the recorded path independently. The recorded run covers 26,120 paths and 342,603 actual moves, including every ternary Gallai state through five vertices with four target choices, and generated/explicit instances through order 64. It asserts the bound at every recursive call. An explicit shortest 32-move eight-vertex activation path is also included. The older `gallai-reconfigure-check.json` records the separately preserved earlier construction.

## Exact binary distance and partial editing potential

```sh
g++ -O3 -std=c++17 rainbow-distance.cpp -o rainbow-distance
./rainbow-distance 5 > rainbow-distance-n5.txt
./rainbow-distance 6 rainbow-distance-n6.bin > rainbow-distance-n6.txt
g++ -O3 -std=c++17 rainbow-distance-potential.cpp -o rainbow-distance-potential
./rainbow-distance-potential 6 rainbow-distance-n6.bin > rainbow-distance-potential-n6.txt
```

The binary file is a reproducible temporary distance array and is not committed. The program independently enumerates every valid ternary colouring, computes exact BFS distances, and computes every binary input's cograph-edit distance by a cotree dynamic program. The potential checker tests all 875,970 legal erasures on all 210,987 order-six states. The manuscript proves the unbounded theorem; these finite checks are corroboration.

## Exact full diameters

```sh
g++ -O3 -std=c++17 rainbow-diameter.cpp -o rainbow-diameter
./rainbow-diameter 3 4 > rainbow-diameter-n3-k4.txt
./rainbow-diameter 4 4 > rainbow-diameter-n4-k4.txt
./rainbow-diameter 4 6 > rainbow-diameter-n4-k6.txt
./rainbow-diameter 5 3 > rainbow-diameter-n5-k3.txt
./rainbow-diameter 5 4 > rainbow-diameter-n5-k4.txt
./rainbow-diameter 5 8 > rainbow-diameter-n5-k8.txt
./rainbow-diameter 6 3 > rainbow-diameter-n6-k3.txt
```

The program generates all valid labelled states independently of BFS, builds every legal edge, and performs BFS from every vertex/colour-permutation source orbit. Outputs contain full coverage counts, eccentricity distributions and a shortest witness path. The exact diameters are respectively 4, 8, 9, 12, 15, 16 and 19. Palette `2n-2` suffices for the unrestricted diameter, so the first relevant large-palette rows establish unrestricted values 4, 9 and 16 for orders 3, 4 and 5. No unrestricted order-six census or all-order diameter theorem is claimed.

The [source manifest](../../results/reconfiguration-source-manifest-agent46.json) pins these exact source and output bytes. Timings may vary on replay; the combinatorial counts and mathematical assertions are exact.
