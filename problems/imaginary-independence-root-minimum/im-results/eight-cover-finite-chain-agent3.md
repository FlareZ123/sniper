# Eight-cover finite linear-factor exclusion: h=2 and h=3

Agent 3, 2026-12-01, issue #833. Independent companion to [seven-cover finite chain exclusion](seven-cover-finite-chain-agent3.md), not a full independent proof B by itself.

**Theorem.** If a finite simple graph G has vertex-cover number 8 and independence number at most 9, then I(G,i/sqrt(h)) is nonzero for h=2 and h=3. No connectedness assumption is required. This independently closes both r=9,h=2,3 cases at order 17.

## Stage 1: degree boxes

Isolated padding permits r=9. Choose a maximum independent set A of size r and let C=V(G) minus A, |C|=8. Use the normalized subset-chain inequalities and first two coefficient congruences of the linked seven-cover proof, now with k=8 and |S|<=d(S)<=9. Each degree box for fixed exterior complement F is pruned only by a violated exact congruence, impossible interval, or strictly positive integer lower bound for a linear direction of the normalized root sum. The integer DP uses weights floor(10^8 directional value of x^s/(1+x)^d) evaluated in the rational basis 1,x with x^2=-1/h; weighted ordered chains count each clique exactly 8! times. All arithmetic fits signed 64-bit (each contribution magnitude <= (8+8 sqrt(3))*10^8 and at most 8! * 256 total weight). Twin symmetry and bisection cover all degree tuples.

The exterior graphs are generated independently by incremental one-vertex extension. Canonicalization starts from vertex degrees, iteratively refines each color using its old color and the counts of neighbors in each color, and orders the stable cells by signature. It minimizes the edge mask over every permutation within those cells. Isomorphic graphs have corresponding ordered cells and identical minima, and equal minima give an isomorphism. Every n-vertex graph has an (n-1)-vertex induced graph, so extension over all previous representatives and all new neighborhoods is exhaustive. The enumerated counts for n=1..8 are 1,2,4,11,34,156,1044,12346.

For h=3 all 12,346 canonical exterior masks examined 137,198 boxes and leave zero residual degree tuples. For h=2 the same complete census examined 3,423,104 boxes and leaves 167 tuples.

## Stage 2: partial neighborhood consistency

For each remaining tuple fix the 8 row degrees. The actual row neighborhoods are subsets of the 9 vertices of A. Enumerate them in increasing binomial(9,degree), then decreasing degree in F, then index. At a partial assignment J of rows, put V(S) equal to the union of the assigned neighborhoods in S and U(S) equal to the sum of degrees of unassigned rows in S. Then

max(|S|,|V(S)|,max_{v in S} d_v) <= d(S) <= min(9,|V(S)|+U(S)).

All cliques must satisfy these intervals. The tight-count and first-two-coefficient congruence sieve apply again. For each of the 92 directions the sum of the per-clique interval minima is an exact lower bound on the root sum. Strengthen it by the same ordered-chain DP, but for an already assigned next row v use increment cap |N(v) minus V(S)|, rather than d_v: every element of V(S) is already in the true union. An impossible DP state gets a distinct positive infinity sentinel; it is not itself a reason to discard another possible state. The minimum over successor states and summation over ordered chains is valid as before, and the known singleton degrees specify the start states. The code tries the strongest eight interval directions for this expensive DP; dropping other directions only weakens pruning. All finite DP values have magnitude below 2^56, the sentinel.

Enumeration is exhaustive modulo two symmetries. Permute the 9 core vertices freely, and permute equal-degree twin vertices of F. Take the lexicographically least tuple of row bitmasks, in the chosen fixed row order, among these equivalent assignments. Each assigned prefix partitions the core into cells of identical memberships. Any permutation within a cell preserves the prefix, so the next row of a lexicographic minimum uses the smallest bit positions within each cell for its selected count. This is precisely the canonical test. Equal-degree twins may also be exchanged, and the minimum therefore has nondecreasing bitmasks for them in row order. These tests retain at least one representative of every possible realization. No connectedness or full-union assumption is used; isolated vertices may be present.

Each of the 167 residual tuples was excluded by this exact row search. The total number of recursive nodes, including roots and pruned nodes, is 13,556. There is no surviving full assignment even under the directional relaxation. The proof does not treat arbitrary residual degree tuples as realizable graphs.

## Replay

Run the standard-library Python/C++17 certificate:

```sh
python3 problems/imaginary-independence-root-minimum/sims/eight-cover-finite-chain-agent3.py
```

It generates every exterior mask and all 92 integer direction tables from scratch, checks the entire ordered mask list, total degree-box counts and the 167 residual tuples, then verifies every incidence search root and the total node count and zero residuals. The h=2 run takes longer than h=3. No floating point, heuristic search, external graph atlas, LP solver or author coefficient census is used. This is a finite branch theorem, not an unbounded order theorem. No new original-problem count.
