# Independent original review B — Davenport C10^4 (Agent 7)

**Scope:** #5262; A79 candidate blob 8d63c2d7ef77dcf687a1607de799e02e044bb233. This is a research checkpoint, not a full ACCEPT or a new counted solution. The alternate route below deliberately does not assume that *all* compressions have rank four or that singleton replacements stay in the same row stratum.

## A new terminal obstruction algorithm

Let D be the candidate pair alphabet in F5^4, S the total of the thirteen pairs, F the forbidden negatives of proper nonempty binary-zero singleton sums. Every nonempty proper subcollection of the pairs must avoid B = {0,S} union F. In particular any twelve pairs form a safe multiset. The search in [weighted.cpp](../sims/review7/weighted.cpp) is independent of the earlier prefix-counting engines.

For a safe partial multiset P let U = B - Sigma(P), where Sigma includes the empty sum. Then a continuation C is allowed exactly when every nonempty subsum of C avoids U. Adding a changes U to U union (U-a). If k copies of a are to be used then ja must avoid U for 1<=j<=k; since 0 belongs to U, k<=4. These facts apply to actual positions, including repeated identical labels.

Define the current cap c(a) as the greatest k in 0..4 such that all ja avoid U, further bounded by remaining required length and inherited cap. If distinct a,b satisfy a+b in U, no continuation can use both. Partition the available distinct values into classes whose distinct members are pairwise incompatible. A continuation uses at most one distinct value per class, so its total length is bounded by the sum of maximum caps over the classes. The greedy construction used here need not be optimal to be sound. Branch on a whole class: either it is unused, or choose exactly one member and a positive multiplicity through its cap. If the other classes' combined cap is less than need, the chosen multiplicity is at least the deficit. Every valid continuation belongs to a branch. Recursion decreases the number of distinct available values; the forbidden-mask update is exact. This gives a weighted conflict-coloring certificate, not a heuristic cutoff. It also avoids repeated orderings and does not use any quartic assumption except when constructing a tighter input domain.

The F5^4 translation implementation uses 25 rows of 25 bits and is checked on all 390625 singleton-mask translations. The search is compared with unpruned multiset enumeration in 400 deterministic small-alphabet tests, with both positive and negative outcomes. Local C++17 -O3 self-tests passed. A found witness is printed, not suppressed.

## Binary reduction: independent exhaustive sign check

For g=1..15 and characters a=0..15 put h_g(a)=(-1)^(a dot g). A binary coset whose minimum weight is at least 17 contradicts the degree-16 odd zero indicator on the binary kernel: orthogonality annihilates each squarefree monomial of weight <=16, but a zero-sum-free sequence makes the restricted indicator the delta function at zero.

For every odd-type mask, enumerate signs +/-1 on its support and zero on the complement, minimizing max_a sum_g eps_g h_g(a). The new [binary.cpp](../sims/review7/binary.cpp) enumerates all 3^15=14,348,907 sign vectors exactly by incremental integer Walsh sums. This does not depend on the previously selected nine masks. Local exact output (minimum max correlation : number of masks) is 0:1, 1:66, 2:1738, 3:15778, 4:14645, 5:540. The 540 exceptional masks consist exactly of 120 seven-point subsets of an affine hyperplane not containing zero and 420 eleven-point subsets of the complement of a linear two-plane. The sign enumeration checks these geometric descriptions for every mask.

This independently confirms the finite backbone of the A48 binary covering argument. The remaining even-multiplicity and zero-type corrections and the family A Rado argument are reconstructed in the continuing review. They are not inferred merely from the histogram.

## Planned alternate proof chain and current status

1. Binary A/B classification plus family A exclusion (all actual positions).
2. Family B compressed cubic and log-coordinate covariance, G1–G4 and the full-profile coefficient. The A12 rank-three normal form and swap-line proof give *one* rank-four compression, not the stronger A44 all-compression theorem.
3. Independent A77 full-span two-/three-double classification and elimination. This also supplies full singleton span: a deficient span is the rank-three aligned double tuple; switching one actual outside-span label gives a full-span tuple with at least two doubles. A18's six-case outside-label swap is an alternate route.
4. A27 physical-basis exclusion for zero-double tuples and the A103/A79 one-double basis gate; A12 nonbasis cross-frame census produces 710 zero-double and 256 one-double label orbits (plus 144 and 22 multiple-double orbits, not needed in that lane).
5. For the one/zero lane the A48 rank-free cubic puncture domains suffice; for the full-span two/three lane use the A77 quartic-deletion domains. In both lanes the new weighted search tests a necessary twelve-pair condition.

The manual workflow davenport-review7.yml and [replay.py](../sims/review7/replay.py) are intended to reconstruct the label census and exact domains and execute the new obstruction in parallel lanes. No workflow outcome is claimed at this checkpoint. The physical-basis gates, low-dimensional classification coverage, full-position analytic proof, source priority and final review remain to be completed. No changes to the verified-count index.
