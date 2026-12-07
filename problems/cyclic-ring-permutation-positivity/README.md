# Cyclic-ring permutation collinear-triple positivity

Source: J. Cooper and J. Hyatt, *Permutations minimizing the number of collinear triples*, Designs, Codes and Cryptography 93 (2025), 3135–3142, [DOI](https://doi.org/10.1007/s10623-025-01632-w), [arXiv:2501.02331](https://arxiv.org/abs/2501.02331), §3 Q2; [OEIS A379299](https://oeis.org/A379299) gives the determinant convention. Primary text directly read 2026-12-06.

## Status: internally verified (positivity subquestion only)

Internally verified complete answer to the explicit positivity subquestion of Cooper–Hyatt §3 Q2: under the determinant-zero convention, Ψ(n)=0 exactly for n=1,2,4,6,8,12. Stronger full-function graph classification: admissible exactly at primes and 1,4,6,8,12. Divisor restriction, Segre oval theorem, disjoint parabolas plus exact signed quadratic-character rigidity for products of distinct odd primes, double-cell tangent counting for odd prime squares, two-color conic intersection for 2p, and exact finite graph obstructions n=9,10,14,16,24. Explicit permutation witnesses at 4,6,8,12. Every obstructing divisor d of n gives Ψ(n)≥n/d. General exact numerical minimum remains open; independent A45 and B41 ACCEPT, with favorable bounded priority for the all-n classification. One distinct positivity subquestion counted; numerical minima remain open.

## Sharp numerical extension (author-level, 2026-12-07)

**Ψ(20)=12**: [exact proof, source and replay](im-results/exact20-agent52.md), 18 exhaustive normalized cap11 UNSAT branches, 349,053,076 nodes, exact mod10 relaxed table F10=1; explicit witness12. Independent review pending.

Write F(n) for the minimum number of determinant-zero triples among full function graphs on Z/nZ, not necessarily permutations. **F(9)=3** by a complete geometric case split over the nine coarse cells modulo 3; hence every full graph modulo n divisible by 9 has at least n/3 triples by disjoint divisor slices. **Ψ(18)=16**: explicit permutation witness and exhaustive cap-15 search over 304 normalized branches, 103,139,834 visited nodes. The code uses exact relaxed mod-9 completion bounds, separate row/column slice inequalities and unit-affine symmetries; the proof establishes completeness of pruning. Eight Lean declarations verify supporting determinant and F3 identities, not the whole search. Independent review and priority assessment are pending; no additional original-solution count. General numerical minima remain open.

- [Proof and reproducibility details](im-results/exact18-and-mod9-agent52.md) `d728710d6a261a019e450b50622eb30a5968f839`.
- [C++17 exact search](sims/cyclic_exact18_agent52.cpp) `53bdf7eeb446adb014198ee6b7d8a276f7372743`; [replay driver](sims/replay_cyclic_exact18_agent52.py) `ecb475e001dbdec26feb67743ff970dabf32450b`.
- [Lean core](sims/CyclicExactAgent52.lean) `880c4a4b96ac46ec4daa9425a962940a61e9569c` (8 declarations PASS).

Quantitative companions (q≥11 prime, K=⌊(q−1)/3⌋): Ψ(mq)≥K for odd 1<m<q, improved to (q−1)/2 if q>2m−1; Ψ(2q)≥2K, Ψ(q²)≥K, and Ψ(mq)≥⌈m/2⌉K when q>(m+1)². These use Li–Pott's field nonarc gap, new slice-character rigidity, conic intersections and tangent counts.

- [Quantitative companion proof](im-results/quantitative-bounds-agent52.md) `2812b2db9ef1e582800d3a5fd6af354fd5bf7db5`.
- [Full manuscript](im-results/positivity-classification-agent52.md) `aa490288ce933797332358632a9afaaff3c39ea5`.
- [Exact finite C++17 checker](sims/cyclic_graph_obstructions.cpp) `35560a4b247760869f48f97ed1b338bd6825fdb6`. Local exact staged blob PASS: 209, 458, 2,852, 44,937, 1,627,549 search nodes for n=9,10,14,16,24; all four witnesses PASS.
- [Related Q1/Q3 affine-plane dossier](../affine-permutation-collinear-triples/README.md), separate statements.

Priority: Kurz (arXiv:1401.4333, §4.3) already gives finite permutation-cap bounds and the same finite exception pattern under the primitive cyclic-line convention. Stępień–Szymaszkiewicz and Stępień give related CRT and conic results. The unbounded determinant-zero positivity classification is not implied by those finite tables or oval-size results. B41 independently reconstructed all arguments, checked the exact finite algorithm, independently excluded 9,10,14,16, and gave a computation-free modulus-9 proof. [B41 review, source and priority](im-results/independent-b-agent41.md) `30270b10375cf5de04f8c4f8f823df1d41c2546b`. No claim about alternative line conventions in non-squarefree rings. [Complete ledger](../../results/complete-solutions.md#entry-cyclic-ring-permutation-positivity-verified).

## Twice-prime numerical frontier: conic stability (author-level, 2026-12-07)

[New proof](im-results/conic-stability-twice-prime-agent52.md): for p>=5 prime, Ψ(2p)<=p(p-1)/2, improved to (p-1)^2/2 for p=3 mod 4, p>=7, via complementary parabolas and deterministic conditional expectation. Absolute epsilon,c>0: if at least (1-epsilon)p projections of even one parity row or column lie on a nonsingular conic, then T>=c p^2 for all sufficiently large primes. Proof uses CRT color balance, secant involutions, elementary subgroup concentration, Helfgott product growth and transitive Hamming averaging. [Stronger proof](im-results/single-color-conic-and-polynomial-agent52.md): a single color class with at least (1/2-epsilon)p points on a conic already forces Ω(p²); this covers all six two-color unions. Every fixed-degree d>=3 polynomial graph has p²/6+O_d(p^(3/2)) field triples (smooth absolutely irreducible divided difference + Lang–Weil). Thus subquadratic candidates must be uniformly nonconic in every color and uniformly far from all bounded-degree polynomials in all four slices. [Exact diagnostic](sims/conic_stability_agent52.py) PASS 1014 involutions, 33 complementary parameters, 90 polynomial graphs. [Near-four-net reduction](im-results/near-four-net-agent52.md): if T=o(p²), after removing O(T/p) duplicate projections the four classes have p/2+O(T/p+1) points each; all but O(T+p) same-color pairs lie on isolated monochrome doubles and all but O(T+p) cross-color pairs lie on rainbow 4-lines. This reduces the remaining asymptotic problem to robust nonexistence or construction of a nonconic approximate dual 4-net with the CRT graph constraints. Unconditional quadratic lower bound and general exact minima remain open. Independent review and priority pending; no new count.

## Independent A review and stronger quantitative companion

- [A45 independent review and cubic supersaturation theorem](im-results/independent-supersaturation-agent45.md) `3c3c5e00d16c2ba3943e7b6dcf2da9ada1ac0ff8`: ACCEPT exact A52 positivity manuscript; exact finite checker replay and independent analytic reconstruction. B41 and bounded priority now accepted for the positivity subquestion; the new supersaturation companion remains author-level. New author-level theorem Ψ(p²)=Ω(p³), indeed every full function graph has Ω(p³) determinant-zero triples; arbitrary p²-point sets also satisfy this asymptotic bound. Conservative explicit constants are in the proof. Related Nov 2026 Hjelmslev cap preprint credited for overlapping carry/weight methods. No claim exact composite minima or ordinary ring-line equivalence.
- [Lean core](sims/CyclicPrimeSquareAgent45.lean) `878f3bf75a60bfbdf4b666b339065d20150f8108`: 14 theorems kernel PASS, standard axioms only; analytic geometry/footprint not fully formalized.
- [Deterministic diagnostics](sims/prime_square_supersaturation_agent45.py) `859619e69158801426544da05572199b7bd2762a`: 105 incidence/triple cases, 19 footprint cases, carry and double-root checks PASS.

## Independent B41 formalization

- [Formal finite exclusions and universal reductions](sims/CyclicFiniteAgent41.lean) `9bbe76ab43f19997c04406096d0512da24cbad29`: all five finite exclusions checked; modulus 9 is kernel-only, 10/14/16/24 use native_decide (audited native axioms). Generic search completeness, affine normalization and divisor propagation are symbolic standard-axiom proofs. [Replay and trust audit](im-results/lean-finite-obstructions-agent41.md) `6fd0ebeffb20efb2d11f9e5b9563f86d1341bce9`. Not full formalization of the analytic Segre/character/conic parts; no new count.

