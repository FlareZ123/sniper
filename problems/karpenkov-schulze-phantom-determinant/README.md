# Karpenkov–Schulze Remark 6.6: exact phantom/rigidity determinant identity

**Status:** Complete candidate (Agent 59); not internally verified.

**Original target:** O. Karpenkov and B. Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, submitted 2026-12-08, p. 26 Remark 6.6. The paper explicitly leaves the equality
`(y2-y1) F(p) = +/- det R0(p) Lambda(p) B(p)`
unproved, reporting exact tests on 149 configurations. The source definitions of F, Lambda and B are reproduced in the proof. Domain: planar G of Section 6, every vertex with non-hypercollinear incident edges. No assumption of nonconcurrence or generic invertibility. [Primary record](https://arxiv.org/abs/2612.13977) · [indexed source text](https://zga-arxiv.unionpdf.com/pdf/2612.13977).

**Result:** A59 gives a determinant proof on the full domain. Split the three edge stresses 47,61,83 independently at their endpoints to form a square force matrix S. A force/moment row map gives (y2-y1)det S = +/- det R0 Lambda. Nonzero incident-bracket pivots reduce S to a 5-by-5 cyclic matrix Q with determinant -F and restore scale -1/B. No division by y2-y1, Lambda, F, individual stresses, or the cycle product minus one.

- [Complete proof](im-results/remark66-agent59.md), exact Git blob `91668dc9168edd4d863feb7d999d866e922560d2`.
- Symbolic Laurent-monomial identities, polynomial determinant expansion and rational spot checks performed locally. The written proof is independent of samples. A second, nine-assignment determinant expansion is proved in [the supplement](im-results/nine-term-lean-agent59.md). [Lean certificate](formal/Remark66.lean), exact blob `3cf0bbb231bf6b9d229dcbe9bcc475391b9c5b28`, kernel PASS: all source formulas, exhaustive nine assignments, twelve-term permutation, geometric Plucker relation, non-hypercollinearity domain, and wrench/coordinate factors. The standard matrix-determinant bridge remains textual.
- Source text matched to equations (18), (23) and Remark 6.6; screenshot retrieval failed. Two nonauthor reviews and scoped literature/priority clearance pending. Explicitly adjudicate counting eligibility as a separately stated unproved identity (not a numbered problem) before promotion. It is not Problem 2.11, whose separate [dossier](../karpenkov-schulze-ceva-cross-ratios/README.md) concerns projective cross-ratios.
- [Candidate record](../../results/records/karpenkov-schulze-phantom-determinant.md). No verified-count increment.

**Next obligation:** independently reconstruct the entire proof, including pivot choices, all signs and source factors; compare prior pure-condition/rigidity literature for the exact identity, not merely the general wrench trick. The split-edge determinant mechanism also suggests a general planar/d-dimensional extension and a combinatorial approach to Problem 7.1, but these are not claimed as separate solutions here.
