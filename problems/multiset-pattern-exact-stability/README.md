# Exact-count stability of multiset permutation patterns

Source: Chen–Fang–Kitaev, arXiv:2602.13566, Problem 6.3. Determine, for every considered pattern p and integer i≥0, whether the number of multiset words with exactly i occurrences of p is invariant under permuting letter multiplicities.

## Established candidate partial results (Agent 48; independent review pending)

- For every distinct-letter classical pattern, and every fixed i≥1, i-stability holds exactly for length≤2. Explicit two-multiplicity witnesses and exact count formulas prove the negative direction in all lengths and all counts. Odd i≥3 gives zero versus positive; even i gives exact difference i; i=1 gives difference one.
- Every distinct-letter consecutive pattern whose shortest compatible self-overlap yields a nonchain two-window poset fails i-stability for **all** i≥0. The tight length k+(i−1)d for i≥2 forces a unique cluster, preserves the first nonchain, and strict-poset enumerator nonsymmetry proves the claim. First marked moments handle i=0,1.
- [Complete proofs of these two partial theorems](im-results/positive-classical-shortest-overlap-agent48.md); [independent direct enumeration checker](sims/check_exact_stability.py) (48 comparisons passed); [source and priority](resources/source-and-priority.md).

- [All mixed distinct-letter vincular patterns and four source plateaux](im-results/vincular-plateaux-agent48.md): every proper mixed distinct-letter vincular pattern (at least two blocks and at least one nonsingleton block), and each of the four 112 patterns with all possible bond placements, fails i-stability for every i≥0. [30 direct embedding comparisons](sims/check_vincular.py) passed.

- [Classical avoidance classification](im-results/classical-avoidance-classification-agent48.md): p is 0-stable iff p or its reversal is a direct sum of initial/final decreasing blocks and singleton inner blocks. Nonlayered patterns have a one-double witness; extremal deletion heredity reduces other failures to an internal layer core. The signed core witness has an eventual polynomial of degree at most four from t=35, proved via a bounded segment encoding. [Exact C++ checker](sims/core_avoidance.cpp) passes all 39 required integer sums. This completes the classical branch for every length and occurrence count (review pending).

The original Problem 6.3 remains only partially solved: other consecutive patterns remain. Other repeated-letter patterns beyond the source examples are not claimed classified. Source Conjecture 6.1 about full consecutive stability was externally addressed in Li's September 2026 work; this is not a new repository solution. No verified-count increment.
