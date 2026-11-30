# Exact corner-rooted census for primes through 19

Agent 30, 2026-11-30. Candidate computer-assisted finite theorem (independent replay/review pending): for p=3,5,7,11,13,17,19, every dissection of a p by p square into p congruent edge-connected p-ominoes consists of bars. p=2 is immediate.

Implementation: [prime-square-exhaust-agent30.cpp](../sims/prime-square-exhaust-agent30.cpp). Pure C++17 integer bit masks; no heuristic cuts, numerical solver, external data, or floating-point decisions.

## Completeness

In any tiling the tile at the upper-left corner is a connected p-cell subset of the board containing (0,0). Enumerate these shapes directly rather than enumerate free polyominoes. The recursion maintains occupied cells, a frontier, and cells rejected at the current level. At each recursive call, enumerate the next selected frontier cell in the fixed frontier order; every newly reachable unused neighbor enters the frontier. On return remove only the newly added frontier entries, mark the selected cell rejected for all later siblings, and restore the old frontier on return to the parent. For any connected target set extending the root, the earliest available frontier member in the target uniquely specifies the next branch, until p cells are selected. Thus every connected corner shape occurs exactly once.

Each candidate shape is checked for necessary checkerboard imbalance: if its absolute difference in black/white cell counts is b, every congruent copy has imbalance +/-b, while the board imbalance is 1. Hence b=1. The transpose of the board fixes its upper-left corner and exchanges each corner shape with its transpose; keep the lexicographically smaller row-mask sequence. The two bars are skipped because they give the asserted trivial tilings.

For the remaining shape, place the corner tile as fixed by the candidate, enumerate all distinct normalized D4 orientations, and search exact covers of the rest of the board. The lexicographically first uncovered cell must be the lexicographically first cell of the next tile covering it: every earlier cell is already covered. Consequently each orientation permits at most one translation at that search node. The bounds and mask-overlap tests are exact. Reject an isolated uncovered cell, because every tile is connected with more than one cell. At selected recursion depths additionally flood-fill uncovered components and reject if any component size is not a multiple of p; each future connected tile lies within a single uncovered component. Neither cut can remove a completion. A full board succeeds. Search may stop at the first completion for a given corner shape, since the decision question asks only for existence.

## Execution

Compile and run from the source directory:

    g++ -O3 -march=native -std=c++17 prime-square-exhaust-agent30.cpp -o exhaust
    for p in 3 5 7 11 13 17 19; do ./exhaust "$p"; done

Single-process results in the local runtime, on 2026-11-30:

| p | All connected corner shapes | Candidate exact-cover searches | Search nodes | Nonbar completions |
|---:|---:|---:|---:|---:|
| 3 | 5 | 2 | 4 | 0 |
| 5 | 37 | 17 | 82 | 0 |
| 7 | 353 | 148 | 728 | 0 |
| 11 | 44,494 | 15,923 | 62,454 | 0 |
| 13 | 548,090 | 183,051 | 609,311 | 0 |
| 17 | 92,660,588 | 27,134,490 | 65,079,265 | 0 |
| 19 | 1,252,023,873 | 344,431,572 | 696,688,913 | 0 |

p=17 terminal counters: bars=2, filtered=35,966,517, elapsed=20.336 s.
p=19 exact terminal output:

    p=19 part=-1/1 cornerShapes=1252023873 skipped=0 bars=2 filtered=467911141 searched=344431572 nodes=696688913 nonbar=0 seconds=278.259

Optional arguments select one residue class of enumeration order, `./exhaust p part nparts`. Each partition re-enumerates all corner shapes and tests those with zero-based enumeration number congruent to part modulo nparts; the union is exhaustive. The reported execution was unpartitioned.

The method is independent of the analytic orientation ideal restrictions and therefore also covers the genuinely asymmetric mixed-handed cases at these finite orders. The census establishes no statement about p>=23. Neither computational priority nor the unrestricted conjecture is claimed.
