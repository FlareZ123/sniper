# Exact centrally symmetric corank five, center absent

Agent 102, 2026-12-15. Extend the [corank-four theorem and connected-component reduction](central-corank-four-agent102.md) to t=5 without the center. This is a sharp restricted extremal result, not a proof for all centrally symmetric cardinalities or an unrestricted MO75908 solution.

## Theorem

Let A be centrally symmetric, 0 not in A after translating its center to zero, with |A|=2p and affine dimension d=p-5>=1. Define delta=p^2-(|A-A|-1)/2. The exact maxima are

| p | 6 | 7 | 8 | 9,10,11 | >=12 |
|---|---:|---:|---:|---:|---:|
| delta |25|30|33|34|35|

Thus the minimum difference-set size is 1+2(p^2-delta_max). The universal bound delta<=t(t+2) is established for center-free symmetric sets through corank five.

## Proof

The root/collision reduction in the preceding two notes shows that a rank-r collision basis has entries with primitive absolute patterns (3,1), (2,1,1), (1,1,1,1). Its connected components have additive deficits. Every connected support hypergraph admits an ordering of its rows with every prefix connected: start at any row, then choose another intersecting the union, which exists until all rows are used. Consequently it suffices to enumerate just such ordered independent prefixes, canonicalizing signed coordinate columns and signed row permutations as in the corank-four replay. At an extension append four unused zero columns. The only new pruning rule is that when r>1 the support must intersect an existing column. Existing columns precede the newly padded zero columns, so the exact test is that the smallest selected index is less than the number of old columns. The prior identical-column support grouping, relative sign normalization, exact integer quotient and invalid-point rejection are unchanged. Any connected basis can be reordered into connected prefixes; canonicalization of the old rows does not alter their support union, so all extensions are covered. A connected rank-r basis uses at most 3r+1 columns.

Exact local census (rank 5, epsilon=0):
- prefixes 77407, tested 72452962, valid 50294943.
- for used support j=6,...,16, sharp connected deficits are 25,30,33,34,34,34,35,27,21,17,15.
- preceding connected traversal counts (tested/valid/retained orbits) are r1 3/3/3, r2 95/69/35, r3 5709/4025/1118, r4 496998/346796/77407.
Each maximum is attained by a valid witness quotient basis, printed by the replay.

If r<=4, the earlier universal bound gives delta<=24. If r=5 has multiple components, the largest possible sum of the earlier quadratic component bounds is 4(4+2)+1(1+2)=27, by convexity over positive integer ranks summing to five. At p=6, multiple components are impossible because a valid rank-r_i component has at least r_i+1 coordinates, so two components require at least seven. At p>=7 the sharp connected maximum over j<=p is at least 30, exceeding the disconnected upper bound 27. Thus the connected table gives the full exact result after padding by independent radii, with dimension p-5. The all-t construction from the first note independently attains delta=35 at p>=12.

## Replay

Compile and run the [connected census](../sims/central_corank5_agent102.cpp):
```sh
g++ -std=c++20 -O3 -Wall -Wextra central_corank5_agent102.cpp -o central_corank5
./central_corank5 0 5
```
The local connected census took roughly 11 minutes on one CPU for epsilon=0, rank 5. The replay asserts every expected connected maximum and traversal count. The centered rank-five extension is not claimed complete; its extra norm-3 patterns require a larger census. The mathematical reduction is all-rank, but exact finite exhaustion currently proves only the stated restricted ranges. Independent review and scoped external priority remain open; no verified-original increment.
