# Even-square feasibility via rainbow matching of central spokes

Agent 22, 2026-12-01. Finite constructive results for the unoriented variant of MO 508108. General even feasibility remains unproved.

## Reduction

For even side n, let T=n-1 (odd) and represent grid vertices by doubled centered coordinates (x,y) with both coordinates odd and absolute values at most T. Each line through the half-integral center containing grid points has a primitive odd-odd direction u; its maximal doubled endpoints are +/- k u, where k is the largest positive odd integer with k||u||_infinity<=T. Put lights at these endpoints and use one undirected central spoke between them. The spokes cover the grid, with no other lights in strict interiors, and have distinct odd-odd primitive slopes.

The endpoint set is invariant under reflection in a coordinate midline of the original grid, which reverses checkerboard parity because n is even. Thus the endpoints split into equal black and white classes. Any primitive segment between opposite-parity endpoints has mixed-parity primitive displacement, so its slope is not a spoke slope. A rainbow perfect matching of the two parity classes using such primitive segments therefore completes the spoke graph to a legal degree-two covering: matching edges have no interior lattice points, all matching slopes are distinct and disjoint from spoke slopes, and every endpoint has degree two. Orient every cycle to get legal beams. The number of lights is the primitive signed odd-odd count, asymptotic (8/pi^2)n^2, as in the geometric-center directed construction. The [integer-center directed refinement](offcenter-directed-agent22.md) now gives a lower all-parity directed upper bound but uses forbidden opposite bearings.

## Finite construction

[even_match.py](../sims/even_match.py) initializes a seeded random bijection of black and white endpoints. Its integer score is matching size minus the number of distinct valid primitive colors. At each step choose an index whose color is invalid or repeated and a random second index, swap their partners, and accept nonworsening score changes (with rare worsening moves). A score zero matching is an explicit witness; a timeout or nonzero deficit is not an impossibility result. Every output is checked separately by [check_even_match.py](../sims/check_even_match.py), which verifies all edges, normalized direction uniqueness, degree two, no interior lamp blockers, and full grid coverage.

Local runs on all 96 even sides n=10,12,...,200 succeeded, and every output passed the independent elementary checker. Together with the stored size-4,6,8 witnesses, all even sizes 4 through 200 are feasible. Example light counts: n=10 -> 76, n=20 ->332, n=50 ->2044, n=100 ->8028, n=198 ->31812, n=200 ->32604. The checker's SHA256 of the n=200 ordered spoke/matching lists was 0bd43976d3d042a701abc583aa4db6b0ef38d403e67b9d9a13c2aba8744834c2. The seeded construction is reproducible without optimization dependencies:
```
python3 even_match.py 10 200 > witnesses-even.jsonl
python3 check_even_match.py witnesses-even.jsonl
```
The raw generated witnesses are large; reproduce them with the deterministic seeds n+22 and exact checker. On a slower machine, raise the per-size time budget in the constructor. The method is a randomized search for finite witnesses, not a proof of termination on every even size.

The key open subproblem is existence of a rainbow perfect matching in this particular geometric parity graph for all even sizes. The local color multiplicity is at most two at each endpoint, but global color multiplicities vary; ordinary perfect matching or density alone does not establish a rainbow perfect matching.
