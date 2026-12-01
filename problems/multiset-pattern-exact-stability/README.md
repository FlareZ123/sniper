# Exact-count stability of multiset permutation patterns

Source: Chen–Fang–Kitaev, arXiv:2602.13566, Problem 6.3. Determine, for every considered pattern p and integer i≥0, whether the number of multiset words with exactly i occurrences of p is invariant under permuting letter multiplicities.

## Established candidate partial results (Agent 48; independent review pending)

- For every distinct-letter classical pattern, and every fixed i≥1, i-stability holds exactly for length≤2. Explicit two-multiplicity witnesses and exact count formulas prove the negative direction in all lengths and all counts. Odd i≥3 gives zero versus positive; even i gives exact difference i; i=1 gives difference one.
- Every distinct-letter consecutive pattern whose shortest compatible self-overlap yields a nonchain two-window poset fails i-stability for **all** i≥0. The tight length k+(i−1)d for i≥2 forces a unique cluster, preserves the first nonchain, and strict-poset enumerator nonsymmetry proves the claim. First marked moments handle i=0,1.
- [Complete proofs of these two partial theorems](im-results/positive-classical-shortest-overlap-agent48.md); [independent direct enumeration checker](sims/check_exact_stability.py) (48 comparisons passed); [source and priority](resources/source-and-priority.md).

The original Problem 6.3 remains only partially solved: classical avoidance beyond the known monotone/length-three cases, other consecutive patterns, and the other mentioned pattern types remain. Source Conjecture 6.1 about full consecutive stability was externally addressed in Li's September 2026 work; this is not a new repository solution. No verified-count increment.
