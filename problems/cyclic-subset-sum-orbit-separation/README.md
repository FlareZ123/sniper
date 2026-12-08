# Fixed-size cyclic subset sums: exact orbit separation

**Author-level complete affirmative candidate, not yet independently reviewed.** Davydov–Marcugini–Pambianco, [arXiv:2605.10594v1](https://arxiv.org/abs/2605.10594v1), printed p.18 immediately after Conjecture 4.8, ask whether distinct affine gcd orbits always have different fixed-size subset-sum counts. Their Definition 3.5 requires 1≤k<R.

[Agent 15 proof](im-results/orbit-separation-agent15.md): for every such R,k, writing g=gcd(R,k), the counts are equal iff gcd(x,g)=gcd(y,g). Exactly τ(g) values occur. The first prime power d|g distinguishing the gcds determines the sign by (-1)^(k+k/d) times the divisibility-bit difference. A strict binomial superincreasing estimate prevents cancellation of the first distinguishing Ramanujan term. This resolves the entire stated orbit question analytically. As a coding application, normalized [q+1,q+2-D,D]_q doubly extended Reed–Solomon codes with 5≤D≤q have exactly τ(gcd(q-1,D-2)) weight-two coset enumerators, with explicit counts and multiplicities; Case S iff gcd=1. The dimension-one endpoint has two distributions.

**Prior work:** the source's Open Problems 3.9/3.10, uniformity Conjecture 4.8 and intended prime formula were already implied by the Li–Wan (2012) / Kosters (2013) exact subset-sum formula; these are not new count units. Conjecture 4.12 as printed omits the necessary divisibility condition. The new candidate is strict separation of gcd classes, not the classical counting formula. Bounded priority search found no matching strict theorem; full priority review pending.

**Reproduction:** [exact Python diagnostic](sims/check_orbits.py) PASS (170,640 literal DP entries; 24,442 noncoprime parameter pairs; 71,334 signed orbit comparisons), [Lean scalar proof](sims/OrbitDominance15.lean) PASS (four declarations, standard axioms; analytic bridges separate).

**Next:** two distinct nonauthor reviews of the exact source question, Ramanujan range bound, binomial growth and coding corollary; assess independent priority. No count increment until complete review. The underlying counting formula is already known.
