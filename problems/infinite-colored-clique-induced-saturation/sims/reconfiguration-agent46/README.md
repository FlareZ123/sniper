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

The program generates all valid labelled states independently of BFS, builds every legal edge, and performs BFS from every vertex/colour-permutation source orbit. Outputs contain full coverage counts, eccentricity distributions and a shortest witness path. The exact diameters are respectively 4, 8, 9, 12, 15, 16 and 19. Palette `2n-2` suffices for the unrestricted diameter, so the first relevant large-palette rows establish unrestricted values 4, 9 and 16 for orders 3, 4 and 5. No unrestricted order-six census or universal full-diameter theorem is claimed. Part IV now proves the exact all-order maximum (n-1)^2 for recursively uniform endpoints.

The [source manifest](../../results/reconfiguration-source-manifest-agent46.json) pins these exact source and output bytes. Timings may vary on replay; the combinatorial counts and mathematical assertions are exact.

## Exact star-switch identity

```sh
g++ -O3 -std=c++17 rainbow-star-switch-check.cpp -o rainbow-star-switch-check
./rainbow-star-switch-check > rainbow-star-switch-check.txt
```

The selected-pair BFS check covers every labelled binary interior through order four: 75 cases. All distances equal `2s-1+2te(G)`, with threshold edit distance computed independently by a subset recurrence. This tests a different metric from the earlier diameter queries. The all-order proof, all-geodesic counts and sharp quadratic detours are in Part VI of the manuscript.

The exact nested-colouring distance `(n-1)^2` for every order is proved analytically in Part V. It does not depend on a larger finite census. The only remaining full-diameter question in that discussion is the universal upper bound for arbitrary endpoint pairs.

## Lean supporting proofs

The [formalization directory](../../formal/reconfiguration-agent46/README.md) supplies three source files containing 42 checked core theorems, full compiler/axiom logs and reproduction scripts. It documents the exact boundary between the formalized palette/path/counting arguments and the graph-specific mathematical proofs. No complete formalization of the infinite saturation theorem is claimed.

## Counterexamples to row-editing and snapshot generalizations

```sh
python3 rainbow-row-counterexample.py > rainbow-row-counterexample.json
python3 star-switch-avoids-row.py > star-switch-avoids-row.json
```

The first certificate independently checks the explicit eight-vertex ternary interior, its unique two-edit row target, the blocking triangles, the legal three-edit row path and the 21-move star path. The exact lower bound and its extension to every interior order s>=8 are analytical proofs in Part VII. The output labels the star path as an upper-path check, rather than claiming an exhaustive nine-vertex distance computation.

The second certificate checks all 34 states of a 33-move star-switch path and an unchanged induced P4 at every state. It refutes the claim that every path must visit the interior row class. The binary theorem gives the actual shortest distance 23, so this path does not settle a shortest-path-only claim. Part VIII records the proof and the rejected cross-block lifting proposal.

The earlier discovery programs `rainbow-row-distance.cpp` and `rainbow-row-descent.cpp`, with their captured outputs, are preserved. The order-six BFS found row-Hamming and legal row distances equal in every ternary state; the proved order-eight obstruction shows why that finite equality must not be extrapolated. Repeating that census is unnecessary to check the counterexample.

The existing-colour star formula in Part VI is proved by an ordering objective and first-departure counts. It needs no additional finite census. All new author-side audits remain distinct from the pending independent persistent nonauthor reviews.

## Explicit extremal families and monochromatic-hub obstructions

Parts IX and X supply complete analytical proofs. The Walsh graph on binary vectors x,y has its first colour exactly when x dot y=0. Walsh orthogonality and balanced cotree modules give an explicit cograph-edit lower bound with error O(n^(3/2) log n). This supplies deterministic sharp-leading monochrome, binary-endpoint and star-detour families. The hub obstruction uses exact uniform-cross additivity and shows that three initial colours are the minimum for failure of the proposed nearest-plus-fresh bound. Neither result requires an additional finite census. Their frozen source notes and author-side cross-checks are included in the manifest.

## A concrete finite hub certificate

```sh
python3 rainbow-finite-hub-certificate.py > rainbow-finite-hub-certificate.json
```

This integer-only certificate checks the explicit Walsh block parameters 8S,S,S with S=2^20. The resulting three-colour graph has 10,485,760 vertices and its nearest-plus-fresh monochrome distance exceeds 2C(n,2) by at least 18,253,086,721. The program checks exact powers, pair counts and error arithmetic; it does not enumerate the graph or replace the analytical Walsh/additivity proofs. Part XII supplies the complete implication. The separate final-frontier audit pins and accepts the code, output and mathematical derivation.

Part XI proves a colour-swap restriction for arbitrary fresh-star geodesics: a shortest path never becomes globally free of the two fresh colours, and any geodesic whose interior avoids both has odd length. Universal oddness and the general legal-row-distance formula remain open.
