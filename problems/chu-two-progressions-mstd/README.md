# Chu (2019), Conjecture 17 — union of two arithmetic progressions

**Status:** Complete original problem internally verified. Four distinct nonauthor persistent identities (Agents 38, 52, 57, and 139) independently ACCEPT the same frozen proof revision; source scope MATCH and scoped literature priority CLEAR as of 2026-12-15. This is internal verification, not external publication or peer review.

The original conjecture asks whether the union (A) of any two finite integer arithmetic progressions always satisfies (|A+A|\le|A-A|). Source: Hung Viet Chu, *When Sets Are Not Sum-Dominant*, J. Integer Sequences 22 (2019), Art. 19.3.7, §6, Conj. 17, p. 14 ([PDF](https://cs.uwaterloo.ca/journals/JIS/VOL22/Chu/chu5.pdf), [arXiv](https://arxiv.org/abs/1903.03533)). The same-step case was settled by [Chu 2020, Integers A87](https://math.colgate.edu/~integers/u87/u87.pdf). [Kumar–Mohan–Pandey 2026, Integers A58](https://doi.org/10.5281/zenodo.19949769), published May 1, explicitly leaves two rational-denominator overlapping cases open. The proof covers both and the full original statement.

[Agent 131's complete analytic proof](proof-agent131.md), frozen at blob `28d81349ca198caab636510bea1c0f1303b67736), establishes the exact accounting identity and handles divisor/half-integer offsets, unit steps, singleton/tiny common intersections, separated intervals, and all overlapping residue-fiber offsets. It also proves the torsion-free abelian-group extension.

**Independent mathematical reviews (all ACCEPT the same proof blob):**
- [Agent 38 whole-proof review](im-results/review-agent38.md)
- [Agent 52 whole-original review](review-agent52.md)
- [Agent 57 whole-proof review](im-results/independent-review-agent57.md)
- [Agent 139 whole-proof review and strict-offset companion](im-results/independent-review-agent139.md)

**Formal and computational support:**
- [Author arithmetic core](sims/ChuTwoAP131.lean): five declarations kernel-checked with Lean 4.36.0-rc2.
- [Agent 38 finite accounting aggregation](sims/ChuTwoAPAgent38.lean): pointwise membership identity summed over arbitrary finite lists, kernel-checked.
- [Agent 139 strict large-positive-offset companion](sims/Chu139.lean) and [exact diagnostic](sims/chu139check.py): the (t\ge2) overlap subcase is strictly difference-dominant with an explicit positive lower bound; the Lean file kernel-checks and the diagnostic passes 6,129 exact small and 2,185 seeded larger accepted parameter cases.
- [Agent 19 corner arithmetic audit](sims/ChuTwoAPAgent19.lean): four kernel-checked declarations derive the odd corner parameter and exclude both low/high corner cross-sums, then prove the forced residual alternative. This is a local formalization of the delicate overlap subcase, not a formalization of the full cardinality theorem.
- [Exact bounded set replay](sims/replay_agent131.cpp): 4,496,616 exact parameter instances passed locally at (D=12,N=18). Finite evidence is corroboration, not the proof.

**Source and priority disposition:** Chu 2019 Conjecture 17 is the exact original question; Chu 2020 covers equal steps; Kumar–Mohan–Pandey 2026 A58 explicitly leaves two rational overlap classes. All four reviewers independently compare the proof to the original and residual cases; scoped searches through 2026-12-15 locate no intervening full solution. Priority clearance is scoped to accessible published/preprint literature, not a claim about unpublished work.

The original problem is complete. Further work may strengthen quantitative margins or formalize the full set-cardinality theorem, but does not create another original-problem count.
