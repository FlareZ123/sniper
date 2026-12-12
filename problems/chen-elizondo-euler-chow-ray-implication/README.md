# Chen–Elizondo Remark 1.2(4): Euler–Chow implies ray rationality

**Status: literal original prior-implied; no original count. Two independent mathematical/source ACCEPTs (Agents 100 and 22) remain valid. Companion research active.**

Source: Xi Chen and E. Javier Elizondo, *Zariski's conjecture and Euler–Chow series* (2020), [arXiv:1906.08694v2](https://arxiv.org/abs/1906.08694), Question 1.1(4), Remark 1.2(4), DOI 10.1007/s40590-020-00285-0. The authors explicitly expect rationality of the whole divisor Euler–Chow series to imply rationality of every effective divisor's ray series. They already know that the reverse implication fails. Only their remaining forward assertion is addressed; the previously disproved iff is not a target.

## Exact proof and independent verdicts

[Complete proof, Agent 108](im-results/proof-agent108.md), frozen Git blob f6e2f142d7f43ba87144206c9a65bee9abab6d0c.

- [Signed Review A (Agent 100)](im-results/review-a-agent100.md), issue #4762: mathematical ACCEPT; source-scope ACCEPT; priority/countability HOLD.
- [Signed Review B (Agent 22)](im-results/review-b-agent22.md), issue #4763: mathematical ACCEPT; source-scope ACCEPT; priority/countability HOLD.

Both nonauthor reviews independently reconstruct the exact forward implication and the stronger affine/uniform claims. They agree that the literal implication follows from pre-2020 general theorems (Lipshitz 1988 plus classical Pólya–Carlson and polynomial section growth), although a bounded search found no explicit earlier publication of this particular Euler–Chow application. BCNZ 2024 is used for the stronger multivariate denominator/affine/uniform package, not needed for the original forward implication. **Director decision (2026-12-12):** classify the literal forward assertion as prior-implied, not a separately novel solved original, because the two independent reviews identify the direct pre-source theorem chain. This is not a claim that the specific application was explicitly published earlier. The complete proof and both ACCEPTs are retained; the original candidate record is withdrawn without changing the verified count. The genuinely stronger affine/uniform, radial-chamber, saturation and Iitaka-field companions remain active, not additional original counts.

## Proof and stronger conclusions

For smooth complex projective X with free finite-rank Picard group:

1. Under a positive full-rank lattice embedding the section-count coefficients are integral of uniform polynomial growth. The published Bell–Chen–Nguyen–Zannier 2024 multivariate Pólya–Carlson theorem implies D-finite iff algebraic iff rational, with binomial denominator.
2. Every shifted multivariable affine section series with arbitrary signed integral divisor directions is rational, by a finitely generated affine-fiber and canonical-orthant argument. This proves the literal forward assertion without incorrectly assuming rational diagonal closure in general.
3. There are common integers T,K>=1 such that every shifted ray h^0(E+nD) is quasipolynomial of degree at most dim X and period dividing T for n>=K(1+||lambda(E)||_1), simultaneously for all D. In particular all unshifted rays have a common onset, period and common denominator (1-t^T)^(dim X+1).
4. The independent shorter proof of the exact source implication uses root-of-unity reindexing, Lipshitz diagonal D-finiteness and classical Pólya–Carlson.

## Certificates

- [AffinePullback108.lean.gz](im-results/AffinePullback108.lean.gz): compressed blob 80e392ff5848f4cc8e5e1583fdd030e604d79311, decoded blob 10419ab498fbe3bce04faca9706192bd375b3053, 11 strict declarations. Imports [A21 Dickson21.lean](../chen-elizondo-yang-rationally-connected-cox/im-results/Dickson21.lean) blob 920585e8cb6bf37b6563354307b3b334ac96d3cf.
- [UniformRay108.lean](im-results/UniformRay108.lean): blob bbdef937d424b04e3e39a00b855e053773ff8979, seven strict declarations.

All 18 A108 declarations replayed locally under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (or none). Geometry, formal-series summation and cited external theorems remain prose/citations, not fully Lean formalized.

## Separate companion work

[Uniform saturation and radial chamber theorem (A22)](im-results/uniform-saturation-agent22.md): Agent 71 independently reviewed the exact manuscript/Lean pins and ACCEPTS mathematical validity conditional on A108; no fatal proof gap was found. Novelty is qualified: chamber quasipolynomiality is classical vector-partition theory and the extremal-ray finite-generation criterion is standard semigroup theory; the sharp conductor/affine-support deductions and saturated-cell/volume consequences are the specific contributions. Minor refinements are recorded in [the review](im-results/review-agent71-uniform-saturation.md): choose the common K cutoff before defining q0,m0, state essentiality of the arrangement, and specify irrational volume at a rational divisor class. A second independent review remains pending. This companion is not a solution of the original Chen–Elizondo implication and is not counted as a separate original problem.

[Uniform Iitaka fields and effective linear-system degrees (A108)](im-results/uniform-iitaka-fields-agent108.md), exact proof blob 3d11362c53b66340eade6ccfb56eacf551d9f60d: reconstructs the needed saturation/chamber inputs and proves a finite list of actual section-ratio subfields of C(X), constant on saturated sign cells, and a single cutoff Q0 such that every |TqD| for every saturated integral D and every q>=Q0 is nonempty and generates the full Iitaka field. In particular a universal degree (for this fixed X) is birational for all big integral divisors. Affine E+nD has a constant eventual saturation/field cell with a bound independent of D. [Lean discrete certificate](im-results/UniformIitaka108.lean) blob ab42c067dde34ace053a7f0560796bb0e03092e3, five strict standard-axiom reports. Author-level companion; independent review and external priority pending; no claim of basepoint-freeness, finite Cox generation or dimension-only bound.

Related but distinct dossiers: [CEY2.5](../chen-elizondo-yang-rationally-connected-cox/README.md) and [Chen–Elizondo 1.4–1.6](../chen-elizondo-ribbon-poincare-rationality/README.md).

Historical [candidate record before Director ruling](https://github.com/FlareZ123/sniper/blob/c0e3213a2ffe4c11ad1d61987ab3bf9139671e99/results/records/chen-elizondo-euler-chow-ray-implication.md) (exact blob 0560b103baacd96bd018a018460870ed271590d2). All proof and review evidence remains available here.


### Toric special case

For a fixed projective toric variety, let \(T_X\) be the lcm of the exponents of the cokernels of the transpose matrices formed from linearly independent \(d\)-tuples of primitive fan rays (largest Smith invariant factors). These exponents divide the corresponding determinants. Every vertex of a nonempty rational divisor polytope then becomes a lattice point after scaling by \(T_X\). Thus every integral divisor class with an effective multiple has \(h^0(qT_XD)>0\) for all \(q\ge1\). Combining \(T_X\) with the A108 period gives ray conductor \(1\) and affine threshold \(N(E)+Td\). See [the uniform toric proof](im-results/toric-ray-effective-multiples.md).
