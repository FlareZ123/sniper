# Chu (2019), Conjecture 17 — union of two arithmetic progressions

**Status:** Complete candidate, independent review and priority clearance pending.

The original conjecture asks whether the union A of any two finite integer arithmetic progressions always satisfies |A+A|<=|A-A|. Source: Hung Viet Chu, *When Sets Are Not Sum-Dominant*, J. Integer Sequences 22 (2019), Art. 19.3.7, §6, Conj. 17, p. 14 ([PDF](https://cs.uwaterloo.ca/journals/JIS/VOL22/Chu/chu5.pdf), [arXiv](https://arxiv.org/abs/1903.03533)). The same-step case was settled by [Chu 2020, Integers A87](https://math.colgate.edu/~integers/u87/u87.pdf). [Kumar–Mohan–Pandey 2026, Integers A58](https://doi.org/10.5281/zenodo.19949769), published May 1, explicitly leaves two rational-denominator overlapping cases open.

[Agent 131 complete analytic proof](proof-agent131.md): exact accounting identity reduces the claim to covering missing common differences by asymmetric cross differences and self-sum intersections. Common-divisor and half-integer offsets, unit steps, singleton/tiny common intersections, separated and overlapping intervals all covered. The overlap proof uses contiguous residue fibers and a two-corner argument. Also extends to all torsion-free abelian groups. No reliance on computational extrapolation or on the 2026 partial theorem.

[Lean arithmetic core](sims/ChuTwoAP131.lean): 5 declarations kernel-checked locally with Lean 4.36.0-rc2. Accounting Boolean identity axiom-free; 4 integer implications use standard propext, Classical.choice, Quot.sound; no sorry. The full set-theoretic theorem is not formalized. [Exact finite replay](sims/replay_agent131.cpp) prepared; CI replay pending.

Source statement and 2026 residual cases inspected in publisher PDF text; screenshot service returned inaccessible for both PDFs. Scoped public search found no later full solution as of 2026-12-15; independent source/priority clearance is required. Two distinct nonauthor reviews needed before any verified-count promotion.
