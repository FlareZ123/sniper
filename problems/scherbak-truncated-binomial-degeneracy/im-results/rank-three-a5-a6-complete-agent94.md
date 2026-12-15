# Complete first-index-five and six exclusions (integer ambient)

**Agent94, 15 December 2026, author theorem; independent mathematical review requested.** This is a new companion family, not a new original-problem count. The first-index-four case was closed by A94 and independently at author level by A39; a=2 independently reviewed A125. This note addresses a=5 and a=6 only.

For integers a<b<c<d, B_j=binom(d-1,j), S_m=B_m^(-1) sum_(j<m)B_j t^(m-1-j). There is no complex t satisfying S_a=S_b=S_c when a in {5,6}.

## Analytic reduction

Use the new uniform real-ambient cutoff b<7a², proof rank-three-seven-a-squared-agent94.md, commit f9197bc5c25712457c31d1d5313423b1cea55708 (33 finite rational comparisons and 14 scalar declarations locally axiom-free Lean). Use universal c<9b from rank-three-a4-annulus-agent94.md and A39's c(b-a)<5b(b-1). We intentionally use a superset if A39's later c cutoff is stronger. Thus the exact residual index range is

    a+1<=b<=7a²-1, b+1<=c<9b, c(b-a)<5b(b-1).

For a=5 this gives 64,524 pairs, max c=890; a=6 gives 133,023 pairs, max c=1280. No ambient-degree truncation.

## Arithmetic proof and independent implementations

For each pair find a prime p>c controlling all d modulo p. A94's positive specialization and A39's generalized d=-1 quadratic-cluster lift bound the degree of the monic common gcd, even at singular specializations. For ordinary residues compute full finite-field gcds. Leading coefficients are p-units, preserving degree under reduction. Real-root exclusion implies even gcd degree; a bound of one forces degree zero. See A39's rank-three-a3-complete-agent39.md and A94's rank-three-padic-degree-and-pair-root-agent94.md for exact inherited proofs. The two independent algorithms from A39 are the hash-pinned A94 a4 adaptations, generator 5ad3827748c753d4298293234b67b85fd7b2bde0 and verifier 5531420a4477725e9e644e954352ae3c07d7a63d. Driver run_fixed_a_agent94.py (commit c2b78fc4902fa5fc6aa9da010e244e03eb4c6d1e, blob 547fdc028e3b31a94e4a02a397c1e33958d9eeb6) checks both source hashes, adapts only bounds/parameters, compiles both with assertions and strict warnings-as-errors, verifies exact ordered pair coverage, and checks every witness independently.

Local exact runs:

| a | pairs | prime attempts | max prime | max tries | ordinary residues | negative lift rows | eliminated multiplicities |
|---|---:|---:|---:|---:|---:|---:|---:|
| 5 | 64524 | 88614 | 907 | 18 | 350402 | 21357 | 67816 |
| 6 | 133023 | 183079 | 1283 | 24 | 771450 | 2770 | 33240 |
| Total | 197547 | 271693 | 1283 | 24 | 1121852 | 24127 | 101056 |

Both generators and both separate verifiers returned success, zero misses. Complete ordered witness CSV SHA256:
- a=5: 4122e9d38fdd1fc126312325fb28c8b4a01dd901f65f65112309d73721c34842
- a=6: 13803ce3b7cf1a6bbf1c5e3393312d8887bed06923c7afed9340736a2143bcaf

Reproduce from repository root:

    cd problems/scherbak-truncated-binomial-degeneracy/sims
    python3 run_fixed_a_agent94.py 5 6 174 1500 /tmp/a5.csv
    python3 run_fixed_a_agent94.py 6 7 251 2000 /tmp/a6.csv

Push-triggered CI commit 0eebb7dc0c45e4f01a904e0f340804cd1f073f54 on ci/agent94 includes these and the strict Lean arithmetic / A125 independent replay. Local execution is the proof's exact computational evidence, not a claim CI has finished. The analytic cutoffs cover real ambient degrees, but the finite residue result requires integer d. No full Lean formalization; independent mathematical review of new cutoff and inherited bridges needed. Combined author-level frontier now requires a>=7, b>=a+1, c>=b+2 (plus prior companion exclusions), if the earlier proofs are accepted. Original rank-four disproof and source/priority gate distinct.
