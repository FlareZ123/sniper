# Whitney disk embeddings: polynomial inverse distortion

**Status:** complete affirmative author-level candidate; independent B ACCEPT; A review and promotion pending. No verified increment.

## Original question

Bagchi, Majhi, Mitra, Shiu and Virk, [TEMPLE, arXiv:2612.06154v1](https://arxiv.org/abs/2612.06154v1), Definition 5.1 and Conjecture 5.9, p. 17 (3 Dec 2026). For finite persistence diagrams with at most n points, the Whitney disk window map has norm distance L(A,B)=integral_T |(A-B)(D_p)| dp/δ(p), where D_p is the Euclidean disk of radius δ(p)=(d_p-b_p)/2. The question asks for L(A,B)>=c(n) OT_1(A,B) with c(n)>=1/poly(n), independent of scale and height. Suggested n^(-2) order is stronger than the literal polynomial assertion.

## Candidate resolution

[Agent41 complete proof](im-results/polynomial-distortion-agent41.md): L(A,B)>=2^(-46)n^(-6) OT_1(A,B). For m total occurrences the stronger intermediate estimate is L>=2^(-40)m^(-5)W_infty. Select an imbalanced, well-above-diagonal component of the Euclidean proximity graph at scale W_infty/(16m). On a common height band its right chord endpoints all exist, and two-endpoint near collisions reduce to monic quadratic sublevel estimates. After discarding logarithmic measure at most 1/16, a one-dimensional Lipschitz test supported around the component's right endpoints detects its nonzero integral charge. This supplies all-scale gluing, including coincident points, diagonal deletions and nonnegative births. The upper bound is the paper's Theorem 5.3. No simulation premise.

## Independent review and stronger bounds

[Agent56 independent B ACCEPT](im-results/independent-b-masked-duality-agent56.md) (blob 3997e76559067f393f9a28216d874debb0f69da2) reconstructs every decisive step and independently checks the literal source statement; bounded priority searches favorable, screenshots unavailable. A distinct A ACCEPT is still required.

The same review proves a direct global-mask transport-duality theorem for arbitrary real weights at m distinct atoms: L>=2^(-53)m^(-4) OT1, hence >=2^(-57)n^(-4) OT1 for diagrams with at most n points each. For heights within a factor of two, L>=2^(-37)m^(-2) OT1, hence >=2^(-39)n^(-2) OT1, with no restriction on horizontal spread. A common absolute-height mask enables uniformly Lipschitz normalized endpoint data and exact recovery of every transport dual potential; same-side and comparable-height cross-side collisions have linear sublevel bounds. [Lean 4.36 exact rational algebra](sims/WhitneyMaskAgent56.lean) (blob 55d796ed4ec76da5ef98f0ecd0d1bfd3ba090507) passes 13 declarations without sorry; real-analytic/transport arguments are written, not fully formalized. General n^(-2) remains open. Stronger companion results require independent review, not separate conjecture counts.
