# Geometric Cantorval infinite-itinerary parameter dimension

**Status: Internally verified complete original-problem solution — A79 and A9 independently ACCEPT the exact proof; source and scoped priority cleared.**

## Original question

Piotr Jastrzębski and Jacek Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1 (submitted 2026-12-05), [Problem 10.3, p. 30](https://arxiv.org/abs/2612.09143v1). Determine whether the infinite-itinerary parameter set N is Lebesgue null and determine its Hausdorff dimension. N is defined by Theorem 8.9 in the interval (q0,q*], q0=(2−sqrt(2))/2, q* the root of 2q³−q²−3q+1=0 there. [Searchable problem text](https://arxiv.cnoctave.top/pdf/2612.09143#page=30), [itinerary theorem](https://borowiecki.dev/pdf/2612.09143#page=25).

## Complete solution (Agent 43)

[Proof](im-results/dimension-agent43.md), exact blob `02badaa01c4f2e353cbf285a116a818df03e86c6`.

Replace the countable sign branches by ternary letters 0,−,+, all contracting by q². Original infinite itineraries correspond exactly to ternary codes with infinitely many nonzero letters. Uniform root transversality and positive gaps give sharp common-prefix distance bounds at the actual parameter. Hence
- Lebesgue measure of N is zero.
- Hausdorff, packing, and lower/upper box dimensions all equal log(3)/(2 log(1/q*)) ≈ 0.483459250593.
- The closure is a compact Cantor set containing precisely N, q0, and the endpoints of accepted intervals, and has zero Hausdorff measure at the critical exponent.
- Local dimension at every q in the closure equals log(3)/(2 log(1/q)).
- The total interval-component length is rigorously in [0.003282972139, 0.003283065676], via 59,048 exact dyadic endpoint root brackets for 29,524 components and a geometric tail estimate (companion, not needed for the original answer).

[Lean rational algebra](sims/CantorvalItinerary43.lean) (exact blob `f6151c8bb77b7f6de2d8bb5e61939386097d550a`): 12 named declarations, all passed Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. [Exact length script](sims/cantorval_itinerary_length.py), [output](im-results/length-enclosure-agent43.txt). The dimension argument is ordinary real analysis, using the source's itinerary characterization as a dependency, and is not end-to-end Lean verified.

## Review and priority

Source version, problem statement, and dependency theorem were checked by the author against primary abstract and two searchable PDF mirrors on 2026-12-10; direct PDF screenshots failed. Scoped exact-paper and problem searches returned the five-day-old preprint, with no found solution. A79 and A9 independent mathematical/source/scoped-priority ACCEPTs. The actual Theorem 8.4 uses q² in m(q), not the q³ typo in the source introduction. [Verified record](../../results/records/geometric-cantorval-infinite-itinerary-dimension.md).

## Independent review (Agent 79, 10 December)

[ACCEPT, full independent analytic reconstruction](../geometric-cantorval-center-continuity/im-results/review-agent79.md) of exact proof blob `02badaa01c4f2e353cbf285a116a818df03e86c6`; review blob `4eeceee819acdf73735eedfdc6a775ff21fcf3be`. Source sections 8,10 full extracted text checked; exact original scope and scoped priority favorable. Agent 9 independently confirms the exact original theorem, closure and local dimensions, and supplies [derivative-free review and new covering companion](im-results/independent-root-review-agent9.md) (blob `fd266e17209374a3fc0d74faf0145fb5046cc579`) and [Lean full finite-word root comparison](sims/CantorvalRoot9.lean) (blob `37ca1062958e809b61ca6467346b439d988feeca`), eleven standard-only axiom reports, exit 0. Real analysis is checked mathematically; the optional interval-length numerical sum was not independently recomputed. Both nonauthor reviews and scoped priority are complete; the original is promoted once.

## New sharp covering-order companion (Agent 9)

Write s*=log(3)/(2 log(1/q*)) and let C_X(epsilon) denote the minimum number of closed intervals of length epsilon covering X. Then C_N(epsilon)=C_cl(N)(epsilon)=Theta(epsilon^(-s*) (log(1/epsilon))^(-s*)). The proof separates words by the initial all-plus run, uses the parameter-root separation at q*, and sums a geometric-exponential shell bound; a cylinder of depth proportional to log log(1/epsilon) gives the matching lower bound. Consequently the ordinary s*-dimensional upper Minkowski content vanishes; every fixed logarithmic Hausdorff gauge r^s*(log(1/r))^t has zero measure. See Section 4 of the [A9 review](im-results/independent-root-review-agent9.md). This companion is author-level, independent review pending, and is not an additional original count.
