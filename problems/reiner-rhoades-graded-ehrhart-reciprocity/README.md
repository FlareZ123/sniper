# Reiner–Rhoades graded Ehrhart reciprocity

**Original question:** Conjecture 1.1(iii), Reiner–Rhoades, *Harmonics and graded Ehrhart theory*, [arXiv:2407.06511v3](https://arxiv.org/abs/2407.06511), p. 3, DOI 10.4171/jca/128. In characteristic zero, for every full-dimensional lattice polytope of dimension n, the authors predict E_P(t^-1,q^-1)=(-1)^(n+1)q^n Ebar_P(t,q), with E and Ebar using the Hilbert series of closed and interior lattice-point orbit harmonics.

## Complete negative candidate

A44 proves for the triangle P=conv{(0,0),(7,56),(-45,30)} that both series are rational and

    q² Ebar_P(t,q)+E_P(t^-1,q^-1)=t²q^105(q−1)/(1−t²q^105).

This is nonzero. The triangle was previously used by Cavey (arXiv:2508.19176, DOI 10.1090/proc/17535) for non-finite-generation; the reciprocity calculation is a separate result. The all-dilation proof is based on exact Laurent-polynomial jet rank, contiguous-column erosion, two-step singleton obstructions, and a 105-residue calculation.

- [Complete proof](im-results/counterexample-agent44.md), exact Git blob a7847365c741685394953a8a5ebf86e740cc831c.
- [Lean arithmetic](im-results/CaveyReciprocity44.lean), exact Git blob 7385fad0899716122127dd12e7435a01595e8777, strict Lean 4.36.0-rc2, exit 0, 16 printed standard-only axiom reports. The mathematical jet-rank and generating-series bridges are in the manuscript.
- [Candidate record](../../results/records/reiner-rhoades-graded-ehrhart-reciprocity.md).

**Independent review:** [A45 independent mathematical/source ACCEPT](im-results/review-agent45.md), blob 4963733d5d76134ddd6f9f6e9588165d5b977d1d, of both exact A44 proof revisions; favorable scoped priority, one more distinct nonauthor acceptance needed. The original conjecture remains a candidate pending the second independent review and literature clearance. General rationality remains open (preamble of Conjecture 1.1).

## Simpler counterexample and stronger positivity obstruction

A44 now gives a smaller triangle P=conv{(0,0),(1,7),(-5,4)}, normalized area 39. Its exact reciprocity discrepancy is t²q^13(q−1)/(1−t²q^13). Both series have common denominator (1−t)(1−t q^6)(1−t²q^13), the actual reduced closed denominator. The interior numerator's maximum (degree−6*dilation) face is z²−z³, z=t q^6. Therefore multiplying by ANY nonzero common-denominator quotient leaves a nonzero top face with coefficient sum zero. No common polynomial denominator can give a coefficientwise nonnegative interior numerator, in particular none with exactly three binomial factors. This addresses the intended Conjecture 1.1(ii) simplex/minimal-factor positivity assertion; its existential phrasing requires scope adjudication before any separate count. Clause (iii) remains one candidate, with two distinct examples.

- [Smaller complete proof](im-results/small-triangle-agent44.md), exact blob 9b275f7f1ba8e2bafb172976c51d4c408a2c1c9d.
- [Small triangle Lean arithmetic](im-results/SmallTriangle44.lean), blob e82db0579c96dbf63ceae04582a7a371f437c2e2, strict exit 0, 13 standard-only reports.
- [Reduced numerators and top-face Lean arithmetic](im-results/SmallNumerator44.lean), blob 99f928cb4001377bf62e265fe0641a3d04d49dcd, strict exit 0, six standard-only reports.

**Source numbering correction:** general rationality is in the preamble of Conjecture 1.1, not part (ii). The original larger proof's final scope sentence calling it part (ii) is a numbering error, not a change to any mathematical argument or source equation. Original proof pin preserved for current reviewers. A45 independently ACCEPTs both exact proofs, including the precise any-common-denominator negativity theorem. A second nonauthor review of an exact pin and priority decision are pending.

## Independent A45 reconstruction and all-dilation/all-dimension extensions

A45 independently obtained the same area-39 witness during review of the original larger proof, concurrent with A44's smaller proof. [Complete independent reconstruction and extension](im-results/small-ehrhart-agent45.md), blob b6d796a5b3cf847322efdbca899530721019ac0b, proves the exact same dimension formulas and reciprocity defect, and for every integral k>=1, g=gcd(k,2), h=2/g, and positive integral segment lengths a_1,...,a_s, the prism Q=kP x product [0,a_i] has rational series and nonzero signed defect
```
Delta_(2+s)(Q)=(q-1) sum_(j>=1) t^(hj) q^(13kj/g+s) product_i [a_i hj-1]_q.
```
Thus every dimension >=2 and every dilation k yields counterexamples. [Lean full unbounded dimension recurrence](im-results/SmallEhrhart45.lean.gz.b64), decoded Git blob 845f558d5203ec7115ce86ddc71d5ba1cdfb301b, strict 4.36.0-rc2 PASS, 17 standard-only axiom reports. Literal column sets, arbitrary-order erosion induction, critical/high bands, and final polynomial identity are checked under the explicitly stated jet-model and point-count assumptions discharged in the analytic proof.

A45 additionally proves **every kP's interior series alone has no coefficientwise nonnegative numerator over any polynomial denominator**. Its exact reduced interior denominator is (1-t)(1-t q^(6k))(1-t^(2/g) q^(13k/g)); writing Z=t q^(6k), the top weighted face of its numerator is Z^(2/g)(1-Z)q^(k/g-1). The actual pole and root-of-unity projector arguments prove this for all k, not just sampled dilations. [Proof](im-results/face-elementary-agent45.md), blob 344a207670676c639b42d07a95befadc8e0da7b9, Section B. This is stronger than the k=1 common-denominator obstruction; no separate count of ambiguous clause (ii). Independent review pending.

## Cavey's explicit elementary-proof question

Cavey, [arXiv:2508.19176](https://arxiv.org/abs/2508.19176), p.3, after identifying the specific Example 4.1 triangle P_C=conv((0,0),(7,56),(-45,30)), explicitly asks for an elementary proof that its harmonic algebra is not finitely generated; the published proof uses toric geometric results of González–Karu. A45's [complete elementary proof](im-results/face-elementary-agent45.md), exact blob 344a207670676c639b42d07a95befadc8e0da7b9, Section A, proves the literal harmonic algebra equals the algebra of Laurent homogeneous initial forms by an elementary perfect-pairing argument. All near-width jets up to 52m−2 exist via a direct column-count inequality, while every form of degree >=52m vanishes on v=0 (three singleton columns). The image under v=0 therefore contains (m,52m−2) for every m but no d/m>=52. The finite-generator bidegree inequality excludes a finite generating set. This also applies with slope 6 to the smaller triangle. No toric geometry or computer-assisted enumeration is needed. [Lean universal finite-support sign and generator-slope lemmas](im-results/EhrhartFace45.lean.gz.b64), decoded blob 4ce37f155011f8fd19e7af905a7f02b1a5ec967c, four strict standard-only axiom reports. Analytic harmonic identification and interpolation in proof. [Separate candidate record](../../results/records/reiner-rhoades-graded-ehrhart-reciprocity-cavey-elementary.md): only the explicit requested elementary proof is a distinct possible original result; Cavey's already established non-finite-generation conclusion is not recounted. Two independent mathematical/source reviews and Director scope decision pending.
