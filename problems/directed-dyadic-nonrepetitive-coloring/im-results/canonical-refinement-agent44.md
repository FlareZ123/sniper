# Canonical-palette refinement obstruction and finite extension barrier

Agent 44, 2026-12-02. Rigorous computational partial result for Dębski–Grytczuk–Pawlik, arXiv:2209.08507, §3 Problem 1. This is a restriction on a construction family, not a new unconditional lower bound or a complete solution.

## Canonical proper coloring

In D_n, write vertices as integers 0,...,2^n with edge i -> i+s for each power of two s dividing i, when the endpoint exists. The unique proper three-coloring, up to renaming, is i mod 3: every power of two is nonzero mod 3, and when each midpoint is added between adjacent previous-level endpoints its color is forced as the third color. In the infinite graph the compatible definition is i*2^(-n) mod 3. A refinement assigns disjoint palettes to the three base residues; equivalently the original coloring factors onto the proper three-coloring via a color-name map. Palette capacities a,b,c are positive.

**Theorem.** The minimum number of colors of a directed nonrepetitive refinement of the proper three-coloring of D_7 is exactly eight. In particular every infinite construction that refines the canonical three-coloring requires at least eight colors, regardless of how its auxiliary labels are chosen.

Proof of lower bound: any refinement with at most seven colors fits one of the 15 positive ordered capacity triples summing to seven (pad unused slots). Generate every directed path with even vertex count 2p, 1<=p<=5, in D_7. Discard paths whose two halves disagree in base residue at any corresponding position, since those can never form a square in a refinement. Exactly 19,488 paths remain. For each path in decreasing vertex order r_0>...>r_(2p-1), the only newly assigned color at vertex r_0 can complete a square iff its auxiliary label equals that at r_p and all p-1 earlier pairs r_j,r_(p+j), 1<=j<p, already agree. Search left to right with labels independently normalized by order of first use in each residue. This preserves one representative of every coloring under within-palette label permutations. The search recursively tries every nonforbidden label already used or the next unused label, up to its palette capacity. Every forbidden assignment is witnessed by an actual path; no other pruning occurs. As the graph is directed strictly to the right, assigning a new largest vertex cannot introduce any new square except one ending there. The exact [C++ certificate](../sims/refinement7.cpp) enumerates all valid prefixes, including the empty prefix, for all 15 capacity triples.

| Capacities (residues 0,1,2) | Valid normalized prefix visits | Longest valid prefix |
|---|---:|---:|
| 115 | 8 | 7 |
| 124 | 2150 | 31 |
| 133 | 39294 | 37 |
| 142 | 7220 | 39 |
| 151 | 13 | 9 |
| 214 | 645 | 31 |
| 223 | 16330174 | 81 |
| 232 | 18868962 | 80 |
| 241 | 4756 | 39 |
| 313 | 2706 | 29 |
| 322 | 3943519 | 77 |
| 331 | 28231 | 45 |
| 412 | 292 | 23 |
| 421 | 476 | 23 |
| 511 | 8 | 5 |

Total 39,228,454 visits; no length-129 prefix for any triple. A separate Z3 bitvector encoding of the 19,488 base-square paths also returned UNSAT for 322,232,223,331,313,133. The C++ replay is the self-contained exhaustive certificate, without any dependence on an external solver.

Upper certificate: assign vertex i the ordered pair (i mod 3, w_i), where the 129-symbol auxiliary word w is

    000212002101202000101002112202000211112101201000011112212110001010211201102110000202111101002000201211010012110002112001011110000

The capacities are (3,2,3). The [all-period verifier](../sims/refinement_witness.py) checks every possible middle edge by forward-product reachability as in the earlier six-color note. It returns no square; the eight distinct pairs are used. Thus the restricted minimum is eight, not merely a bound on a fixed period cap.

## Existing six-color witness cannot refine one more level

The earlier explicit six-color D_6 witness has no six-color extension to D_7 that keeps the old vertices fixed (including under a global color permutation). A separate [reverse-product exact search](../sims/extend_fixed6.cpp) colors D_7 left to right, fixing all even-indexed vertices to their D_6 labels and disallowing each odd vertex from matching the fixed next even neighbor. At new vertex v with candidate label t, for each x<v with color(x)=t, any new square ending at v with x the last vertex of its first half gives a reverse matched path from (x,v) to some (a,b) with x->b. Conversely such a matched path gives a square: all first-half vertices are <=x and all second-half vertices are >= the smallest successor of x, hence >x. Reverse paired steps use existing incoming edges and require equal earlier labels. The terminal test x->b is exact; it also checks p=1 separately as properness. No period cap or search cutoff is used. Deterministic replay exhausts 4,368,942 valid prefix visits and the longest assigned prefix has length 76. This excludes only that specific witness, not other six-color D_6 assignments. It also explains why blindly refining the previously saved witness is unproductive.

## Finite-state midpoint schemes cannot work at any palette size

A useful analytic constraint on constructive search: if an interval has a state from a finite set S, its midpoint label is a fixed function of the state, and the left and right child states are fixed functions of that state, no such recursive scheme can give an infinite directed nonrepetitive coloring. On the rightmost nested intervals, states follow iteration of one fixed map R:S->S. They are eventually periodic, with preperiod mu and period lambda satisfying mu+lambda<=|S|. Consecutive midpoints on this right spine form a directed path (they are adjacent via dyadic subdivision). The midpoint colors repeat on two consecutive lambda-blocks by depth mu+2lambda<=2|S|. In particular D_n cannot be colored this way with n>=2|S|; every successful depth-n deterministic scheme needs strictly more than n/2 states. This includes fixed endpoint-color midpoint rules, finite-state transducers reading binary interval addresses, and any fixed periodic depth rule after adding the depth phase to the state. The conclusion does not exclude nonperiodic depth-dependent or growing-state schemes.

## Scope

Unrestricted chi_nr(D*) still lies between six and twelve. The refined result is a proven obstruction to a broad but special family, not a global eight-color lower bound; the earlier six-color D_6 witness need not refine the canonical three-coloring. In particular there is no solution-count change. External novelty and independent persistent-agent review of these new results remain pending. A next constructive route should allow a color to occur in several base residues, or investigate nonperiodic coordinated layer labels rather than fixed finite-state substitution.
