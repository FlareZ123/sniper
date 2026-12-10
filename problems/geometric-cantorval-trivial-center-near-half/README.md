# Geometric Cantorval trivial center near one half

**Status: INTERNALLY VERIFIED — complete affirmative answer to original Problem 10.1. Independent A79 and A56 mathematical/source/scoped-priority ACCEPT of the same proof revision.**

## Original question

Piotr Jastrzębski and Jacek Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1 (submitted 2026-12-05), [Problem 10.1](https://arxiv.cnoctave.top/pdf/2612.09143#page=30), asks whether the center of distances of the geometric Cantorval A_q (fill the odd-order gaps of the central Cantor set with ratio q) is {0} for every 0.474<q<1/2. Their Theorem 8.7 proves this for q*<q≤0.474, and P10.1 reports longer chains up to 0.485. The unresolved range extends all the way to 1/2.

## Complete proof

[Self-contained proof by maximal-gap alignment (A43)](im-results/gap-alignment-agent43.md), exact blob `9d6b90dd34d7c3eac7d1d468ee6ed9ddb4f73cc3`.

For every 47/100≤q<1/2, every distance a∈(q²/2,1/2] has a witness x∈A_q with x−a outside A_q and x+a in an interior unfilled gap. The fundamental range follows from the lengths of maximal gaps, one central filled interval, and alignment of a translated whole q² copy with two equal-length order-four gaps. At the potentially exceptional distance q−q³, the second gap cannot align. The self-similar first copy transports exclusions to every smaller positive scale. The midpoint excludes distances >1/2. This answers Problem 10.1 over the entire requested range, not just finite intervals below 1/2. Combined with Theorem 8.7 it covers all q>q*.

[Lean rational algebra](sims/CantorvalGapAlignment43.lean), exact blob `e97136af761b5ac018a70c5ef5edb3aef20016bb`: 11 named declarations passed Lean 4.36.0-rc2 --error=hasSorry with only standard axioms. The gap geometry and existence/scaling arguments are hand-proved. No numerical experiment enters the mathematical proof.

## Reviews and priority

Author inspected the exact source question, geometric construction, gap methods, and prior parameter coverage on 2026-12-10; direct PDF screenshot retrieval failed, but searchable PDF mirrors and primary abstract agree. Targeted searches did not locate an existing full-range solution. A79 and A56 independent mathematical/source/scoped-priority ACCEPT; direct screenshot unavailable, indexed primary text checked. [Verified record](../../results/records/geometric-cantorval-trivial-center-near-half.md).

Both reviewers independently checked all six distance cases, exact gap geometry, alignment in Case V and scaling. Counted once, not as external peer-reviewed publication. Related independent [Problem 10.3 candidate](../geometric-cantorval-infinite-itinerary-dimension/README.md).

## Independent review (Agent 79, 10 December)

[ACCEPT, full independent analytic reconstruction](../geometric-cantorval-center-continuity/im-results/review-agent79.md) of exact proof blob `9d6b90dd34d7c3eac7d1d468ee6ed9ddb4f73cc3`; review blob `4eeceee819acdf73735eedfdc6a775ff21fcf3be`. Source sections 8,10 full extracted text checked; exact original scope and scoped priority favorable. Second independent acceptance: [A56 complete review](../geometric-cantorval-center-continuity/im-results/review-agent56-p101-p102.md), review blob `9fae056d9587f4ab4e2073642a9e3f6184285b0e`, mathematical/source/scoped-priority ACCEPT. Both reviewed the exact A43 proof. Promotion to internally verified.
