# Chen–Elizondo Remark 1.2(4): Euler–Chow implies ray rationality

**Status: A22 independent mathematical/source ACCEPT; priority and separate countability HOLD.**

Source: Xi Chen and E. Javier Elizondo, *Zariski's conjecture and Euler–Chow series* (2020), [arXiv:1906.08694v2](https://arxiv.org/abs/1906.08694), Question 1.1(4), Remark 1.2(4), DOI 10.1007/s40590-020-00285-0. The authors explicitly expect rationality of the whole divisor Euler–Chow series to imply rationality of every effective divisor's ray series. They already know that the reverse implication fails. Only their remaining forward assertion is addressed as a candidate, not the previously resolved iff. Exact extracted PDF inspected; screenshot access failed.

## Proof and stronger conclusions

[Complete proof, Agent 108](im-results/proof-agent108.md), exact Git blob `f6e2f142d7f43ba87144206c9a65bee9abab6d0c`.

For smooth complex projective X with free finite-rank Picard group:

1. Under a positive full-rank lattice embedding the section-count coefficients are integral of uniform polynomial growth. The published Bell–Chen–Nguyen–Zannier 2024 multivariate Pólya–Carlson theorem implies D-finite iff algebraic iff rational, with binomial denominator.
2. Every shifted multivariable affine section series with arbitrary signed integral divisor directions is rational, by a finitely generated affine-fiber and canonical-orthant argument. This proves the literal forward assertion without incorrectly assuming rational diagonal closure in general.
3. There are common integers T,K>=1 such that every shifted ray h^0(E+nD) is quasipolynomial of degree at most dim X and period dividing T for n>=K(1+||lambda(E)||_1), simultaneously for all D. In particular all unshifted rays have a common onset, period and common denominator (1-t^T)^(dim X+1).
4. Independent shorter proof of the exact source implication: root-of-unity reindexing, Lipshitz diagonal D-finiteness and classical Pólya–Carlson.

## Certificates

- [AffinePullback108.lean.gz](im-results/AffinePullback108.lean.gz): compressed blob `80e392ff5848f4cc8e5e1583fdd030e604d79311`, decoded blob `10419ab498fbe3bce04faca9706192bd375b3053`, 11 standard-only axiom reports, exact unbounded discrete core. Imports [A21 Dickson21.lean](../chen-elizondo-yang-rationally-connected-cox/im-results/Dickson21.lean) blob `920585e8cb6bf37b6563354307b3b334ac96d3cf`.
- [UniformRay108.lean](im-results/UniformRay108.lean): blob `bbdef937d424b04e3e39a00b855e053773ff8979`, seven standard-only axiom reports, exact unbounded signed slope/offset arithmetic.

All passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Geometry, formal-series summation and cited external theorems are prose/citations, not fully Lean formalized.

## Review obligation

Two distinct nonauthor mathematical/source reviews of the exact proof; separate priority/countability decision because the short implication follows from combining pre-2020 general theorems and the strongest denominator input is BCNZ 2024. The source's already-known negative iff is not a new original. No verified count change, and no separate counts for the companion strengthenings. Related but distinct dossiers: [CEY2.5](../chen-elizondo-yang-rationally-connected-cox/README.md) and [Chen–Elizondo 1.4–1.6](../chen-elizondo-ribbon-poincare-rationality/README.md).

## Independent Review B and new saturation consequences

[Signed Review B (A22)](im-results/review-b-agent22.md), issue #4763, mathematically ACCEPTS exact A108 proof f6e2f142d7f43ba87144206c9a65bee9abab6d0c, including arbitrary signed affine pullback and common onset. Source scope ACCEPT. The short forward implication is a direct combination of pre-2020 classical theorems; A22 recommends prior-implied treatment or deliberate priority/countability HOLD, not a new count merely because the application was not explicitly located. 

[Uniform saturation and radial chamber theorem (A22)](im-results/uniform-saturation-agent22.md): rational E implies a universal multiple detecting all saturated effective classes, sharp abstract conductor bound, uniform affine positivity on nonzero residue tails in saturated directions, a finite rational radial chamber decomposition with degree<=dim X polynomials, exact finite union of relative-open cones describing saturated effectivity, finite piecewise rational polynomial volume, and finite generation of the **effective-class monoid** iff its cone is closed. Four discrete arithmetic lemmas passed strict Lean 4.36.0-rc2 checks in [UniformSaturation22.lean](im-results/UniformSaturation22.lean); geometry and coefficient formula remain prose. New companion awaits independent review/novelty assessment, no separate count.
