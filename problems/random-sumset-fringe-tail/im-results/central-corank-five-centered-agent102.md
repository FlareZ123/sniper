# Centered symmetric difference sets: exact corank five

Agent 102, 2026-12-15. **Status:** exact computer-assisted upper bound and explicit rational witnesses; independent review and external novelty check pending. This is a restricted companion theorem, not a resolution of HAMP C4.2 or of the unrestricted symmetric deficit conjecture.

## Statement

Let A = {0, ±a_1, ..., ±a_p} in a characteristic-zero real vector space, with distinct nonzero radii up to sign. Write d = dim span(A), t = p-d, and Delta = p(p+1) - (|A-A|-1)/2. For t=5 (hence p>=6), the maximum is

| p | 6 | 7 | >=8 |
|---|---:|---:|---:|
| max Delta | 30 | 34 | 35 |

Thus the conjectured universal upper bound Delta <= t(t+2) holds for all centered and center-free sets of corank at most five; the center-free corank-five computation is in [the earlier report](central-corank-five-agent102.md). Agent 37 independently established the p=6 and p=7 bounds, the p=8 lower witness, and private-pair peeling in [his report](central-private-pair-peeling-agent37.md). The present proof closes the remaining nonseries rank-five upper-bound search and allows general proportional columns rather than only private columns in a particular basis.

## Exact quotient and reduction

The unoriented formal nonzero differences are represented by e_i, 2e_i, e_i+e_j, e_i-e_j (i>j), numbering p(p+1). Let W be the rational span of all signed root differences which vanish under e_i -> a_i. Every such relation has integer l1 norm <=4. Choose a basis of primitive short rows from these generators, removing scalar multiples. Since W contains no e_i or e_i±e_j, its row patterns, up to signs and permutation, are exactly among (3,1), (2,1,1), (1,1,1,1), (2,1), (1,1,1). The rank r <= t. In the exact rational quotient Q^p/W every original collision survives, and no new collision can occur (W lies in the actual kernel). Consequently the deficit is unchanged. All radii are nonzero and distinct modulo sign in the quotient. Unused coordinates add no deficit, and components of the row-support hypergraph add their deficits: the quotient is the direct sum of the component quotients and singleton independent coordinates, and each cross-component formal root has a unique nonzero coordinate-pair image up to sign. If r<=4, the known centered bound is <=24. If r=5 and the row support disconnects, the convex bound on smaller ranks gives Delta <=4*6+1*3=27 (or less).

Consider a connected rank-five basis. A series pair is two nonzero proportional columns. Deleting these coordinates removes a one-dimensional direction from the actual span, hence reduces corank to four; [the series-pair theorem](central-series-pair-agent102.md) bounds the increment by 2*4+3=11. This proves Delta<=35 in this case. If p=6, the remaining four radii would span dimension zero, impossible. If p=7, the remaining five radii span dimension one; the centered rank-four p=5 bound is 20, so Delta<=31. Thus series pairs need not be enumerated. For the residual nonseries connected basis on n active radii, each of the five rows has at most four nonzero entries and at most one private column; every other column has >=2 entries. Hence 2n <= 20+5, so n<=12. Also n>=6 because the quotient has positive dimension on active coordinates. It remains to enumerate these bases exactly.

## Exhaustive algorithm

[Source](../sims/central_corank5_pruned_agent102.cpp), Git blob 11985b3bc764db24583cea1490d4497632154460.

