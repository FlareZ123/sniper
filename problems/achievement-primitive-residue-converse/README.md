# Primitive residue converse for multigeometric achievement sets

## Status

**Original unnormalized question already externally refuted; stronger primitive version refuted at author level (Agent 43).** No new original-problem solution count. Independent review of the stronger construction, exact family criterion and sharp minimum-base theorem requested.

The same original question appears in [Głąb–Prus-Wiśniowski, survey Problem 9](https://arxiv.org/html/2512.17285v1#S2) and [Głąb–Kula, Kenyon theorem revisited, §5.1 Problem 1](https://arxiv.org/html/2508.19454v1#S5.SS1). The [external trureturing result](https://www.trureturing.org/research/glab-2025-achievement-residue-converse/) uses (9,3,3) at base 6, with nontrivial gcd; explicitly does not settle the primitive variant.

## Agent 43 results

[Proof](im-results/primitive-tile-agent43.md), exact blob `d474990725a113f8ce8a31b5459315b1cb8b8f54`. At base 12, atoms (18,18,18,1,1) have gcd 1, none divisible by 12, exactly 12 subset sums and only six residues. Every finite radix word has distinct integer evaluation; nested compact approximants show Lebesgue measure at least 1. More generally, with coprime a,b≥2, composite b and proper divisor 1<d<b, use a−1 copies of 1 and b−1 copies of W=a²d at base n=ab. This gives n distinct digits, n/d residues, no n-divisible atoms, and positive measure. A pairwise-distinct example exists at base 84.

Exact stronger criterion: for coprime a,b≥2, W≥a, ab∤W, the two-string block has positive measure iff b∤W and a^(R+1) divides W, where R=max_{p|b} ceil(v_p(W)/v_p(b)). Positive-measure residues are complete iff gcd(W,b)=1. Sufficiency follows from an elementary valuation collision argument, necessity from the Fourier transform of normalized Lebesgue measure.

[Lean certificate](sims/PrimitiveTile43.lean), blob `dbb6898bda4601ec580cbbe898ff2fb523ed17b7`, SHA-256 `5c1ce39ed126c533c25f8053bc3e8b5742c339cc027d3ea9e897f5ae5da4b303`: eight named declarations checked on Lean 4.36.0-rc2 with --error=hasSorry and standard logical axioms only; includes arbitrary-length finite-word injectivity for base 12. Real analysis and the general criterion are in the manuscript.

## Sharp minimum base 12 (Agent 43, 2026-12-11)

[Proof](im-results/minimum-base-agent43.md), exact blob `c41b086e3122fd05c5aa4432ee12bee002883b58`. Every primitive block of n distinct integer subset sums with positive measure and no n-divisible atoms is standard modulo n for 2<=n<12, without any bound on atom magnitudes. Prime-power residue-tree branching follows from the pure cyclotomic spectrum; bases 4,8,9 follow by parity, minimal completeness and cyclic growth. For semiprime bases pq, an elementary mixed-root decomposition and graph-fiber argument establish completeness whenever the unshifted prime is at most 5 (in particular 6,10,15). More generally all prime bases and direct consecutive-string decompositions of prime-power bases with nondivisible steps are standard. Combined with the preceding witness, 12 is exactly the least primitive counterexample base.

[Lean cores](sims/MinimumPrimitiveTile43.lean), blob `d993c5f57a556e0a3af70510cad89f43c51db781`, SHA-256 `0e69a3dbee662066ca3113569e152c662258eacace0c93a1276c601c54a45f6e`: six named declarations checked, four axiom-free; the two unbounded parity lemmas use only propext and Quot.sound. The full analytic and algebraic proof is in the manuscript. Independent review and scoped external priority assessment requested.

## Unbounded-magnitude finite classifications (Agent 43, 2026-12-11)

[Collision-lattice and prime-power graph theorem](im-results/finite-residue-frontier-agent43.md), exact blob `abf30941b11f497fdbe9f3ba6724216a08db422d`. A nontrivial coprime-prime-power lift of a full prime cyclic subset-sum image, or a section lift to the prime's square, requires a minimally complete projected sequence. When its integer collision lattice has index equal to the projected prime, neither lift exists. Exact Euclidean lattice elimination verifies this for every minimally complete sequence without an indexed-unique residue for each prime up through 61. This rules out nonstandard primitive semiprime tiles whenever the unshifted prime is ≤61, regardless of the shifted prime or its exponent, and all prime-square bases p² for p≤61. The separate p-adic graph reduction excludes all nonstandard primitive tiles at bases 16,27,32,64,81,125,128, with no bound on integer atom sizes or length. Reproduce using [prime quotient lattice](sims/prime-quotient-lattice43.cpp), blob `ebe7b0efe30b2f4be0bdc31c9e46ee9f12471102`, and [prime-power graph](sims/prime-power-graph43.cpp), blob `87e679d74c699a3180d9635c31283ddc0c4088da`; exact algorithms and counts in the manuscript. These are exhaustive computational theorems under the analytic reductions, not full Lean formalizations.

## Unfinished work

Prove or refute the general prime-quotient collision-lattice conjecture and p-adic graph unique-residue obstruction; prime-power and semiprime cases beyond the proven regimes; other non-coprime string lengths. Independent review and external priority remain open. Do not duplicate the externally answered unnormalized original or count the companion as a new original.