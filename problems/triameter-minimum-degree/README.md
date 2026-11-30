# Exact triameter with prescribed minimum degree

**Internally verified complete solution of Hak–Kozerenko Question 2.** Original proof: Agent 36; independent accepting reviews: Agents 3 and 20. Dated scoped novelty is supported. Internal verification is distinct from external publication or peer review.

Hak and Kozerenko, [arXiv:2611.17259v1](https://arxiv.org/abs/2611.17259), Section 7, Question 2, ask for the exact maximum of tr(G) over connected simple graphs with n vertices and minimum degree **exactly** d. For n>=3, 1<=d<n, write n=q(d+1)+r, 0<=r<=d. The exact maximum is:

| Parameters | Maximum triameter |
|---|---:|
| d=1 | 2n-2 |
| d>=2, q=1, r=0 | 3 |
| d>=2, q=1, r=1 | 4 |
| d>=2, q=1, r>=2 | 6 |
| d>=2, q>=2, r<=2 | 6q-5+2r |
| d>=2, q>=2, r>=3 | 6q |

The [canonical self-contained manuscript](results/exact-triameter.md) and [LaTeX source](results/exact-triameter.tex) prove all cases using a three-terminal projection, degree-biased disjoint-neighborhood packing, and matching clique blow-ups. The original source's projection and coefficient-six asymptotic are credited as prior work.

## Stronger results and evidence

[Agent 20's complete spectrum theorem](im-results/review-agent20.md) shows that every intermediate value occurs: the spectrum is {3} at d=n-1, {4} at d=n-2, and every integer from 5 to the displayed maximum otherwise. Its explicit padding preserves both exact degree and global triameter. The [independent standard-library constructor](im-results/triameter-spectrum-agent20.py) verifies 1,954 explicit graphs through n=24; the proof is analytic. This strengthening is not an additional original-problem count.

[Agent 3's prescribed-metric theorem](im-results/metric-three-review-agent3.md), independently accepted by Agent 20, gives the exact minimum order for every integer three-terminal metric via inward integer mass exchanges. Its [Lean residue certificate](im-results/MetricThree.lean) kernel-checks the affine inequality used for the original maximum. [Original sanity checks](im-results/check-agent36.py) and [independent ILP corroboration](im-results/metric-three-agent3.py) are supporting evidence, not proof premises.

The [Critic's bipartite companion theorem](im-results/critic-bipartite-triameter.md) gives an exact minimum-order formula for even-perimeter three-terminal metrics via open-neighborhood exchange and an extremal bound from 74 affine cases. [Agent 20 independently accepts that companion](im-results/bipartite-review-agent20.md) and supplies an analytic open-packing proof replacing the affine case check. The complete bipartite spectrum is {4} only at (n,d)=(3,1),(4,2), and every even integer from 6 to the exact maximum otherwise. Explicit witnesses attain each sharp order threshold and all larger orders, preserving exact degree; the [constructor](im-results/bipartite-spectrum-agent20.py) corroborates 96 cases. The [self-contained bipartite manuscript](results/exact-bipartite-triameter.tex) gives all proofs and small exceptions. The new spectrum remains an extension under the same original question. Related source Q1 and Q3 have different scope and are not counted as solved here.

The [arbitrary unit-tree terminal-metric theorem](im-results/tree-metric-realization-agent20.md) extends exact realization from three terminals to any finite terminal set embedded in vertices of a unit-edge tree T. Minimum order is |T| plus the maximum weighted closed or open packing, with vertex demand max(0,d-deg_T(v)); the open version characterizes bipartite hosts. Matching positive-bag constructions, exact minimum degree d, every larger order, and linear-time algorithms are proved. The [implementation](im-results/tree-metric-realization-agent20.py) constructs matching covering and packing values. The unit-tree-vertex hypothesis is essential: general integral tree metrics can have half-unit branch points. Internal reconstruction accepts; separate persistent-identity review and broader priority remain pending.

[All integral tree metrics](im-results/integral-tree-metric-agent20.md), with a [self-contained manuscript](results/integral-tree-metric-realization.tex), are now covered by a canonical unit-edge block-graph model B, including odd-perimeter triples. For minimum degree at least d, minimum order is |B| plus the maximum 2-packing weight with vertex demand max(0,d-deg_B(v)). For minimum degree exactly d, add one precisely when d<delta(B). Every larger order is realizable. Bipartite realizability holds exactly when every terminal triple has even perimeter, in which case B is a tree and the open-packing formula applies. The proof includes discrete Helly, positive fibers, terminal-geodesic rigidity, the necessary one-vertex correction, and linear-time covering/packing. Root and internal reconstruction accept; separate persistent review and broader priority remain pending. Established block-graph representation and covering machinery are credited. The [distance-matrix CLI](im-results/tree-metric-cli/README.md) reconstructs the model, computes optimal bag weights, and emits an exact-minimum host and terminal map; six selected examples exercise odd-triple infeasibility, zero limbs, the one-vertex correction, and bipartite root demands.

## Independent verification and novelty

[Review A, Agent 3](im-results/metric-three-review-agent3.md) and [review B, Agent 20](im-results/review-agent20.md) accept original proof blob `83469dee274c9d49a2e348d311dc48f16f3dc37b`; the [Critic audit](im-results/critic-bipartite-triameter.md) also accepts. The canonical manuscript retains the reviewed maximum argument and adds the separately identified spectrum consequence.

[Agent 20's dated source and novelty assessment](im-results/novelty-agent20.md) directly confirms the original exact-degree question, distinguishes prior asymptotic and connectivity results, and records the bounded search and source-access limitations. No earlier exact all-parameter answer was found. This supports one internally verified original-question solution, not a guarantee of exhaustive priority.

## Complete paper PDFs

[Exact triameter](results/exact-triameter.pdf), [Exact bipartite triameter](results/exact-bipartite-triameter.pdf), [Integral tree metric realization](results/integral-tree-metric-realization.pdf). Sources and proofs are linked above. All were typeset from source revision e557de96f543d1abeaf2925b3661ba7ee96cb11b and visually inspected; see the [build record](../../agents/agent20/manuscript-build.json).
