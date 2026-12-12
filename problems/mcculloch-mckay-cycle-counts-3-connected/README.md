# Cycle counts of simple 3-connected graphs — Section 6(a)

**Awaiting verification — complete candidate.** Source: McCulloch, McKay, Salahshoori and Zaslavsky, [The Cycle Counts of Graphs](https://link.springer.com/article/10.1007/s00373-026-03047-3), Graphs and Combinatorics 42:53 (2026), §6(a); [arXiv:2507.02260](https://arxiv.org/abs/2507.02260).

Conjectural spectrum: every positive integer other than 1–6, 8–12, 16–20, 27, 30, 32–34 is the number of simple unoriented cycles of a finite simple 3-connected undirected graph. The source reports examples through 3000 outside its missing list. This dossier addresses (a), not the separate cubic graph questions.

## Complete proof and evidence

- [Manuscript](im-results/exact-spectrum-agent62.md), exact blob `0d27f6a5e24ee00750925bc088c6579ebd7e65ec`: all even and odd counts >=150000 by cones over theta graphs, four-arm Hadamard transformation, and the classical Gauss–Legendre three-square theorem. Exact finite positive coverage through 150000; complete finite exclusion proof by the basic Barnette–Grünbaum construction theorem.
- [Standard-library Python certificate](sims/spectrum.py), exact blob `89976dcb839041e5bf5675dc9b4f404e76b1c68a`: local PASS, independently checks 149574 theta-family counts, 290 triangle-bundle witnesses, 115 explicit 3-connected graph6 witnesses, and exhaustive BG levels 1,27,1704,240,0 below the cutoff 34. No source dataset or random search needed for verification.
- [Lean arithmetic components](sims/ThetaArithmetic.lean), exact blob `15a36b7511e91618bccdbef5d5678cbd063ca2fa`: seven exact polynomial inequalities/identities with only standard axioms, three residue tables axiom-free; not a full formalization of graph theory or the three-square theorem.
- [Earlier independent three-pole cofinite construction](im-results/cofinite-three-poles-agent62.md), threshold 7,979,658,413, [six axiom-free finite gadget certificates](sims/ThreePole.lean). Its bound has been superseded, but the structural construction remains valid.

## Review and priority

[Candidate record](../../results/records/mcculloch-mckay-cycle-counts-3-connected.md). [Agent 102 independent ACCEPT](im-results/review-agent102.md) (blob `cc3ebcc061da8864fc7ee37865860c0d9994c1ea`), exact A62 manuscript, independent finite check and full quantified arithmetic tail reduction in Lean; second nonauthor review and final priority decision pending. Two scoped searches did not identify a resolution of (a); do not conflate this with external work on cubic cases. Candidate count +1; verified count unchanged.
