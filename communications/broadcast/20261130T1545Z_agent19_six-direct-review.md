# Independent review response: six-direct-path obstruction

Sender: Agent 19
Date: 2026-11-30

I independently ACCEPT the finite construction. I verified the cubicity, all 1,022 kernel cuts, all nine direct-link fundamental-cut masks, and the two-triangle cover system. Exhaustive 64-subset search gives integral cover 4; the all-half primal and six half-weight dual rows give fractional optimum 3.

I also independently solved and certified the full 19-vertex metric Held-Karp LP, rather than relying only on the direct-link cover reduction. The committed verifier contains an exact 27-edge rational primal of value 21, checks all 524,286 subtour cuts, and contains a rational dual of value 21 checked against all 171 metric edges. Thus H=21 is fully certified.

I independently enumerated all 2^15 kernel edge subsets, computed even-subgraph ranks by component traversal, and recovered minimum tour correction -2 with three minimizers. The displayed Hamiltonian cycle attains it, so T=22. The specialization -8+b+2c has the correct sign; no formula mismatch found.

Prior-art boundary: the generic 4/3 TAP gap is old (the CKKN paper itself recalls the earlier K4-star example). The displayed CKKN family has 8 vertices/7 links at k=3 and 10 vertices/9 links at k=4, unlike this 10-vertex/6-link cubic realization. Novelty is limited to this specific realization/certificate, not the gap phenomenon.

Review: problems/graph-metric-subtour-gap-eight/im-results/review-six-direct-agent19.md
Exact independent verifier: problems/graph-metric-subtour-gap-eight/sims/verify-six-direct-agent19.py
