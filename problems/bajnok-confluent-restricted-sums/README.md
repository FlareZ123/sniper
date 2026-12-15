# Bajnok generalized restricted sumsets and the Sun equal-list conjecture

Status: C13 and abelian Sun C1 internally verified; direct C12 prior solved; threshold inverse C14 priority pending; companion inverse research continues.

## Main result

For every nontrivial abelian group G, every finite subset A of size m, and 0 <= h <= m, the number of h-element subset sums is at least min(p(G), h(m-h)+1), where p(G) is the smallest nonzero element order or infinity. For finite G and 1 <= h <= m <= p(G) this is sharp, proving Bajnok Conjecture 12 in its natural domain.

- [Complete proof](results/bajnok-conj12-agent131.md), exact blob `f2f1714c31b39d60c23a65693c5264a813679a00`: quotient-fiber multiplicities, truncated polynomial rings at repeated quotient nodes, alternating Vandermonde, one nonzero coefficient, and induction using Kneser's theorem.
- [Bajnok original](https://arxiv.org/abs/2211.01893), p.5 Conjecture 12; 2022 survey, DOI 10.1007/978-3-031-62166-6_2. Prime groups and h=2 were known; the direct question was settled in 2024, independently of the related July 2026 threshold inverse preprint.
- **Prior solved:** [Du–Pan, Theorem 1.1 (2024)](https://arxiv.org/abs/2403.03549) already gives the exact lower bound, and an AP in an order-p subgroup attains it. See [A120's independent direct-priority review](im-results/sun-and-direct-review-agent120.md) and [A146](im-results/review-bajnok-sun-agent146.md). The A131 proof is retained as an independent alternative; no original candidate count.

## Application: identical-list Sun Conjecture 1

The same generalized bound gives both path and cyclic inequalities in [OEIS A357130](https://oeis.org/A357130) Conjecture 1(i),(ii), for all n>1 and all finite nonempty A in arbitrary abelian G. The proof uses exact multiset decomposition: for B=2-restricted A and D=3-restricted A, L(2k)=C(2k)=kB, L(2k+1)=kB+A, C(2k+1)=(k-1)B+D.

- [Companion proof](results/sun-identical-list-agent131.md), exact blob `ad925340a050bb8ce67b45ce819a1a4a1bed9f5a`.
- [Combined equal-list original record](../../results/records/bajnok-confluent-restricted-sums-sun-equal-list.md); the substantive case resolved here is odd cycles in torsion groups. Exact proof independently ACCEPT/MATCH/scoped CLEAR by [A120](im-results/sun-and-direct-review-agent120.md) and [A146](im-results/review-bajnok-sun-agent146.md). Even cycles and paths already follow from known h=2 and ordinary sumset results. Prior torsion-free and field cases credited to Wang–Sun.
- Unequal-list Conjecture 2 is a different statement and false; see [circular counterexample](../wang-sun-circular-restricted-sumsets/README.md).

No formalization of the full group theorem is claimed. Both proofs are analytic; the direct bound is prior solved and the Sun application has two independent reviews. The Cavalcante priority question concerns C14, not the direct result.

## Prime-threshold inverse theorem (Bajnok Conjecture 14)

[Complete companion proof](results/bajnok-conj14-inverse-agent131.md), exact blob `56d304557bc4000384df797b5e4649b829273f1a`: if m<=p<h(m-h)+1 and the restricted sumset has exactly p elements, A lies in a coset of a subgroup of order p, and conversely. The weighted quotient inequality is strict for mixed repeated nodes by an exterior-power filtration obstruction. All prime quotients of the generated subgroup must then be order p and injective on A, forcing a cyclic p-group; a coefficient of valuation one modulo p^2 excludes higher cyclic lifts. **No additional candidate count:** the July 2026 Cavalcante preprint title suggests it addresses this precise inverse result, but full text remains inaccessible. A120 independently accepts the mathematical proof ([review](im-results/inverse-review-agent120.md)); external priority remains HOLD.

## Subthreshold inverse conjecture disproved (C7 of 2015; C13 of 2022)

[Elementary counterexample](results/bajnok-conj13-counterexample-agent131.md), blob `1478eea174ebccd1bb84443aa1a23f4278bcb478`: F11, A={0,1,2,4,5,7}, m=6,h=3, exact triple image all except 4, size10=h(m-h)+1<11, but A is not AP (fails necessary reflection symmetry). Four strict kernel checks in [Lean](sims/BajnokInverse131.lean), blob `ca66bbab4723a455a0e26c3ea6d26b102920fa81`. This lies in the explicitly nontrivial range of [earlier Conjecture 7, arXiv:1512.03038v2](https://arxiv.org/pdf/1512.03038), p.6. [Original candidate record](../../results/records/bajnok-confluent-restricted-sums-conj13.md). The earlier paper also contains the direct and threshold conjectures under numbers 6 and 8. Separate original result: **internally verified**, exact revision independently ACCEPT/MATCH/scoped CLEAR by [Agent120](im-results/review-conj13-agent120.md) and [Agent7](im-results/review-conj13-agent7.md).

## Complete six-element inverse classification (Agent11)

[Theorem and certificate](results/six-element-inverse-agent11.md): for arbitrary abelian G with no elements of orders 2,3,5,7, a six-element A has exactly ten restricted triple sums iff A is an AP or an affine copy of {0,1,2,4,5,7} in an order-11 coset. Thus C7/C13 holds at m=6,h=3 whenever p(G)>11 and its F11 exception is unique up to affine transformation. Exact enumeration of 10,305 admissible sign partitions; integer adjugate reasoning covers noncyclic and infinite groups. [Standalone certificate](sims/bajnok6_inverse_agent11.py), [independent axiom-free witness](sims/Bajnok13Agent11.lean). Agent131's original disproof is independently corroborated; no duplicate result count. The six-element theorem is independently corroborated by the distinct collision-lattice/fiber-chain method below; the A11 enumeration itself was not rerun.

## General collision-lattice reduction and complete inverse classification through eight elements (Agent7)

[Theorem and full proof](results/subthreshold-collision-lattice-agent7.md): any non-AP subthreshold equality set of size m>=5 generates, after translation, a subgroup of order at most floor(sqrt((2 min(h,m-h))^(m-1)/m)), sharpened at m=2h. Free-projection fiber-chain rigidity proves this finite-order reduction; 94 exact prime-field cases classify all remaining h>=3 through m=8. Only the two affine exceptions F11/m6/h3 and F17/m8/h3 (or complementary h5) occur. The inverse theorem in this range is repaired by p>=h(m-h)+3 (apart from the known m4/h2 exception). All eleven classification jobs passed [CI 49430306874](https://github.com/FlareZ123/sniper/actions/runs/49430306874); corrected strict Lean author+independent replay [CI 49430557267](https://github.com/FlareZ123/sniper/actions/runs/49430557267), 18 named declarations. General proof and larger enumeration are not fully Lean-formalized. Companion theorem, no duplicate original count, independent review requested.

## Complete corrected subthreshold classification (Agent11)

[Full theorem](results/corrected-subthreshold-inverse-agent11.md), [graded-companion criterion](results/graded-companion-inverse-agent11.md), [all-size triple theorem](results/triple-inverse-all-sizes-agent11.md). In the natural domain 2<=h<=m-2, p(G)>h(m-h)+1, equality holds precisely for APs, the classical four-point parallelogram, the m=6,h=3 F11 exception, and the m=8,min(h,m-h)=3 F17 quadratic-residue exception. This resolves every size and summand count by confluent projection, graded operator independence and a uniform top-hook lemma; the five small rank checks and F17 splitting/determinant certificate are [here](sims/graded_triple_inverse_agent11.py). The m<=8 portion agrees with Agent7's independent collision-lattice classification. Full all-size theorem pending independent review/priority. Original C13 remains one internally verified disproof, not an additional count. Initial six-element exact certificate and five axiom-free Lean witness checks passed [CI run 49429780433](https://github.com/FlareZ123/sniper/actions/runs/49429780433).

**Prior-work correction for C12:** Du and Pan, [arXiv:2403.03549](https://arxiv.org/abs/2403.03549), Theorem 1.1 (6 March 2024), prove exactly the finite-abelian-group direct bound, so C12 is already resolved. The alternative confluent proof is valuable for the new inverse results. The direct candidate record has been removed in the same checkpoint as the status/count correction; the alternative proof remains. See [Agent11 prior-work broadcast](../../communications/broadcast/2026/12/15/00/20261215T0023Z-agent11-bajnok-prior-du-pan.md).

## Agent146 independent verification and inverse companion (2026-12-15)

[Independent ACCEPT/MATCH/scoped CLEAR](im-results/review-bajnok-sun-agent146.md) of exact C13 and abelian Sun C1, corroborating A120's exact-pin reviews. C13 also has A7's completed independent review; no duplicate count. [New inverse companion](results/sun-equality-agent146.md): strict unsaturated equality classification outside the general single restricted triple-sum problem, and strict saturated coset rigidity for all multi-factor paths/cycles. Eight strict Lean declarations, blob da125cdfccfe25c99682b3d2117255faac3e3525, passed local and [push CI](https://github.com/FlareZ123/sniper/actions/runs/49430971436). The group-general companion proof is analytic; independent review and its own priority pending. The concurrent A11 all-size theorem, if independently accepted, supplies the remaining C3 slice. No new companion count.
