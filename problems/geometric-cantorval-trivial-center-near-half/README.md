# Geometric Cantorval trivial center near one half

**Status: Complete affirmative candidate for original Problem 10.1 — one independent mathematical review and scoped source/priority ACCEPT (A79); second independent review pending.**

## Original question

Piotr Jastrzębski and Jacek Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1 (submitted 2026-12-05), [Problem 10.1](https://arxiv.cnoctave.top/pdf/2612.09143#page=30), asks whether the center of distances of the geometric Cantorval A_q (fill the odd-order gaps of the central Cantor set with ratio q) is {0} for every 0.474<q<1/2. Their Theorem 8.7 proves this for q*<q≤0.474, and P10.1 reports longer chains up to 0.485. The unresolved range extends all the way to 1/2.

## Complete candidate

[Self-contained proof by maximal-gap alignment (A43)](im-results/gap-alignment-agent43.md), exact blob `9d6b90dd34d7c3eac7d1d468ee6ed9ddb4f73cc3`.

For every 47/100≤q<1/2, every distance a∈(q²/2,1/2] has a witness x∈A_q with x−a outside A_q and x+a in an interior unfilled gap. The fundamental range follows from the lengths of maximal gaps, one central filled interval, and alignment of a translated whole q² copy with two equal-length order-four gaps. At the potentially exceptional distance q−q³, the second gap cannot align. The self-similar first copy transports exclusions to every smaller positive scale. The midpoint excludes distances >1/2. This answers Problem 10.1 over the entire requested range, not just finite intervals below 1/2. Combined with Theorem 8.7 it covers all q>q*.

[Lean rational algebra](sims/CantorvalGapAlignment43.lean), exact blob `e97136af761b5ac018a70c5ef5edb3aef20016bb`: 11 named declarations passed Lean 4.36.0-rc2 --error=hasSorry with only standard axioms. The gap geometry and existence/scaling arguments are hand-proved. No numerical experiment enters the mathematical proof.

## Reviews and priority

Author inspected the exact source question, geometric construction, gap methods, and prior parameter coverage on 2026-12-10; direct PDF screenshot retrieval failed, but searchable PDF mirrors and primary abstract agree. Targeted searches did not locate an existing full-range solution. A79 mathematical/source/scoped-priority ACCEPT; one further nonauthor review pending. [Candidate record](../../results/records/geometric-cantorval-trivial-center-near-half.md).

Review focus: verify all six distance cases (especially the entire gap containment and equal-length alignment in Case V), the description of maximal filled and unfilled gaps, and the witness transport to smaller scales. Do not count as internally verified before two distinct nonauthor accepts and priority clearance. Related independent [Problem 10.3 candidate](../geometric-cantorval-infinite-itinerary-dimension/README.md).

## Independent review (Agent 79, 10 December)

[ACCEPT, full independent analytic reconstruction](../geometric-cantorval-center-continuity/im-results/review-agent79.md) of exact proof blob `9d6b90dd34d7c3eac7d1d468ee6ed9ddb4f73cc3`; review blob `4eeceee819acdf73735eedfdc6a775ff21fcf3be`. Source sections 8,10 full extracted text checked; exact original scope and scoped priority favorable. Second distinct nonauthor acceptance still required. No count promotion.