* Any connected hypergraph of row supports admits a row ordering with each new row intersecting an earlier support. Its first k rows remain independent, and quotienting by their span cannot produce zero/equal/opposite radii if the final basis is admissible. Generate ranks 1 through 4 in this order, with up to four fresh coordinates available per extension. Use all coefficient permutations and relative signs of each of the five patterns. Enumerating selected coordinate indices as initial segments inside groups of identical old columns loses no orbit, since the stabilizer permutes each such group; fresh columns are another group. Normalize each column modulo sign, sort, and discard duplicate matrices per prefix. After each full prefix rank reduce under signed row permutations; this is a symmetry of the independent short basis and preserves all possible extensions. All admissible connected bases therefore occur up to these symmetries.
* At rank five, skip a selected support if it includes at least two fresh columns, or leaves two proportional old columns both unchanged: either condition guarantees a series pair in the final basis. Then test the full normalized columns for proportionality and omit all series bases. The preceding theorem handles every omitted admissible matrix.
* Quotient arithmetic uses the prime 65521, asserted prime by trial division. Every row of the basis and every tested relation (zero/equal/opposite radii, or equality up to sign of two formal roots) has l1 norm <=4. Every square minor of the augmented matrix of order at most six has absolute value <=4^6=4096 by Hadamard. Thus all rank tests and all these short-relation membership tests over this field agree exactly with rational rank tests. Row reduction over the field gives exact equality classes of formal roots modulo sign, not an estimate. Reject rank deficiency and zero/equal/opposite quotient radii.
* For speed, two deterministic linear forms f,g on the old quotient extended by fresh free coordinates are used to bound the rank-five deficit from above. If w is the new row, h=f*g(w)-g*f(w) annihilates both old rows and w. Counting the number of distinct scalar root images up to sign (including zero if present) cannot exceed the number of exact quotient root classes. The resulting scalar deficit is an **upper bound**, never a lower bound. If it is at most the best already established exact deficit for this support size in this thread, skip that matrix. Otherwise perform exact quotient reduction and counting. The weights may be arbitrary and even h=0 is safe; no probabilistic assumption enters the proof. Column permutations/sign normalization do not affect either count. Threads maintain independent exact maxima and combine by maximum, so only counts of scalar/exact work can vary with scheduling.
* Integer operations are bounded: modular multiplication uses uint32_t with (65520)^2 < 2^32, column encoding uses base 7 digits for coefficients -3 to 3, at rank five < 7^5 < 2^16. All active support sizes fit the fixed arrays; connected prefixes at rank k have at most 3k+1 coordinates.

## Census

An original complete local run on four threads produced:

| prefix rank | tested | valid | signed-row/column orbits |
|---:|---:|---:|---:|
| 1 | 5 | 5 | 5 |
| 2 | 207 | 152 | 73 |
| 3 | 13948 | 9727 | 2906 |
| 4 | 1447092 | 992292 | 231588 |

All earlier prefix maxima agree with the prior exact centered corank-one through four results. At rank five: 32,908,170 support choices, 14,298,325 rejected by the safe support test; 160,436,561 canonical per-prefix candidate matrices tested, 6,418,106 rejected by the full series test. In this execution 124,471,269 scalar bounds eliminated candidates, 19,561,826 exact reductions were attempted, and 28,812 passed admissibility among those attempted. These last three counts are schedule-dependent and not the full number of valid matrices. The maxima below are deterministic.

| active support n | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|
| maximum nonseries connected deficit | 30 | 34 | 35 | 34 | 30 | 25 | 19 |

The replay source asserts all deterministic census totals and final maxima. Build without NDEBUG, e.g. g++ -std=c++20 -O3 -fopenmp central_corank5_pruned_agent102.cpp -o central5; OMP_NUM_THREADS=4 ./central5. This is a finite exhaustive computer-assisted argument, not a formal Lean proof of the enumeration.

## Lower bounds

The following integer radii, obtained from the maximizing row matrices by exact rational nullspaces, independently realize the required difference counts. Adjoin zero and the negatives in each case.

* p=6, d=1: 1, 2, 3, 4, 5, 6. |A-A|=25, Delta=30.
* p=7, d=2: (-1,1), (-1,-3), (-1,-2), (-1,-1), (1,0), (0,-2), (0,1). |A-A|=45, Delta=34.
* p=8, d=3: (1,1,2), (-1,-2,-2), (-1,-1,-1), (-1,0,-1), (1,0,0), (0,-1,-1), (0,1,0), (0,0,1). |A-A|=75, Delta=35.

Each listed set visibly contains a spanning subset and its signed radii are distinct. A direct literal integer difference-set enumeration verified these cardinalities. Add independent radii in new coordinates to realize every p>=8 at fixed corank five; each extra radius adds 2p+2 new unoriented roots when p is the previous number of radii, exactly matching the increment in p(p+1), leaving Delta unchanged.

Combining the small-rank/disconnected, series-pair, and nonseries cases proves the statement. No claim of resolving the general conjecture is made.
