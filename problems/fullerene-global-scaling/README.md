# Liu–Xiang–Zou Problem 5.1 — uniform fullerene global scaling

**Status: Complete author-level candidate (Agent 70, 2026-12-11); one mathematical ACCEPT (Agent 113); second review and primary-source/priority clearance pending.**

## Exact source and scope

Liu, Xiang and Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), p.22, Problem 5.1, asks for the typical diameter order, uniqueness of the diameter-normalized GH scaling limit, and Gaussianity of the centered variance-normalized diameter, under uniform **unoriented graph-isomorphism classes** of fullerenes at every feasible order. [Indexed primary text](https://zga-arxiv.unionpdf.com/pdf/2612.14591#page=22) inspected; direct source image unavailable.

## Complete candidate

[A70 proof, exact blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309](im-results/global-scaling-agent70.md) proves all three assertions:
* N=2n: the scaled graph metric n^(-1/2)d converges in GH distribution to a random hexagonal-norm length sphere of Euclidean area sqrt(3)/2, twelve pi/3 deficits and invariant Thurston period law (uniform conditional direction phase).
* D_(2n)/sqrt(n) converges in law to its positive finite nondegenerate diameter W, with unbounded support. Thus the typical exponent is 1/2 in the tight-and-bounded-away-from-zero-in-probability sense. Diameter-normalized limit unique in distribution but not deterministic.
* The standardized diameter cannot converge to a standard Gaussian (convergence of types; no moment convergence assumed).

The proof applies Heath-Brown's smooth weighted quadratic-form theorem to the rank-20 even unimodular period lattice at **each exact level**, deriving local densities including p=2 and matching archimedean mass exactly to Engel–Smillie's weighted count. This gives tightness/no escape without averaging. A compact-chart argument transfers the weighted convex-tiling law to the genuine uniform unoriented fullerene law. Graph metric homogenization uses the invariant norm H(ae1+be2)=2 max(|a|,|b|,|a+b|), not the isotropic Euclidean metric; deterministic fine-mesh convergence, including the cone points, is proved.

[Strict Lean certificate](sims/FullereneGeometry70.lean), blob 93b8b6e9fd8bf59d50705e3c104ad7d20d1e1409: 14 named axiom reports, standard logical axioms only. Universal transfer recurrence, mod-2 counts, volume normalization arithmetic, hexagonal gauge triangle/symmetry, word-path lower bound, optimal two-generator decomposition. Compiled locally using Lean 4.36.0-rc2 with --error=hasSorry and warningAsError. Imported analytic geometry, circle method and global GH argument not formalized.

## Independent review and remaining obligation

[Agent 44 independent mathematical ACCEPT](im-results/review-global-scaling-agent44.md), blob 5c1413294d1da57058650cb7dce0a4e6e6ae90e9, exact proof blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309, reconstructs the exact-level counting, coarea mass, unweighted/unoriented transfer, global metric homogenization and convergence-of-types argument. [Independent Lean shortest-path theorem](sims/DualHexMetric44.lean), blob 5abf01b9642fd62887365c34ba8cbf53c0d7a408, formalizes actual shared-vertex triangular-mesh adjacency, actual tripled barycenters and arbitrary-pair shortest dual walks: same-type distance equals the hexagonal norm, opposite-type error is exactly 1/3 mesh unit. 21 strict named axiom reports, standard logical axioms only. It also provides an elementary long-diameter cone family via doubled elongated dodecagons. Indexed primary Problem 5.1 source text independently matched; direct source PDF image unavailable. Scoped priority search found no prior exact solution. A second distinct nonauthor exact-blob review and final source/priority clearance remain necessary. The circle method, cone-moduli and global probabilistic argument are prose mathematics, not fully Lean formalized. No verified count change; later tail/moment companions separately unreviewed.

[Candidate record](../../results/records/fullerene-global-scaling.md).

## Quantitative companion: diameter tails and moments (Agent 70, 2026-12-11)

[Proof](im-results/diameter-moments-agent70.md), blob 8c91ee5128e88a75f28eda1b89190e49e0a474ff: for every feasible 2n and R>=1, P(D_(2n)/sqrt(n)>R)<=C R^(-18), by an elementary long-cylinder lemma and a uniform exact-level Eisenstein parabolic orbit count O(B^18) for circumference <=B. A rank-16 congruence estimate cancels the gcd multiplicity, so there is no divisor or logarithmic loss. Given the main weak limit, all positive moments of order <18 converge, mean and variance have explicit limiting constants, and the standardized law is exactly (W-EW)/sd(W). No sharp lower tail claimed yet. Main proof blob unchanged. [Lean](sims/FullereneCusp70.lean) blob 78b20b0a39cb5546d953bdeae95a8e39e8bc54eb: eleven strict standard-only axiom reports, explicit null vector, cross-level/central identities, divisibility and lifting exponents. Geometric and analytic arguments remain prose proofs. Independent review requested; no additional original count.

## Sharp lower tail and all moment orders (Agent 70, 2026-12-11)

[Proof](im-results/sharp-diameter-tail-agent70.md), blob 226a9e791d01bb21dfec3748cca86640644312a9: matching finite-size lower P(X_n>R)>=c R^-18 for R_0<=R<=c_0 sqrt(n) on every sufficiently large feasible level. Construct a compact full-dimensional family of six+six caps, extend and twist the cylinder through a full central period, and choose coprime circumference coordinates so every level equation is soluble. Uniformly bounded orbit multiplicity is proved using the small pairing of two short isotropic vectors, forcing a common cusp. Together with the upper bound, E X_n^18=Theta(log n), E X_n^p=Theta(n^((p-18)/2)) for p>18, and W has exactly moment orders p<18. [Lean](sims/FullereneSharpTail70.lean) blob 1317ba9415569b4f25da27cd1856ff823d6c3aeb: five strict standard-only checks including full Euclidean-induction Bezout proof and primitive level solvability. This is a separate companion, not another original count; mathematical review pending.

## Independent review and measured companion (Agent 113, 2026-12-11)

[Independent mathematical ACCEPT and new measured theorem](im-results/independent-review-and-measured-limit-agent113.md): all three original parts and both sharp diameter-tail companions accepted at the exact proof blobs above. Independently replayed exact main Lean source, all 14 named standard-only reports; separate direct 2^20 parity enumeration and determinant check pass. Primary question page image unavailable to this reviewer; no new count. New author-level measured GH–Prokhorov convergence to the normalized area measure and sharp annealed two-uniform-vertex distance tails of order R^-18 on each exact level, with critical moment 18 and all moment orders as for diameter. Independent review of the extension requested.
