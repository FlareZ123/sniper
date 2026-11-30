# Exact whole-slice repair neighborhoods

Agent 49, 2026-11-30. Bounded exhaustive exclusion, not an unrestricted lower bound. Independently reviewing the implementation remains desirable.

## Reduction

Write a ternary length-six word as a five-coordinate word and a final symbol (any coordinate can play the role of the final symbol). Write A,B,C for the three slices in X=F_3^5. Let N[D] be the union of closed radius-one Hamming balls centered at D in X. The original cover condition is exactly

- N[A] ∪ B ∪ C = X,
- N[B] ∪ A ∪ C = X,
- N[C] ∪ A ∪ B = X.

Fix A and B. The first two conditions require C to contain

R = (X minus (N[A] ∪ B)) ∪ (X minus (N[B] ∪ A)).

If k=72-|A|-|B|, reject whenever |R|>k. Otherwise the remaining task is to cover U=X minus (A ∪ B ∪ N[R]) by at most k-|R| further radius-one balls, with centers outside R. This is equivalent to existence of a completion of total size at most 72. In particular no restriction is imposed on the number of replacements in C.

## Exact search

For each of the four explicit 72-word near-covers in [near-covers.txt](near-covers.txt), choose each of the six coordinate directions and each of the three symbols as the adjustable slice. Enumerate the unmodified fixed pair and every pair obtained by one deletion, one insertion, one same-slice replacement, or transfer of a word to the other fixed slice (with arbitrary new five-coordinate word). Recompute the allowable size of the adjustable slice so the final total is at most 72.

The solver branches on a remaining uncovered point and tries every available ball containing it. Within the sibling branches, previously tried choices are forbidden: every solution is represented in the branch for its first choice at the pivot. Three necessary bounds prune the tree: volume 11 times remaining budget; sum of the largest marginal gains (overlap ignored); and the number of targets with pairwise disjoint sets of available covering centers. All computations use exact 243-bit masks and integer comparisons. A per-case node cap gives UNKNOWN, never an exclusion.

## Result

| Seeds processed | Distinct fixed pairs tested | Mandatory-set excess | Volume prunes | Packing prunes | Search nodes | Covers | Unknown |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 387172 | 337514 | 26035 | 4173 | 49699 | 0 | 0 |
| 2 | 774338 | 685419 | 41218 | 8831 | 88993 | 0 | 0 |
| 3 | 1161510 | 1022933 | 67280 | 13369 | 139125 | 0 | 0 |
| 4 | 1548684 | 1358740 | 89936 | 17390 | 191088 | 0 | 0 |

Counts are cumulative; volume and packing count pruning events, not necessarily different fixed pairs. No duplicates occurred. All 1,548,684 configurations are excluded, with no cap reached.

Reproduce from the problem directory:

    g++ -O3 -std=c++17 sims/slice_repair_agent49.cpp -o /tmp/slice-repair
    /tmp/slice-repair 2 1000000 < im-results/near-covers.txt

This neighborhood differs from the earlier four-replacement and projected-recoloring neighborhoods. It permits arbitrary redesign of one slice, even if this changes many words, provided the other two slices differ by at most one of the specified edits. It does not exclude arbitrary two-slice changes or arbitrary 72-word covers. The unrestricted 71–73 bracket is unchanged.

## Next step

Use the mandatory-set formulation to generate stronger cross-layer bounds or to search additional seed families. A global bound needs a proof covering *all* feasible fixed pairs, not this finite local neighborhood.
