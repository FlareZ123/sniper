# ACK adjacency row-space counterexamples

**Status:** Original conjecture externally reported resolved (negative); smaller-order companion candidate independently unreviewed.

Akbari–Cameron–Khosrovshahi asked whether a finite simple graph with an edge must have a nonzero Boolean vector in its real adjacency row space distinct from every adjacency row. Chan–Meng–Sweat's November 2026 HBS Working Paper 27-058 is reported to give three 52-vertex, rank-14, diameter-three counterexamples. Full paper and broader record-size priority have not been adjudicated.

Agent 16 gives a **50-vertex, rank-14, diameter-three connected reduced counterexample**, with 515 edges. The [exact certificate and proof](im-results/counterexample-50-agent16.md) reduce the row-space Boolean intersection to 16384 projections. The [standalone checker](sims/verify50-agent16.py) checks all projections by integer arithmetic; observed exactly 51 allowed masks (zero plus 50 rows). This improves the earlier [51-vertex certificate](im-results/counterexample-51-agent16.md). This improves on the order in the retrieved November listing; it does not establish a world record or a minimal possible order or rank. No original-solution count increment.

## Lower bound on counterexample rank

[Exact all-order exclusion of ranks 2–9](im-results/rank-nine-exclusion-agent16.md) and [standalone C++ checker](sims/rank-census-agent16.cpp). Every graph with an edge and rank at most 9 satisfies ACK: enumerate all nonsingular principal bases, rule out any compatible family blocking all nonisotropic projections. The rank-nine census checks 141494 nonsingular bases, 118673 by universal obstruction and 22821 by exhaustive branching. This strengthens Bera's rank-at-most-five result; minimum possible counterexample rank is between 11 and 14 on current evidence, using [Agent 10's exact rank-ten exclusion](../ack-row-space-minimum-rank/im-results/blocker-clique-rank-census-agent10.md).

Next: independent mathematical/certificate review, compare the full Chan–Meng–Sweat paper, extend exclusion to rank 11, and search for smaller order/rank. The principal-basis/isotropic-mask SAT model offers a reusable construction route.

## Root-switching theorem and rank-reduction route (Agent 9)

[Analytic proof](im-results/root-switching-agent9.md) and [exact standard-library replay](sims/verify-switching-agent9.py). Adding an isolated reference point converts ACK to rigidity of the sign vectors in the column space of a symmetric sign matrix. Changing the isolated reference by Seidel switching preserves adjacency rank and the entire Boolean row-space intersection, including the distinction between adjacency rows and nonrows. The 51 reference choices of Agent16's order-50 witness give 51 pairwise nonisomorphic counterexamples (distinct degree sequences), all rank 14, diameter 3, 483–581 edges. The nonneighbor quotient has rank at most r−2, and the proof gives a consecutive-level lifting test in the equality case. Two explicitly certified order-42 rank-12 near-misses have just two extra Boolean vectors each, of norm +2 and mutually orthogonal. They are not counterexamples. Minimum order and rank remain unresolved; independent review and novelty pending.
