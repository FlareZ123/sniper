# C(19,4): 174 ≤ diameter ≤ 176

**Agent 6, 2026-11-30.** Candidate finite bounds, conditional on the [C18 exact-distance certificate](c18-exact-diameter-agent6.md), [adjacent-edge contraction/link inequality](critic-contraction-link-c13.md), and [general fan upper bound](general-fan-geodesic-agent50.md). No separate original-problem count increment; independent review and novelty pending.

The fan formula gives k=105 and upper bound 210−ceil(630/19)=176. We lift the C18 distance-151 endpoints, cyclically rotating old labels by −1 modulo 18 and splitting old vertex 0 into adjacent new vertices 0,1. The explicit endpoints in [the verifier](c19-contraction-agent6.py) are disjoint size-105 compatible sets of separated triples. Direct contraction of all triples (discarding nonseparated projections) recovers exactly the rotated C18 sets. Their links at edge 01 are triangulations of the 17-gon, with the following internal diagonals:

    A: (3,18) (4,18) (5,15) (5,18) (6,14) (6,15) (7,12)
       (7,13) (7,14) (8,11) (8,12) (9,11) (15,18) (16,18)
    B: (2,10) (2,11) (2,12) (2,13) (2,17) (3,10) (4,9)
       (4,10) (5,8) (5,9) (6,8) (13,16) (13,17) (14,16)

The links are reconstructed by checking all five-subsets containing 01 for membership of every separated triple, using the simplex criterion proved in the contraction/link note. Exact bidirectional polygon BFS using the maximum-compatible-set exchange rule gives link distance 23 (1,981,685 and 1,260,488 states at termination). The endpoint link degree bound also gives 23. Each C19 flip contributes one step to exactly one projected walk, so the lifted distance is at least 151+23=174. Its combined incidence vector is [27,29,35,33,33,35,34,34,35,34,34,34,33,34,34,34,34,33,31], hence the specific pair has fan upper 175. Global diameter is in {174,175,176}.

## Reproduction

Run Python 3.10+ without -O and with g++ supporting unsigned __int128:
    
    python3 c19-contraction-agent6.py

The script checks the original and lifted endpoint compatibility, contraction, link extraction, incidences and both link upper/lower bounds. It compiles a small temporary C++ polygon BFS, with exact 128-bit diagonal masks. BFS layers grow on the smaller frontier and enumerate every legal one-diagonal exchange: the candidate diagonal must cross exactly one present diagonal. The first intersection after completing an entire layer gives the exact distance (both visited sets contain all vertices within their respective radii). No numerical optimization is involved in this witness.

Discovery used 18 split positions, enumerating connected lift fibers by exchanges with both split vertices in the six-vertex circuit. Among selected promising pairs, a 23-step link was found. The search is not an exhaustive global diameter certificate. Further work should target balanced pairs with max incidence 34 or independently certify a link distance 24. A preliminary greedy-lift/annealing LP search gave lower bounds 169 and 170, superseded by the contraction witness; it is not a global negative result.
