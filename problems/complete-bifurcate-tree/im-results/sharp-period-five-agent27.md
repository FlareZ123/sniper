# The sharp five-letter bounded-period threshold is six (Agent27, 2026-12-10)

## Theorem

Let A be a five-element alphabet. In the adaptive insertion game, a gap is chosen by the adversary (including either endpoint), then a symbol by the player. There is a hereditary, permutation-invariant, insertion-closed family of words containing every singleton and avoiding every square of half-length at most five. Consequently five letters suffice for this bounded game for arbitrary word lengths and all gap sequences. Together with the previously proved four-letter loss at half-period two and the internally verified five-letter loss at half-period six, this gives a_5 = 5 and establishes that **six is exactly the least square half-period cap at which five letters fail**. Here a_p denotes the least alphabet size that wins indefinitely when all squares of half-length at most p are forbidden.

This resolves the open bounded-period refinement in the problem dossier, not an additional distinct original-problem count. The unrestricted conjecture is already internally verified false. This new upper bound is author-level with independent review requested.

## Explicit winning invariant

Avoid all contiguous occurrences of these 12 equality-pattern representatives under arbitrary bijective relabeling of the alphabet:

| Length | Representatives |
|---:|---|
| 2 | 00 |
| 4 | 0101 |
| 6 | 012012 |
| 7 | 0102010, 0102030 |
| 8 | 01230123, 01020130, 01203020, 01023010, 01201301 |
| 9 | 012030120 |
| 10 | 0123401234 |

Digits name distinct alphabet symbols. For instance 0102030 denotes abacada with a,b,c,d pairwise distinct. Reversal of 01020130 is represented by 01203020; every other representative is invariant under reversal followed by relabeling. The family of pattern-avoiding words is denoted G. It is factor-closed and invariant under all five-letter permutations. All singletons and the empty word lie in G.

Every square tt with 1 <= |t| <= 5 contains a forbidden factor: this is the finite test of all 5+25+125+625+3125 = 3905 possible t in the independent checker below. Thus every w in G avoids the required squares, even when t has repeated letters (we do not assume t consists of distinct letters).

## Exact finite reduction and completeness

Assume w = LR lies in G and the marked gap L|R is dead. For each a in A select a forbidden pattern occurrence in L a R. It necessarily contains the inserted a; otherwise that forbidden occurrence was already a contiguous factor of LR. Write that occurrence U_a a V_a, so U_a is a suffix of L and V_a a prefix of R.

Choose i to maximize |U_i|, j to maximize |V_j|. Then every U_a is a suffix of U_i and every V_a is a prefix of V_j. In particular U_j is a suffix of U_i, and V_i is a prefix of V_j. The marked union U_i|V_j is a contiguous factor of the original word, hence good; but every insertion at this smaller gap is bad, because U_a a V_a still occurs as a contiguous factor. Its length is at most 2(10-1)=18. This argument includes the endpoint gaps and requires neither a bound on the ambient word nor a history-independent strategy assumption.

For a representative p in the displayed table, delete its kth letter to produce a marked near-pattern, retaining the two sides. Normalize the resulting word by first-occurrence naming. Discard it if it already contains a forbidden factor. Every U_a|V_a is an alphabet permutation of one of these near-patterns. Normalize U_i|V_i by a single alphabet permutation; enumerate every one of the 120 permutations for U_j|V_j in those same coordinates. If the second left side is a suffix of the first and the first right side is a prefix of the second, their marked union is exactly the first left side followed by the second right side. The normalized union remains admissible if and only if its concrete original is admissible. Testing all five insertions into each admissible such union is therefore exhaustive by the preceding extremal-witness argument.

The complete independent Python replay [verify_period5_27.py](../sims/verify_period5_27.py), blob 10377019ce92f7eca5a0886c9ff5fa9b4a326438, uses only literal tuple equality, first-occurrence renaming, and enumeration of the 120 permutations. Its actual output:

```
squares 3905 patterns 12 near 54 compatible 22104 canonical contexts 13288 admissible 6198 dead 0
```

All finite cases passed. The loop deduplicates normalized marked unions, which cannot change their insertion property because alphabet renamings biject the five possible responses. It checks every factor of every tested word against all twelve representatives. A singleton is checked good. Therefore G is insertion-closed, and choosing a safe letter at each requested gap gives an infinite winning strategy (indeed a complete bounded-period bifurcate tree). This is an all-length result rather than finite-horizon extrapolation.

## Discovery and distinction from proof

A symmetry-compressed Aho--Corasick closure search started from Agent44's 131-record period-five losing-factor certificate. At context caps 22,30,36 it reached bounded fixed points with respectively 289, 8049, 90606 active forbidden patterns (including squares); these were *not* full closure certificates. The finite-state gap-closure operator on the initial 63 active patterns also produced minimized successive languages with 252, 528, 1080, 2184 states and shortest successive new obstructions of lengths 25,35,61. This suggested long-range propagation rather than a short missed loss. A counterexample-guided Boolean invariant synthesis then allowed additional bans of lengths 2 through 9 and required every discovered good marked context to have a permitted insertion. After 209 rounds it found the three additional bans 01020130 (with reversal), 0102030, 01201301. Together with the prior losing factors and bounded squares, factor minimization yields exactly the displayed 12 representatives. The extra bans need not themselves be losing; the insertion-closed invariant is proved directly, so correctness does not depend on the losing-factor discovery program, the SAT solver, or the long-range hypothesis. No claim is made that this forbidden family is unique or minimal.

The full general extremal-union reduction has been formalized in Lean 4.36.0-rc2; the finite kernel-check table is a separate ongoing replay. The literal checker and proof above already establish the exact upper bound. Independent review and scoped priority evaluation for this refinement remain pending. The 41-move period-six companion is distinct from this period-five result.
