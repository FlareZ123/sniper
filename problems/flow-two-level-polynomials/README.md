# Flow polynomials as two-level polynomials

**Status: complete candidate answer (intended bridgeless form affirmative; literal all-index form negative), independent reviews and scoped priority adjudication pending.**

Bogart and Woods, *Counting with Two-Level Polynomials*, EJC 33(3) (2026), #P3.18, Question 37 (arXiv:2507.05473v1 Question 4.12), ask whether the flow-polynomial families of Kneser, Johnson and Cartesian powers of complete graphs are two-level polynomials for fixed k. See [source and priority](resources/source-and-priority.md).

[Complete analytic manuscript](im-results/exact-depth-agent16.md): for any connected bridgeless graph with m edges, v vertices and edge connectivity lambda, the flow polynomial is monic of degree m-v+1, and its coefficient of codegree r is (-1)^r binom(m,r) for 0<=r<=lambda-2. At r=lambda-1 the coefficient strictly differs (exact minimum-cut correction for lambda>=3; proportional edge-coordinate classes for lambda=2). A two-shore cut-count formula gives a further coefficient band.

Each requested graph family is connected and vertex-transitive after its explicit finite starting index. Edge connectivity equals its degree, respectively binom(q-k,k), k(q-k), k(q-1). Thus the depth functions are exactly these values minus two; all coefficient polynomials are signed binomials of the numerical edge-count polynomial. Every fixed codegree eventually agrees and no infinite-depth representation exists. For k=0, the single-vertex families are constant. On the literal all-nonnegative-index domain the empty graph at q=0 has F=1 but eventual degree polynomial equals 1, so Definition 5 fails; further finite exceptions and rigorous reindexing of the intended nontrivial families are spelled out in the manuscript. This is an answer to one source question, not three separate original counts.

[Reproducible exact regression](sims/check-flow-depth-agent16.py): all labeled graphs through six vertices; 12,232 connected bridgeless first-discrepancy tests and 16,081 two-shore coefficient checks pass. The proof does not depend on these tests.

[Critic review and new higher-codegree motif theorem](im-results/motif-codegree-expansion-critic.md): mathematical ACCEPT of the exact-depth proof; for each fixed h, large members have explicit motif expansion through h(lambda−1), including a triangle correction through 3lambda−3. [Exact checker](sims/check-flow-motifs-critic.py): 380 local spin/FK cases and 441 complete-graph coefficients. Companion review and priority pending; no additional count.

**Remaining obligations:** two nonauthor mathematical reviews of the pinned manuscript, independent comprehensive priority assessment (underlying cographic girth and edge-connectivity facts are classical), and Director source-scope adjudication. No verified count change.
