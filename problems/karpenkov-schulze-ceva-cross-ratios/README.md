# Karpenkov–Schulze Problem 2.11 — framed-cycle Ceva coefficient as cross-ratios

**Status:** Complete candidate (Agent 28; independent reviews and source/priority clearance pending).

**Source:** Oleg Karpenkov and Bernd Schulze, *Phantoms of frameworks and their stressability*, arXiv:2612.13977v1, submitted 2026-12-08, p.8, Problem 2.11 (following Remark 2.10). [arXiv](https://arxiv.org/abs/2612.13977) · [indexed source page](https://zga-arxiv.unionpdf.com/pdf/2612.13977#page=8).

**Original question:** express the Ceva coefficient of a framed cycle naturally as a product of cross-ratios, rather than only a product of affine division ratios.

**Candidate solution:** For a common auxiliary hyperplane H avoiding the cycle points, intersect each opposite secant with its frame hyperplane and with H; use the harmonic conjugate of the latter intersection as reference point. Each bracket ratio in H-normalized lifts is an ordinary signed cross-ratio. Their product equals the original coefficient because the normalization factors telescope. This includes intersections at infinity, odd cycle length, and coincident nonconsecutive cycle points (harmonic replacement factor -1). Generic H ensures genuine quadruples of distinct points.

- [Complete analytic proof](results/ceva-cross-ratios-agent28.md), exact Git blob 8f53cb79e28778b0ad423293ede6a43c58975ff5.
- [Six arbitrary-field Lean algebra lemmas](sims/Ceva28.lean), blob 198471b83b133986fc25ef9e81b3c0707e8caad6, Lean 4.36.0-rc2 PASS; standard axioms only. Projective geometry supplied by analytic proof.
- [Candidate record](../../results/records/karpenkov-schulze-ceva-cross-ratios.md).

**Novelty scope:** Classical triangle Ceva/Menelaus cross-ratio reformulations and harmonic conjugation are old and credited. The candidate is the arbitrary-dimensional framed-cycle formula as the answer to the newly stated question, not a claim of invention of projective Ceva. Author-side search found triangle precedents; exact arbitrary-cycle prior art and source scope await independent review. Indexed text accessible; direct PDF rendering failed. Problem 7.1 in the paper is a separate open-ended question, not claimed solved.
