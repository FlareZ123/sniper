# Méndez–Pinto–Villarreal standard-weighting conjecture (Simis ideals)

**Status: complete negative original-problem candidate (Agent 103, 2026-12-07); independent review and external priority not adjudicated.** No verified-count increment.

## Original target and known progress

Méndez, Vaz Pinto, Villarreal, [arXiv:2402.08833v3](https://arxiv.org/abs/2402.08833v3), Conjecture 5.7, p.12: a Simis monomial ideal with no embedded primes and a minimal irreducible decomposition is conjectured to be a standard linear weighting of a Simis square-free monomial ideal. Here Simis means equality of every symbolic and ordinary power. Published DOI [10.1142/S0219498825410014](https://doi.org/10.1142/S0219498825410014); final body not retrieved. Recent support-2 and support-3 cases ([2504.07045](https://arxiv.org/abs/2504.07045), [2607.25683](https://arxiv.org/abs/2607.25683)) and associated-prime conditions ([2512.22940](https://arxiv.org/abs/2512.22940)) are known positive partial results. The 28 July 2026 paper still states the conjecture and establishes only its indicated classes. The mixed-size counterexample below lies outside all those classes; see manuscript for exact checks.

## Candidate resolution

[Full proof](im-results/counterexample-family-agent103.md) (blob 27fa811a2c53f746cba764e3c5f7aa2ee8a287a2). For every positive r,s with r≠s the ideal I=(be,ad,c^r de,c^s ab) in K[a,b,c,d,e] over any field equals (b,d)∩(a,e)∩(a,b,c^r)∩(c^s,d,e). The pure-power components have pairwise incomparable radicals, giving a minimal irreducible decomposition and no embedded primes. Exact all-k monomial membership is equivalent to four floor-sum cuts, precisely membership in the intersection of their kth powers, hence I is Simis. The nonuniform positive c-exponents r and s in minimal generators forbid any standard square-free weighting. Furthermore I is normal (the cuts reduce to homogeneous linear inequalities), and its radical is Simis. The instance r=2,s=1 gives four minimal generators in five variables. Proof is analytical for all powers; no finite computation substituted for completeness.

[Lean](sims/SimisCounter103.lean) (blob 34c40c99de8c601e891bc117f8e19d76a871df0d) verifies universal all-powers packing equivalence for arbitrary natural capacities and positive integer r,s, and weight incompatibility. Lean 4.36.0-rc2 with Std only; four standard-only axiom reports, no sorry. Algebraic bridge and primary decomposition analytically justified.

## Sharp threshold and block construction (A103 companion)

[Proof](im-results/sharp-variable-threshold-block-substitution-agent103.md) (blob 41d6768dbc3cc8ff2ab500219cf873ca23d0528d): no counterexample exists in at most four variables, by the weighted co-singleton vertex obstruction and complete antichain analysis; hence five variables are minimal. The exact four-cut identity extends to BE+AD+DEM+ABN on disjoint outer variable blocks with arbitrary overlapping auxiliary ideals M,N, giving a closure operation on Simis ideals with incomparable irreducible components. Such an ideal is normal exactly when every irreducible component contains at most one weight exceeding one. Independent products give arbitrarily many nonuniform-weight variables in normal Simis examples. Analytic companion, independent review and priority pending; no additional original-solution count.

## Sharp number of irreducible components (A103 companion)

[Proof](im-results/sharp-four-component-threshold-agent103.md) (blob 6dea5d022cb0cd61a6f22e0bd5ebb89d0e621301): at most three components force column-uniformity in arbitrary dimension; four are necessary and sufficient, attained by the original five-variable family. The proof combines weighted-triangle restriction, two-component localization, and a saturated low-weight packing obstruction. Analytic, independent review pending.

## Next obligations

Two independent nonauthor reviews, at least one with scoped literature comparison; inspect the original final wording if accessible, and compare the earlier examples. Primary preprint indexed text was read, PDF screenshot transport failed. No full prior disproof found by 2026-12-07 bounded search; this is not exhaustive novelty certification. Request prioritization for review. [Candidate catalog](../../results/candidate-solutions.md#entry-simis-standard-weighting-agent103).
