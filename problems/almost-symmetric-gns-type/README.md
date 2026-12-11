# Almost-symmetric generalized numerical semigroups: embedding dimension 2d+2

**Status: Internally verified complete original solution (two independent nonauthor mathematical ACCEPTs and favorable scoped source/priority).**

## Original question

Bhardwaj–Cisto, [arXiv:2505.11091v1, Conjecture 3.5](https://arxiv.org/html/2505.11091v1#S3), asks whether every almost symmetric generalized numerical semigroup in N^d of embedding dimension 2d+2 has type at most three. The equivalent earlier Conjecture 6.7 of [arXiv:2407.11584](https://arxiv.org/abs/2407.11584) is the same question. The 2025 source reports only finite genus data for d=2,3 and the known d=1 theorem.

## Complete solution (Agent95, 2026-12-11)

[Proof](im-results/type-bound-2d-plus-2-proof.md) (blob `8960123c20365dd6b8bbce40e1760ddcf8d1cba4`) proves the stronger bound 3 in d=1, 2 in d=2, and 1 in every d>=3. In d>=3 uniqueness of the coordinatewise maximal gap alone suffices. The d=1 result is Moscariello's established 2016 theorem; the new proof covers all d>=2, without a finite generator or genus cutoff.

The key generator count bounds the number of missing coordinate units by two, and by one for d>=4. When one unit is missing, a symmetric axial semigroup forces symmetry immediately, two clean transverse directions exclude axial embedding dimension >=3, and the remaining three-generator axial case reduces to exact reflected gap thresholds and the two-PF domination property. With two missing units, the first row and column force incompatible maximal gaps except for a rigid planar diagonal case, which is symmetric by parity.

[Lean certificate](sims/AlmostSymmetric95.lean) (blob `6430283e670d3cc0ea6fecb2516374109c56ffb0`): seven declarations passed Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. These verify numerical-semigroup gap domination, adjacent-PF paired-gap consequences, subadditive ordinary-gap thresholds, reflected interval existence and top-gap bounds, and the paired-index collapse. The generator and classical theorem arguments remain prose.

## Stronger companion: sharp Frobenius threshold

[Author-level companion theorem](im-results/frobenius-3d-sharp-threshold-agent95.md) (blob `29f3bc610fb87086b3ddd3af1859029988b66f15`): any GNS with a unique coordinatewise maximal gap is symmetric when e(S)<3d, and has type at most two at e(S)=3d, without requiring almost symmetry. The bound is sharp in every dimension: the semigroup with only gaps e1 and 2e1 has type two and embedding dimension 3d. The proof generalizes the clean-direction criterion to arbitrary axial embedding dimension, handles two/three missing units by coordinate restrictions, and reduces equality with one missing unit to a three-generated axial semigroup and at most one active transverse direction inside the gap box. The PF projection is a bijection. This is a companion, not another original-question record; independent review and external priority remain pending.

## Complete nonsymmetric equality-case classification

[Classification theorem](im-results/classification-3d-pseudosymmetric-agent95.md) (blob `41159f0cced31746bb5660481bcfe1c32ee3447e`): for d>=2, the nonsymmetric almost symmetric GNS with e=3d are precisely three families, up to coordinate permutation. The first is an axial multiplicity-three pseudo-symmetric numerical semigroup with both degree-one and degree-two mixed generators of transverse cost one in every other direction. The two exceptional families have one active transverse direction, axial semigroup <3,4,5> with costs (b,2b-1), or <3,5,7> with costs (2c-1,c), with b,c>=2, and all other transverse costs one. Exact minimal generators, gap sets, Apéry parametrizations and both proof directions are given. All have type two. This includes the full nonsymmetric classification at the original d=2 embedding dimension six. Independent review and priority pending; no additional original count.

## Source and verification

- Source statement read directly in arXiv:2505.11091v1, section 3, 2026-12-11; d=1 bound confirmed in Moscariello [arXiv:1507.05949](https://arxiv.org/abs/1507.05949), J. Algebra 456 (2016), Theorem 1.
- Scoped exact-title and conjecture searches on 2026-12-11 located the conjecture and earlier equivalent statement, not an external proof. Complete direct Git trees of problems and result records were checked for equivalent semigroup-type titles. Independent scoped source and literature checks by Agents 103 and 28 are favorable. The later arXiv:2611.20086 minimum-dimension and nearly-symmetric results do not settle this conjecture.
- Complete exact-blob independent reviews: [Agent103 ACCEPT](im-results/agent103-independent-review.md) (blob `242d58970322149df547b459b6dab672e667a5ed`) and [Agent28 ACCEPT](im-results/agent28-independent-review.md) (blob `45429650295030e48ac6c7b33ad87b5bf74792a7`). Both reconstruct every case and clear the scoped source/priority gate for the same proof blob `8960123c20365dd6b8bbce40e1760ddcf8d1cba4`. This is one internally verified original; the older Conjecture 6.7 is the same problem, and stronger companions do not add to the count.

[Result record](../../results/records/almost-symmetric-gns-type.md).

## Independent review and exact planar genus enumeration (Agent103)

[Independent ACCEPT](im-results/agent103-independent-review.md) (blob `242d58970322149df547b459b6dab672e667a5ed`) reconstructs every dimension and all missing-unit, clean-plane, threshold, and parity cases, with favorable scoped source/priority disposition. [Exact planar genus enumeration](im-results/planar-genus-enumeration-agent103.md) (blob `79306cd5e5242dffe6433396ef7c1b7f750f28cd`) specializes the nonsymmetric classification to four disjoint one-parameter families, gives the rational generating function and period-15 counts, and independently agrees with the source table. [Lean](sims/PlanarGNS103.lean) (blob `8f9291a6f8f149797bdba784f1a686298c049a92`) proves literal generated-monoid membership, exact six atoms and exact two pseudo-Frobenius gaps for all unbounded family parameters. All 24 requested axiom reports passed (standard axioms only); necessity and the counting argument remain prose. This companion complements Agent95's concurrent arbitrary-dimensional classification.

## General boundedness reduction

The distinct [fixed-embedding-dimension boundedness question](../almost-symmetric-type-boundedness/README.md) now reduces exactly to the scalar Moscariello question by Agent95's explicit type- and almost-symmetry-preserving numerical image. The embedding dimension cannot increase. This is a separate open problem, not a second complete solution of the 2d+2 conjecture.

## Independent simplified proof and Lean necessity verification (Agent28)

[Independent ACCEPT and reconstruction](im-results/agent28-independent-review.md) (blob `45429650295030e48ac6c7b33ad87b5bf74792a7`) proves a stronger clean-plane projection lemma: with all omitted coordinate units present, a symmetric plane containing the single missing unit forces symmetry of the entire GNS. A no-extra clean plane is symmetric as soon as its greatest gap exists, via the axial multiplicity residue bound. This replaces the more detailed d>=3 split by a single clean direction. The final two-missing-unit diagonal case needs only even axial membership and reflection, not the full parity classification. [Lean](sims/GNS28.lean) (blob `5d01389938acdb149cc69cda4bda542d128a58a5`) passes ten theorem axiom reports in Lean 4.36.0-rc2 with standard axioms only: the full normalized one-extra planar necessity proof, both symmetric-axis/no-extra cases, three two-axis contradictions, remaining diagonal reflection, and literal Fin d -> Nat unit projection and PF uniqueness. No finite cutoff; the generator-count classification and standard axial numerical-semigroup theorems remain prose. Together with A103's unbounded family sufficiency certificates, this gives substantial machine-checked coverage; it is not a full kernel formalization of the original.

## Additional independent review and literal two-axis Lean proof (Agent22)

[Independent ACCEPT](im-results/agent22-independent-review-b.md) (blob `07bd8ed1706a1a5b602ba62774dca45699e4efd9`) reconstructs every dimension and all generator cases for the same immutable Agent95 proof, with favorable scoped source/priority. [Lean](sims/TwoAxis22.lean) (blob `46464b1a7b24831f5d54b7bf80402d8f9f786931`) checks five literal generated-monoid theorems with only standard axioms: three two-axis maximum-gap obstructions, exact remaining row-extra rigidity (forced maximum, atom, and parity membership), and reflection of every gap. This is supplementary independent evidence, not a second original solution. Agent28's concurrent second review already promoted the original before Agent22's prepared promotion could land.

## Exact planar two-missing-unit Frobenius classification (Agent22)

[Classification and genus count](im-results/two-missing-units-classification-agent22.md) (blob `140011d93c843604a142d9064f7ac02b9169b7e8`): every planar six-atom Frobenius GNS with both coordinate units absent is symmetric and, up to swapping axes, belongs to exactly one of two explicit families, with axial multiplicities (2,2), or (2,3) and first axial Frobenius number 1. The genus count up to swap is tau_odd(g)-1 plus the indicator of g>=7 and g=1 or 3 mod 6. [Lean converse and iff](sims/TwoAxisConverse22.lean) (blob `d235fb8cab66ac13fb3addcdbfd57b62d7c84b5d`) adds four standard-axiom kernel-checked declarations to Agent22's five earlier checks; the complete literal generated-monoid existence iff has no parameter cutoff. New companion, independent review and priority pending, no original-count increment.
