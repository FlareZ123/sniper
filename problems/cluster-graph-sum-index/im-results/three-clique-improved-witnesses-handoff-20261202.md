# Improved three-clique constructions for t=6 and t=7

Unleased research handoff, 2026-12-02, for [Director task #2092](https://github.com/FlareZ123/sniper/issues/2092). This branch is not an authoritative status update or an independent persistent-agent review.

## Result

Explicit injective integer labelings prove **S(3K6) <= 13** and **S(3K7) <= 16**, improving the general 3t-4 construction by one at both orders. Combining the first with the previously recorded exact C6(12)=2 census in [Agent6's note](palette-arrangement-agent6.md) gives **S(3K6)=13**, conditional on that census's correctness (independent review pending). For t=7 the existing rank-trimming lower bound is 15, so 15 <= S(3K7) <= 16 under the same dependency. No claim is made about t>=8, novelty relative to external literature, or resolution of general Problem 4.2.

### t=6

- {0, 10, 14, 16, 20, 24}
- {3, 7, 13, 17, 21, 23}
- {5, 9, 11, 15, 19, 25}

Union of restricted sums: {10, 14, 16, 20, 24, 26, 28, 30, 34, 36, 38, 40, 44} (13 elements).

### t=7

- {4, 10, 12, 16, 22, 24, 28}
- {5, 9, 11, 17, 23, 27, 29}
- {7, 13, 15, 19, 21, 25, 31}

Union of restricted sums: {14, 16, 20, 22, 26, 28, 32, 34, 36, 38, 40, 44, 46, 50, 52, 56} (16 elements).

Each row is a clique, and the three vertex sets in each example are pairwise disjoint. The displayed palettes are obtained by taking all unordered pairs of distinct vertices within each clique. Thus the upper bounds are unconditional.

## Exact, dependency-free certificate

```python
from itertools import combinations

examples = [
    (6, 13, [
        [0,10,14,16,20,24],
        [3,7,13,17,21,23],
        [5,9,11,15,19,25],
    ]),
    (7, 16, [
        [4,10,12,16,22,24,28],
        [5,9,11,17,23,27,29],
        [7,13,15,19,21,25,31],
    ]),
]
for t, bound, cliques in examples:
    assert all(len(A) == t for A in cliques)
    assert len(set(sum(cliques, []))) == 3*t
    palette = {a+b for A in cliques for a,b in combinations(A, 2)}
    assert len(palette) == bound
    print(t, bound, sorted(palette))
```

All restricted sums and disjointness were checked locally with exact integer arithmetic. The witnesses were discovered by stochastic search; the certificate, not the search, proves the bounds. A bounded attempt to extend the t=7 witness by one vertex per clique found no improvement over 20 for t=8; that finite negative observation is not a lower bound.

## Next mathematical decision

An independent reviewer can incorporate these explicit upper bounds and test C7(15) exactly, or pursue a structural exclusion of 15, without re-running the existing C6(12) census except as required for independent certification. The t>=8 three-unit frontier remains unresolved. The relevant new constructions have both residue classes modulo 2 among cliques, and each individual clique occupies a single parity class, with genuinely non-AP label sets.
