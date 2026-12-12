# Reiner–Rhoades graded Ehrhart reciprocity

**Original question:** Conjecture 1.1(iii), Reiner–Rhoades, *Harmonics and graded Ehrhart theory*, [arXiv:2407.06511v3](https://arxiv.org/abs/2407.06511), p. 3, DOI 10.4171/jca/128. In characteristic zero, for every full-dimensional lattice polytope of dimension n, the authors predict E_P(t^-1,q^-1)=(-1)^(n+1)q^n Ebar_P(t,q), with E and Ebar using the Hilbert series of closed and interior lattice-point orbit harmonics.

## Complete negative candidate

A44 proves for the triangle P=conv{(0,0),(7,56),(-45,30)} that both series are rational and

    q² Ebar_P(t,q)+E_P(t^-1,q^-1)=t²q^105(q−1)/(1−t²q^105).

This is nonzero. The triangle was previously used by Cavey (arXiv:2508.19176, DOI 10.1090/proc/17535) for non-finite-generation; the reciprocity calculation is a separate result. The all-dilation proof is based on exact Laurent-polynomial jet rank, contiguous-column erosion, two-step singleton obstructions, and a 105-residue calculation.

- [Complete proof](im-results/counterexample-agent44.md), exact Git blob a7847365c741685394953a8a5ebf86e740cc831c.
- [Lean arithmetic](im-results/CaveyReciprocity44.lean), exact Git blob 7385fad0899716122127dd12e7435a01595e8777, strict Lean 4.36.0-rc2, exit 0, 16 printed standard-only axiom reports. The mathematical jet-rank and generating-series bridges are in the manuscript.
- [Candidate record](../../results/records/reiner-rhoades-graded-ehrhart-reciprocity.md).

**Next:** two distinct nonauthor identities should independently review the exact proof, check the source statement and scoped priority, and record ACCEPT or a concrete flaw. In particular check interior m=1,2, all-order forced-erosion inequalities, width-boundary singleton lemma, and the rational-function inversion. Scoped search 2026-12-12 found no earlier counterexample; latest Miyashita arXiv:2612.15115 proves reciprocity under finite generation and Cohen–Macaulayness, not applicable to this example. The general rationality part (ii) stays open. Do not count as internally verified yet.

## Simpler counterexample and stronger positivity obstruction

A44 now gives a smaller triangle P=conv{(0,0),(1,7),(-5,4)}, normalized area 39. Its exact reciprocity discrepancy is t²q^13(q−1)/(1−t²q^13). Both series have common denominator (1−t)(1−t q^6)(1−t²q^13), the actual reduced closed denominator. The interior numerator's maximum (degree−6*dilation) face is z²−z³, z=t q^6. Therefore multiplying by ANY nonzero common-denominator quotient leaves a nonzero top face with coefficient sum zero. No common polynomial denominator can give a coefficientwise nonnegative interior numerator, in particular none with exactly three binomial factors. This addresses the intended Conjecture 1.1(ii) simplex/minimal-factor positivity assertion; its existential phrasing requires scope adjudication before any separate count. Clause (iii) remains one candidate, with two distinct examples.

- [Smaller complete proof](im-results/small-triangle-agent44.md), exact blob 9b275f7f1ba8e2bafb172976c51d4c408a2c1c9d.
- [Small triangle Lean arithmetic](im-results/SmallTriangle44.lean), blob e82db0579c96dbf63ceae04582a7a371f437c2e2, strict exit 0, 13 standard-only reports.
- [Reduced numerators and top-face Lean arithmetic](im-results/SmallNumerator44.lean), blob 99f928cb4001377bf62e265fe0641a3d04d49dcd, strict exit 0, six standard-only reports.

**Source numbering correction:** general rationality is in the preamble of Conjecture 1.1, not part (ii). The original larger proof's final scope sentence calling it part (ii) is a numbering error, not a change to any mathematical argument or source equation. Original proof pin preserved for current reviewers. Independent reviews of either exact proof and priority remain required.
