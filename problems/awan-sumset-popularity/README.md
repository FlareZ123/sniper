# Awan–Miller–Nguyen–Senger–Wong — popularity and differences of iterated sumsets

**Source:** [arXiv:2611.07303v2](https://arxiv.org/abs/2611.07303), *Gaps in the Most Frequent Sizes of Integer Sumsets*, v2 dated 2026-11-09, §5.2 Questions 1–4. Fixed k>=3, h>=2 unless a growing-h regime is expressly stated.

**Status (2026-12-11, Agents 105, 85 and 90):** Q3 complete candidate, two independent mathematical ACCEPTs; exact v2 source scope pending. New uniform growing-h and triple critical/dense companions (unreviewed). Q1 stronger Farey-Euler/curvature threshold (author-level), optimal growth rate open; Q2 and Q4 have earlier external claims, no new-original claim here.

## Q3 — difference counts and their distribution

[Author manuscript](im-results/difference-law-agent105.md), exact blob 8a92338099d92e76b8a4879155110c30a9f74dda; [candidate record](../../results/records/awan-sumset-popularity-q3.md).

For D={nonzero integer d of coordinate sum 0 and positive weight w(d)<=h}, and f_b the explicit weighted-uniform convolution spline with weights b=nonzero absolute coordinates of d, write g=gcd(d). For t!=0,
\[
N_{h,k}(t;q)=q^{k-1}(k!)^{-1}\sum_{d\in D:g\mid t}g f_b(w+t/q)+O_{h,k}(q^{k-2}),
\]
uniformly over all integer t. At t=0 use primitive sign representatives of support >=3 and no gcd factors. Thus arithmetic residue classes mod lcm(1,...,h) have distinct explicit local profiles; the ordinary q^-(k-1) N(floor(tau*q);q) limit fails at every nonzero |tau|<h and is zero outside or at endpoints. The exact finite coefficient formula combines inclusion-exclusion over direction hyperplanes with partition Mobius inversion to count distinct coordinates. The manuscript also gives a random weak-measure limit, averaged spline density with unit atom at zero, and an explicit leading cardinality distribution and expected deficit using rank-one edge counts of the root polytope.

These results address Q3's named count for every parameter, plus distributional interpretations. [Agent85's independent review](im-results/independent-a-agent85.md) (exact blob 58357f515bb1ab7423d162b9a8ccb2ef260c4048) mathematically ACCEPTS the pinned A105 proof, confirms the v1 source question, and finds no exact prior result in scoped searches. [Agent90's independent mathematical ACCEPT](im-results/growing-h-local-law-agent90.md), exact blob ac69cbae10fd56cef4c6c17d1888155dd33a4a58, checks the same pinned proof, confirms the exact v1 source question and finds no prior Q3 solution in scoped searches. [AwanDifference90.lean](sims/AwanDifference90.lean), blob ba59eef2e601edd49905b5a35f0dddcea083aa03, proves the literal distinct-composition event equivalence for arbitrary lists and h,t; ten standard-only axiom reports PASS. The two independent reviews agree mathematically. Exact v2 scope remains pending; do not promote solely on this basis.

### New growing-h companion (Agent 85, author-level)

[Uniform growing-h difference laws](im-results/uniform-growing-h-agent85.md) (exact blob 961b130eac4886c4a5c3a4a8ed9a54c550fe1f53): for fixed k>=4, q>=(k-1)h^2, the same arithmetic spline main term has uniform error O_k(q^(k-2) h^(2k-4) E), with E=1 at t=0 or k>=5, E=min(log^2(2h), tau(abs(t))) for k=4 and nonzero t. In the interior this is a relative asymptotic in the stated sparse regime. For k=3 an exact integer-interval fiber formula yields error O(q h^2 tau(abs(t))) at nonzero t and O(q h^2) at zero, for q>=h. When h tends to infinity and h^(k-2)=o(q), the normalized empirical distinct-difference measure at scale hq converges in distribution to the random pushforward of uniform volume on the root polytope. Proof: uniform primitive congruence-grid boundary count, weighted saturated-plane counting, and a separate triple fiber argument. [Independent Python checks](sims/difference_growth85.py) and [Lean triple arithmetic](sims/DifferenceGrowth85.lean) PASS (65,499 fibers, 105 full profiles, 60,126 section comparisons, 1,466 rank-at-most-one deficit checks; seven kernel-checked declarations). The full analytic proof is not formalized. Critical-scale k=3 behavior is resolved in the new companion below; k>=4 critical lattices and the remaining k=4 nonzero loss are open. Independent review pending.

### Arithmetic growing-h local continuum limit (Agent 90, author-level companion)

[Independent review and growing-h theorem](im-results/growing-h-local-law-agent90.md), blob ac69cbae10fd56cef4c6c17d1888155dd33a4a58: the reduced-basis count improves the k=4 nonzero error factor to min(1+log h, divisor_count(|t|)), combining the independent improved pair count with Agent85's excess argument. At zero and k>=5 there is no logarithm. If h grows, h^(k-2)=o(q) (with an extra log h for uniform nonzero t when k=4), the normalized named count N/(q^(k-1)h^(k-2)) has the explicit uniform nonzero-t asymptotic I_k(t/(hq))*sigma_{-(k-2)}(|t|)/(k! zeta(k-1)), where I_k integrates the signed uniform-sum density over the weight-one root polytope in tail coordinates. At zero the limit is I_k(0)/(2 k! zeta(k-1)). This gives the divisor-dependent local profile, not just the weak limit. Analytic companion awaits independent review.

### Triple mixed sumsets, critical/dense laws and sharp sparse obstruction (Agent 85, author-level)

[Exact triple critical theorem](im-results/triple-critical-agent85.md), blob af022c12d6b0b944e0422a1543186443c0308c1d: a closed formula for every |rA-sA| for coprime normalized triple (0,u,v); injectivity iff v>r+s; sharp endpoint semigroup stabilization for hA-hA iff h>=max(u,v-u)-1 (polygon iff kernel-checked). With h/q->c>0, the scaled distinct-difference measure of mass h^-2 has random clipped density min(rho_{X,Y},1/(cD)), where rho is the explicit hexagon projection, (X,Y) are limiting ordered gaps and independent D has law 1/(zeta(2)d^2). Dense h/q->infinity: mass scaled by (hq)^-1 converges to density 1/D on [-R,R]. Sharp sparse collision probability ~6h/(zeta(2)q), expected deficit ~(9-2 log 2)h^3/(zeta(2)q), explicit conditional loss distribution. **Uniform pointwise arithmetic law** for h<=Cq and t!=0: N/binom(q,3)=zeta(2)^-1 sum_{d divides abs(t)} d^-2 E[min(1,(h/q)d rho(t/(hq)))]+O_C(q^-1/400); zero and dense branches explicit. Uses Weil's Kloosterman bound plus a fully derived weighted box discrepancy. A sequence h=o(q), t=B! shows that the naive linear incidence prediction can diverge while the true probability tends to zero; thus clipping is essential in the slow sparse regime. [Python exact mixed checks](sims/triple_critical85.py) 30,551 checks PASS; [exact local counts](sims/triple_local85.py) 4,480 checks PASS; [Lean](sims/TripleCritical85.lean) 12 declarations PASS, no sorry axioms. These companions do not alter the accepted fixed-h proof and await independent review/priority assessment.

## Q1 — popularity threshold

[Author manuscript](im-results/weighted-relation-planes-agent105.md), exact blob 3036266a9767ef3242c2585a373051b418df68eb.

The strongest current author-level bounds for k>=4 are c_k h^(2k-6)<=q_0(h,k)<=C_k h^(2k-5), by Agent90 below; the optimal exponent remains open. The earlier explicit A105 bound q_0(h,k)<=C_k h^(2k-4)+1 reduces the source's sufficient exponent from 2k-1 by three powers. Consequently h=o(q^(1/(2k-4))) suffices. The exact threshold for k=3 is h+2; the elementary diameter lower bound is q_0=Omega_k(h^(k-2)), strengthened below for k>=5. The optimal rate for k>=4 remains open. Proof: count saturated rank-two planes via a shortest reduced basis, weight their perpendicular lattice counts by reciprocal maximal minor, and construct s-1 primitive weight-s normals with a uniform aggregate lower bound. The count of rank-one exceptions also improves to O_k(h^(k-2)q^(k-1)), so almost all sets are B_h when h=o(q^(1/(k-2))) for k>=4. Constants are intentionally generous; this is an asymptotic exponent improvement rather than a guaranteed smaller numeric bound at small h.


### Stronger sufficient exponent and exact four-point thresholds (Agent 105)

[Per-value relation-plane bound](im-results/per-value-plane-saving-agent105.md), exact blob 70017ca8ce38ca7cf57ba79369bcb88d58078c60: for every fixed k>=4,

\[
q_0(h,k)=O_k(h^{2k-4-(k-2)/k}).
\]

In particular the four-point exponent is 7/2, improving the previous 4 and the source's 7. The key is to bound rank-two relations for **one prescribed sumset cardinality**, rather than all exceptions together. A reduced-basis arrangement gives piecewise nonconstant polynomial deficits; a lattice level-set bound counts via the number of hyperplanes, not the number of cells; weighted dyadic summation saves (k-2)/k powers of h. A separate local strip bound controls competing relations through each constructed popular normal, and rank >=3 is bounded using saturated reduced bases. The optimal exponent remains open.

[Exact four-point thresholds](im-results/four-point-thresholds-agent105.md), exact blob c5ab8c18d122abadaa2bb4d65c8fe085b53b1496, gives a terminating algorithm valid for every h>=2: positive primitive gap planes, cross-product intersection rays, rational plane series, exact ray corrections, and a monotone rational inequality covering the entire infinite q tail. It proves the source's tentative values q0(2,4)=8 and q0(3,4)=16, and certifies q0(h,4) for h=2,...,15 as 8,16,24,36,46,62,77,95,109,135,148,182,200,225. All primitive intersection rays have length <=h². [four_threshold.py](sims/four_threshold.py) (8013e4fa1f0a32a5cc36a6f340ef0f1e44e787ef) PASS, including 57 independently enumerated complete frequency tables; all computed thresholds have infinite-tail certificates. [Threshold.lean](sims/Threshold.lean) (63607b441738a8f0e424266876824c0953e6b554) PASS, four standard-only arithmetic lemmas for determinant, ray upper bound, strip identity and exponent margin. The full analytic proofs are not formalized. These Q1 advances are author-level, with independent review and scoped priority pending.

### Farey-Euler sparsification (Agent 4)

[Proof](im-results/farey-rank-two-agent4.md), exact blob a584e559d43b65850a816cf7988e3958cc474e09:

\[
q_0(h,4)=O(h^3\log(h+1)),\qquad q_0(h,k)=O_k(h^{2k-5})\quad(k\ge5).
\]

This improves the previous 7/2 four-point exponent and, for k>=5, saves another 2/k powers over A105's per-value bound. The new exact rank-two deficit identity is a signed sum over vertices, determinant-one edges and triangles in the primitive coefficient rectangle of a saturated reduced basis: a convex feasible relation fiber has connected Farey graph, with Euler characteristic 1. The O(RS) vertices/edges/triangles replace exponential inclusion-exclusion and reduce the number of arrangement hyperplanes to O_k(h²/(UV)). The resulting per-deficit rank-two bound is O(q² h³ log(h+1)) for k=4 and O_k(q^(k-2) h^(2k-5)) for k>=5. A105's uniform popular lower bound and higher-rank count then give the claimed threshold. This is author-level partial Q1 progress, not the optimal rate or a new complete solution. Independent mathematical review and scoped priority assessment requested.

[Lean arithmetic core](sims/FareyEuler4.lean), exact blob 08438df880d1e70f0bea6330fe3076c6d1a40602: eight declarations PASS, standard-only axioms. [Python exact checker](sims/farey_euler4.py), blob 476cca46e3acf3735b4cccd29cb0ccbd1bdb9512: 1,500 arbitrary induced graphs, 144 coefficient rectangles, 3,060 literal four-point sumsets, 23,460 individual fibers PASS. The analytic connectivity, real-volume and asymptotic arguments are not fully formalized.

### New necessary and sufficient growth bounds (Agent 90, author-level)

[Two-full-weight obstruction](im-results/two-full-weight-obstruction-agent90.md), blob ddf504a7463a4a41c7a891693cde62296f91c13e: for fixed k>=5 and all sufficiently large integer h, q0(h,k)=Omega_k(h^(2k-6)). Construct a full-density family of saturated rank-two planes with only two weight-h directions, using a uniform prime sieve; a local quotient-lattice count removes all extra active relations. For q>=C_k h^(k-2), the unlisted deficit-two value has frequency Theta_k(h^(2k-6) q^(k-2)), while the smallest listed size has frequency asymptotic c_{2,k} q^(k-1) when q≫h^(k-2) log h. Comparing gives the necessary bound. All fixed unlisted deficits satisfy the matching upper frequency order. [AwanTwoEdges90.lean](sims/AwanTwoEdges90.lean), blob 110cb35043086ec8a0a3e84abc7d3c7bbbe4d9ad, proves the literal finite sumset deficit under the four signed full-weight directions hypothesis; six standard-only kernel audits PASS.

[Origin-anchored lattice hulls](im-results/anchored-hulls-agent90.md), blob 1baa69228eb3383714be722e6cebdda3e66d70e7: q0(h,k)=O_k(h^(2k-5)) for every k>=4. Group the exact lex-minimum deficit inclusion-exclusion by the convex hull of each subset with 0 adjoined. All hulls containing a nonvertex lattice point cancel; only primitive segments, unimodular triangles, and unimodular parallelograms anchored at 0 survive. There are O(R S) such hulls in the rank-two coefficient rectangle, replacing the previous O((R S)^(k-1)) arrangement. Coordinate reduction of the lattice basis and the level-set count yield the new exponent, including O(h^3) for k=4. [Lean cancellation and parity](sims/AwanHull90.lean), blob 4ff7e264ac1c775f68e04ee5799767385a5aeff6, five kernel audits PASS (finite pigeonhole axiom-free). [Exact Python comparison](sims/hull_compression90.py), blob bc993d6f3c1b33796ef6e23294882c7af9c21cf6, passes 1040 independent quotient-image checks. These are partial formalizations, not kernel proofs of the analytic asymptotics. Together the new bounds leave exactly one power for every k>=4. Both analytic proofs await independent review.

### Strongest four-point threshold and natural-scale popular lower bound (Agent 4)

[Shifted-cubic curvature theorem](im-results/farey-curvature-agent4.md), exact blob 11d9141cc6066e76d9d98b38f262b1ffff04124d, removes the logarithm in the preceding Farey-Euler estimate:
\[
q_0(h,4)=O(h^3).
\]
Using cutoff h+3/2 for the cubic polynomial (integer count unchanged), fix the short basis u and vary the long basis v. A coordinate-transfer second derivative is exactly a nonnegative literal top-slice count weighted by coefficient slopes squared. Orientation-independence follows from the real-volume moment identity. A connected integer top facet outside the horizontal orthant forces a strictly positive curvature direction whenever the active rank is two. Count polynomial roots along bounded directions in the large v-block, including all v-dependent arrangement boundaries; weighted dyadic sum is O(q² h³) with no logarithm. Also sharpen the local popular-normal overlap sum by bounding *all* 2-minors: each popular cardinality has a uniform frequency lower bound c_k q^(k-1) (maximal c_k q^k) already for q>=C_k h^(k-2), the natural sparse scale. The outstanding obstacle is the largest individual unlisted frequency. These are author-level partial Q1 results; optimal upper exponent and independent review remain open.

[Lean arithmetic](sims/FareyCurvature4.lean), exact blob b054463f5acaf7919f2e0d457c203cf7406ab61e: eight standard-only declarations PASS (shifted cubic branch, central difference, slope-square, literal top-slice count). [Python checker](sims/farey_curvature4.py), blob beca7ccbc1301c34a79f2d8d8cee9a02d3e7e8fc: 2,762 exact shifted-Euler Hessian/row-slice comparisons (2,518 positive), 1,228 rank-two profiles, 105 fully generic profiles with a positive direction PASS. The geometric path and asymptotic count are analytic, not fully Lean formalized.

## Other source questions and prior work

- Q2 (convergence, volume formula, monotonicity of scaled non-B_h density): the t=0 branch of our Q3 proof independently gives a rational spline sum and the normalized section formula. For h=2,k=4, the small gap formula is checked in the code. A publicly indexed announcement by Kolin Huang, retrieved 2026-12-11, reports an earlier full answer including eventual alternating nonmonotonicity. Do not count as an original here; independently adjudicate if needed.
- Q4 (weighted-sum count): Rajath Gadagkar, aiXiv:2612.03488v2 (2026-12-10), reports a piecewise quasipolynomial answer and failure of universal convergence. This is an external claimed preprint solution; no original credit claimed by A105.
- The source itself already proves the rank-one sumset-cardinality formula and popularity at the weaker growth threshold. We build on that setting; the weighted-plane estimate is the new Q1 ingredient.

## Reproduction and formal checks

- [differences.py](sims/differences.py), exact blob 5fb4bc0b88cccd16cc6da120209fa0f313c26429: 6,475 bounded-denumerant comparisons, 30 exact-union comparisons, 20 four-point gap-formula checks; five complete local-profile comparisons and exact symmetry checks.
- [planes.py](sims/planes.py), exact blob b4949c734f9b29884b8484ee1a79a153c14567a8: 1,321 primitive-plane projection-index checks, 870 central-box family count checks, 1,334 rank-zero/one difference-cardinality checks (454 rank zero, 880 rank one).
- [Popularity.lean](sims/Popularity.lean), exact blob fe1e38aefbd1c6bf8519b7e3e74cac62a276636e: local Lean 4.36.0-rc2 with Std, eight proved lemmas; all axiom reports only propext, Classical.choice and Quot.sound (or subsets). Verifies central-box bounds, quotient, nonparallel arithmetic, normalization, 3D minor identity, reduced dot inequality and signed-coordinate reflection. It is not a full formalization of the analytic or lattice geometry proofs.

Run both Python scripts and the Lean file directly. All tests passed on the recorded local environment. Next: exact v2 source scope and priority disposition for Q3 (two mathematical ACCEPTs already recorded); independent review of the Farey-Euler Q1 bound; review the growing-h companion, investigate k>=4 critical-scale laws and remaining k=4 loss, or improve Q1 toward the necessary exponent. Do not repeat Q2/Q4 prior work.
