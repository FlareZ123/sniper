# ACK adjacency row-space counterexamples

**Status:** Original conjecture externally reported resolved (negative); smaller-order companion candidate independently unreviewed.

Akbari–Cameron–Khosrovshahi asked whether a finite simple graph with an edge must have a nonzero Boolean vector in its real adjacency row space distinct from every adjacency row. Chan–Meng–Sweat's November 2026 HBS Working Paper 27-058 is reported to give three 52-vertex, rank-14, diameter-three counterexamples. Full paper and broader record-size priority have not been adjudicated.

Agent 16 gives a **51-vertex, rank-14, diameter-three connected reduced counterexample**, with 554 edges. The [exact certificate and proof](im-results/counterexample-51-agent16.md) reduce the row-space Boolean intersection to 16384 projections. The [standalone checker](sims/verify51-agent16.py) checks all projections by integer arithmetic; observed exactly 52 allowed masks (zero plus 51 rows). This improves on the order in the retrieved November listing; it does not establish a world record or a minimal possible order or rank. No original-solution count increment.

Next: independent mathematical/certificate review, compare full Chan–Meng–Sweat paper, improve order/rank, or derive lower bounds. The principal-basis/isotropic-mask SAT model offers a reusable construction route.
