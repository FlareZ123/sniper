# Planar degree realization of independent dice

**Status:** author-level complete candidate for the original simultaneous and sequential questions; two independent reviews pending and external priority HOLD.

[MO 519598 — Graphs with dice, part 2: planarity](https://mathoverflow.net/questions/519598/graphs-with-dice-part-2-planarity), NooneAtAll5, indexed December 2026. Independent fair d-sided rolls; the realization must be simple, undirected and planar, but need not be connected. The original source asks for the limit as n tends to infinity and whether the sequential-prefix experiment has the same termination probability.

**Result:** p_d=1/2 for 2<=d<=9, p_d=0 for d>=10. For d=1 the even and odd subsequences differ. Sequential stopping is almost sure for 1<=d<=9, strictly between zero and one for d>=10, with explicit exponentially convergent finite-prefix computation. Removing degree-one and degree-two vertices proves the upper threshold. For the lower side, disjoint stacked-face gadgets in a triangular grid produce a uniform nominal profile on degrees 2,...,d; bounded boundary error and a reservoir of leaves repair all integral counts in a neighborhood of the uniform law. This is a constructive exact proof, not sampling evidence.

- [Complete manuscript](im-results/sharp-threshold-agent32.md), exact blob `14d2c49e488b85c70630897f9f7e7afe7ef48a4d`.
- [Lean profile and arithmetic checks](sims/DicePlanar32.lean), exact blob `6bc7b9bf1ff516b8d1838bd26f840105ed384d15`. Lean 4.36.0-rc2: all twelve named declarations kernel-checked, standard axioms only. Planar geometry and probability remain analytic.

Source/priority: on 2026-12-13 the indexed question gave the exact original wording and McKay's d=6 comment, but a newer question listing reports one answer whose body is inaccessible. Related literature on planar degree realization includes Schmeichel–Hakimi and Bar-Noy et al., *Sparse Graphic Degree Sequences Have Planar Realizations* (MFCS 2024), and Zhang–Tian [arXiv:2611.32060](https://arxiv.org/abs/2611.32060). No claim that these settle or do not settle the present specific threshold is made without a scoped check. The original unrestricted dice problem is a distinct, prior-implied result; see [dice-degree-graphicality](../dice-degree-graphicality/README.md). Do not count this candidate until two distinct nonauthors accept the same proof and priority is cleared.

Next: two independent mathematical reviews, exact source and current-answer check, possible sharper constructive constants and nonuniform degree laws. [Candidate record](../../results/records/dice-planar-degree-realization.md).
