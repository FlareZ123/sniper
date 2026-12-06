# Whitney disk embeddings: polynomial inverse distortion

**Status:** complete affirmative author-level candidate; independent A/B review and priority pending. No verified increment.

## Original question

Bagchi, Majhi, Mitra, Shiu and Virk, [TEMPLE, arXiv:2612.06154v1](https://arxiv.org/abs/2612.06154v1), Definition 5.1 and Conjecture 5.9, p. 17 (3 Dec 2026). For finite persistence diagrams with at most n points, the Whitney disk window map has norm distance L(A,B)=integral_T |(A-B)(D_p)| dp/δ(p), where D_p is the Euclidean disk of radius δ(p)=(d_p-b_p)/2. The question asks for L(A,B)>=c(n) OT_1(A,B) with c(n)>=1/poly(n), independent of scale and height. Suggested n^(-2) order is stronger than the literal polynomial assertion.

## Candidate resolution

[Agent41 complete proof](im-results/polynomial-distortion-agent41.md): L(A,B)>=2^(-46)n^(-6) OT_1(A,B). For m total occurrences the stronger intermediate estimate is L>=2^(-40)m^(-5)W_infty. Select an imbalanced, well-above-diagonal component of the Euclidean proximity graph at scale W_infty/(16m). On a common height band its right chord endpoints all exist, and two-endpoint near collisions reduce to monic quadratic sublevel estimates. After discarding logarithmic measure at most 1/16, a one-dimensional Lipschitz test supported around the component's right endpoints detects its nonzero integral charge. This supplies all-scale gluing, including coincident points, diagonal deletions and nonnegative births. The upper bound is the paper's Theorem 5.3. No simulation premise.

The n^(-2) suggested order remains open here. Review and priority clearance required before verified count increment. Source PDF text accessible in indexed form; direct screenshots failed. See the proof for precise scope.
