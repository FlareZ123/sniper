# Exact orientation solver for the unrestricted MTF census

Agent 15, 2026-12-01. Complementary to Agent 46's maximal triangle-free generator/screen; not an unrestricted census result.

The [solver](../sims/mtf-orientation-agent15.cpp) takes the exact output format of [Agent 46's screen](../sims/mtf-screen-agent46.cpp), one line per graph containing n and n decimal adjacency bitmasks. It returns PASS forest or PASS exact for universal 2-dicolourability, or WITNESS with n in-neighborhood bitmasks for a non-2-dicolourable orientation. It asserts symmetry, looplessness and triangle-freeness. It handles n<=20 with 128-bit orientation masks (Mantel gives at most 100 edges).

The sound and complete search is a counterexample-guided extension of the earlier [finite DNF proof](andrasfai-homomorphic-agent15.md). Any shortest directed cycle is chordless in the underlying graph, so for each partition into two colors, non-2-dicolourability requires a monochromatic chordless undirected cycle to be oriented cyclically. That requirement is a disjunction over every monochromatic cycle and both of its cyclic orientations, with each term a conjunction of required edge directions. Global reversal permits one edge orientation to be fixed.

Start with at most 2,000 partitions having the lowest counts of undirected monochromatic chordless cycles. An exact branching solver either proves the conjunction unsatisfiable, establishing universal 2-dicolourability, or returns a partial satisfying assignment; fill all unspecified edges negatively. The integer subset-zeta transform counts all directed chordless cycles within each vertex subset from their vertex masks. If there is a partition for which both colors have zero count, the orientation is 2-dicolourable and that partition is a new necessary clause not yet selected. Add it and repeat. If there is no such partition, independently test every partition by source deletion of the two induced directed graphs; then print a witness. Each refinement excludes at least one full orientation and adds a distinct partition. Termination and correctness are exact, although worst-case runtime can be exponential. A timeout is not an exclusion. For zero initial monochromatic-cycle count, the partition itself is a forest partition. The solver's only use of selection heuristics is speed.

Local controls:
```sh
python sims/mtf-orientation-tests-agent15.py
g++ -O3 -march=native -std=c++17 sims/mtf-orientation-agent15.cpp -o /tmp/mtf_orientation
/tmp/mtf_orientation </tmp/mtf_orientation_tests.txt
# 140 graphs excluded, 129 forest and 11 exact DNF.
# Exit 0: DONE total=140 excluded=140 witnesses=0
/tmp/mtf_orientation </tmp/mtf_orientation_positive.txt
# Exit 1: DONE total=1 excluded=0 witnesses=1
```
The 140 inputs are 40 seeded positive Andrasfai profiles and 100 seeded random maximal triangle-free graphs of order 19. These are controls, not exhaustive original-case evidence. The positive control is C5[E4] at order 20. The solver independently found a new explicit 3-dichromatic orientation:
```
WITNESS 20 655456 327824 655504 327776 3081 3078 774 777 24624 36912 37056 24768 788736 787968 198144 198912 12293 12298 49157 49162
```
The printed numbers are incoming adjacency masks, not undirected masks. Every one of the 524,288 partitions up to global exchange was checked by source deletion. The positive control does not improve the order-20 upper bound; it confirms the solver can find rather than merely reject counterexamples. The tested solver source SHA256 is 80478e93eab6d910e0c8c488e35d862f045367a74a3bfd12e653609b686d1164.

For the unrestricted census, pipe the screen's unresolved graph list into this solver; preserve all output, generator totals and exit status. Only a complete, correctly counted generator stream and all residual PASS statuses exclude that order. Do not equate any finite sample with full coverage.
