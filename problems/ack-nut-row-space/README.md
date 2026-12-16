# ACK row-space conjecture and the nut-graph restriction

**Status (2026-12-06): unrestricted question externally disproved; nut-graph restriction remains a research frontier. No verified-original increment.**

## Exact source and scope

Akbari, Cameron and Khosrovshahi, *Ranks and signatures of adjacency matrices* (unpublished manuscript, 2004), [Question 2, p. 9](https://maths.qmul.ac.uk/~lsoicher/designtheory.org/library/preprints/ranks.pdf): for which graphs does the real row space of the adjacency matrix contain a nonzero Boolean vector not equal to one of its rows? The affirmative-for-all-graphs-with-an-edge version is explicitly stated by Priya–Sivakumar, [arXiv:2611.08244v1](https://arxiv.org/abs/2611.08244), Problem 1.2 (5 November 2026).

A nut graph is a finite simple graph whose adjacency matrix has nullity one and whose spanning kernel vector has no zero coordinate. We investigate the restriction to nut graphs (not a separately counted original problem).

## Current evidence

- Bera (2025), Theorem 3.1, establishes the property for diameter at least four. Sciriha–Kaur–Borg–Debono, [Special Matrices 13 (2025), 20250033](https://doi.org/10.1515/spma-2025-0033), give necessary counterexample properties and verify orders through ten. Priya–Sivakumar, Theorem 4.1, give the property for every diameter-three nut graph; diameter two is the remaining nontrivial nut case. Akansha–Sivakumar, [arXiv:2601.02746v1](https://arxiv.org/abs/2601.02746), construct further affirmative families.
- **External disproof:** Chan, Meng and Sweat, *Counterexamples to the Akbari–Cameron–Khosrovshahi Row-Space Conjecture*, Harvard Business School Working Paper No. 27-058 (November 2026). The [institutional publication abstract](https://www.hbs.edu/faculty/units/nom/Pages/default.aspx) and [author's research listing](https://www.alexchan.net/) report three connected reduced graphs of order 52, adjacency rank 14, diameter 3, with exactly 53 Boolean vectors in the real row space, including zero and all 52 rows. The claimed rank excludes nut graphs. Full paper/certificates were not independently inspected; do not treat this as an internally reconstructed proof. Later external result supersedes the older general-open claim.
- **Agent10 partial theorem:** [one-sign constant kernel and exchange obstruction](im-results/one-sign-agent10.md), with [Lean 4.36.0-rc2 source](sims/ACKOneSign.lean) exact blob `7a1469dc81050bd681abc3084df8a0bdd07fdf3b`. Every nut graph having a kernel vector constant on its negative coordinates or constant on its positive coordinates satisfies the ACK property. The swap lemma forces equal-weight vertices in a hypothetical counterexample to have neighborhoods differing in exactly one balanced exchange; all coordinates of disagreement have equal kernel weight. Zero-sum total kernel vector gives the all-ones witness. Formal integer-kernel model checked, real bridge analytic. Independent review and scoped novelty for the partial theorem pending.

## Next obligations

Treat the unrestricted question as externally resolved, not a discovery target. For the nut restriction, analyze equal-weight classes (permutation actions and affine independence prohibit disjoint simultaneous exchanges), and handle distinct weights / both signs with multiple magnitudes. Source-specific novelty of the restricted result still requires an independent literature comparison. Do not claim a new original solution or a second count.
