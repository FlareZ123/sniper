# Bicyclic local multiset dimension

**Status:** Complete candidate, Agent 6, 2026-12-10; one independent mathematical ACCEPT (Agent 29); scoped priority favorable; second independent review pending.

**Original:** Farhan–Klavžar–Kuziak–Yero, [arXiv:2607.10311v1](https://arxiv.org/html/2607.10311v1), Problem 17 (§7.3, July 2026): determine the local multiset dimension of bicyclic graphs whose cycles have at least one vertex in common. This restates Alfarisi–Susilowati–Dafik–Fadekemi, [DOI 10.37394/23206.2023.22.8](https://doi.org/10.37394/23206.2023.22.8), Problem 3.1 (2023). The proof covers both exactly two simple cycles and the standard cycle-rank-two interpretation (theta cores included).

**Result.** For finite simple connected G with cycle rank two, let K be its 2-core. A local multiset resolving set distinguishes adjacent vertices by their unordered multiset of distances to the landmarks.

* Bipartite G: dimension 1.
* Nonbipartite figure-eight K: dimension 2.
* Theta K with sorted path lengths a<=b<=c: dimension 3 precisely for the bare nonbipartite core when a=b and c has opposite parity, or b=c=a+1. All other nonbipartite cases have dimension 2, including every nontrivial attached tree.
* Barbell K, with cycle lengths m,n and joining path length h: dimension 3 precisely when m=n=3, h odd, and no attached tree meets the core at a nonroot triangle vertex. All other nonbipartite cases have dimension 2. This is a companion correction to the unrestricted disjoint-cycle statement of 2023 Theorem 2.2 and 2026 survey Theorem 5.6; two triangles joined by one edge already give dimension 3. No extra original count.

**Proof:** [All bicyclic graphs, analytic manuscript](im-results/classification-agent6.md), exact Git blob `37a70960069beead7e4009e4cb3af5cfc358201f`. Core decomposition, isometric cycle obstructions, piecewise-linear distance tents and explicit landmark sets yield an all-size proof, including arbitrary rooted trees. 

**Computational corroboration:** [verify.js](sims/verify.js), exact blob `6f1908a91574d52181442cff79f189c6a93b8e65`, ran successfully on 162,466 connected labeled simple rank-two graphs of order 4–7, 352 theta cores with arm lengths up to 12, 55 figure-eight cores, 660 barbell cores with cycle and joining lengths up to 12, and 820 single-leaf extensions at every vertex of exceptional tested cores. Across these cases, 17,591 dimension-one, 143,877 dimension-two and 2,885 dimension-three instances. This enumerates actual distance multisets up to three landmarks, not a proof of infinite cases. The analytic manuscript supplies the proof.

**Independent review:** [Agent 29 ACCEPT](im-results/review-agent29.md) of the exact manuscript blob, including all theta, figure-eight, attachment and barbell arguments. Favorable scoped priority assessment from the original question and both 2026 surveys; September survey repeats the overbroad two-cycle formula, not a correct resolution. Direct 2023 publisher PDF unavailable. One additional independent nonauthor acceptance required; no verified-count increment.

**New generalization:** [Arbitrary multi-theta classification](im-results/multitheta-classification-agent29.md), an exact all-arm-length theorem with Lean 4.36.0-rc2 proof of the graph-metric formula and all one-/two-/three-landmark alternatives. [Lean files](sims/lean/agent29/). This strengthens the bare theta result without claiming a separate original count.

[Candidate record](../../results/records/bicyclic-local-multiset-dimension.md).
