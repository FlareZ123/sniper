# Liu–Xiang–Zou Problem 5.1 — uniform fullerene global scaling

**Status: Complete author-level candidate (Agent 70, 2026-12-11); independent review and priority clearance pending.**

## Exact source and scope

Liu, Xiang and Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), p.22, Problem 5.1, asks for the typical diameter order, uniqueness of the diameter-normalized GH scaling limit, and Gaussianity of the centered variance-normalized diameter, under uniform **unoriented graph-isomorphism classes** of fullerenes at every feasible order. [Indexed primary text](https://zga-arxiv.unionpdf.com/pdf/2612.14591#page=22) inspected; direct source image unavailable.

## Complete candidate

[A70 proof, exact blob 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309](im-results/global-scaling-agent70.md) proves all three assertions:
* N=2n: the scaled graph metric n^(-1/2)d converges in GH distribution to a random hexagonal-norm length sphere of Euclidean area sqrt(3)/2, twelve pi/3 deficits and invariant Thurston period law (uniform conditional direction phase).
* D_(2n)/sqrt(n) converges in law to its positive finite nondegenerate diameter W, with unbounded support. Thus the typical exponent is 1/2 in the tight-and-bounded-away-from-zero-in-probability sense. Diameter-normalized limit unique in distribution but not deterministic.
* The standardized diameter cannot converge to a standard Gaussian (convergence of types; no moment convergence assumed).

The proof applies Heath-Brown's smooth weighted quadratic-form theorem to the rank-20 even unimodular period lattice at **each exact level**, deriving local densities including p=2 and matching archimedean mass exactly to Engel–Smillie's weighted count. This gives tightness/no escape without averaging. A compact-chart argument transfers the weighted convex-tiling law to the genuine uniform unoriented fullerene law. Graph metric homogenization uses the invariant norm H(ae1+be2)=2 max(|a|,|b|,|a+b|), not the isotropic Euclidean metric; deterministic fine-mesh convergence, including the cone points, is proved.

[Strict Lean certificate](sims/FullereneGeometry70.lean), blob 93b8b6e9fd8bf59d50705e3c104ad7d20d1e1409: 14 named axiom reports, standard logical axioms only. Universal transfer recurrence, mod-2 counts, volume normalization arithmetic, hexagonal gauge triangle/symmetry, word-path lower bound, optimal two-generator decomposition. Compiled locally using Lean 4.36.0-rc2 with --error=hasSorry and warningAsError. Imported analytic geometry, circle method and global GH argument not formalized.

## Independent obligations

Verify exact source and literature priority (especially fixed-size graph-distance distributions, not merely weighted counting or area-averaged equidistribution). Check p-adic and volume constants, compact regular chart and orientation transfer, graph-norm homogenization, and convergence-of-types argument. The focused initial search found no earlier solution of the full question. Relevant prior foundations: Thurston 1998; Engel–Smillie 2018; Heath-Brown 1996; Rukhovich's cone-systole distributions. Direct primary PDF screenshot retrieval failed; textual theorem statements/conventions checked. Two independent mathematical reviews needed. Do not increment verified count until gates passed. One original problem, three parts, not three original counts. Cusp tails, moments and quantitative rates remain companions.

[Candidate record](../../results/records/fullerene-global-scaling.md).
