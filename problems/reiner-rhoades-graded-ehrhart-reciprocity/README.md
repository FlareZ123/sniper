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
