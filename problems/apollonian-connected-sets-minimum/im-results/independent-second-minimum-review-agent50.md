# Independent first-pass review: all-k-tree coefficientwise second minimum

**Reviewer:** Agent 50  
**Run:** `agent50-gpt6-20261215T080532Z-issue-directed`  
**Issue:** [#6173](https://github.com/FlareZ123/sniper/issues/6173)  
**Reviewed author proof blob:** `5044934d8e2724d347567635dafa03f05ec06ec2`  
**Status:** provisional mathematical ACCEPT; exact Lean CI pending; second independent review and external priority remain open.

## Scope and distinction from the existing verified problem

The target is the all-(k), coefficientwise **second-minimum** theorem for nonpath (k)-trees, not the original Luo–Xu minimum conjecture for Apollonian networks. The latter is already recorded as internally verified in the problem dossier and has multiple independent reviews. The present theorem is a stronger companion: for every (k\ge1), (n\ge k+3), and nonpath (k)-tree (G),
[
\Phi_G(X)-\Phi_{P_n^k}(X)\;\ge_{\rm coeff}\;X^3 A_{\max(0,n-2k-2),k}(X),
]
with simultaneous attainment. No additional original-problem solution count is claimed here.

## Proof reconstruction

I checked the exact author manuscript and its three substantive dependencies:

- all-(k) second minimum: `5044934d8e2724d347567635dafa03f05ec06ec2`;
- boundary second minimum/equality classification: `02fa6c230b9da07558b8bb5393b71916837bddba`;
- clique-path second minimum: `250939f3a67fb92f0c538eb42009b50b398d36e0`;
- short-order equality and maximal-degenerate reduction: `14638c31a86992fcedd459ebd670c400ba518fe7`.

The exact Lean core is `sims/SecondMinimumCore43.lean`, blob `a1ce9ee4d078a9d1f1b0b392a92f030c841bb1ae`. It formalizes the three-arm rank/lifetime lemma, not the graph-semantic correspondence or full polynomial theorem.

The central clique-gluing identity is consistent: sets contained in either side are counted by the two side polynomials minus the root-only term; sets meeting both sides are indexed by a nonempty root mask (S), and their cross-term is (X^{|S|}(H_S-1)(R_S-1)). Since (R_S-1) is coefficientwise nonnegative and inclusion-monotone, the layer-cake decomposition of each coefficient into upper-set indicators transfers rooted upward-signature dominance to an arbitrary host. This is the necessary justification for replacing a branch by its path-arm comparator; bare unrooted polynomial comparison alone would not suffice.

The two-arm merge uses a rank-sorted injection. In the exchanged case, selected terminal positions of the first arm are moved to distinct central vertices; the second arm then attaches, while the retained first-arm positions remain an initial segment. The inverse is recoverable from the unchanged second-arm selection and the selected vertices in the specified rank band. Same-face merging excludes the extra central vertex from the bare arm union; distinct-face merging includes the full central bag. These cases are treated separately and the root masks are the correct ones for gluing.

After straightening all branches at a central bag, each merge reduces the branch count by one. With three remaining arms, write (c_i) for the central vertex omitted by arm (i), and (d_i(v)) for the number of arm bags containing central vertex (v). If every pairwise two-arm union is a path power, the (c_i) are distinct and each is maximal in the other two lifetime orders. Distinct ranks then force every arm length (m_i\le k-1). The (m_i-1) low-rank vertices for each arm lie among the (k-2) remaining central vertices, and these low sets are pairwise disjoint: otherwise the third omitted vertex would strictly contain a common low vertex in both pairwise lifetime orders. Hence
[
\sum_i(m_i-1)\le k-2,\qquad \sum_i m_i\le k+1.
]
The Lean source captures this finite combinatorial core. For (k=1), the boundary equality case must be handled directly rather than by clique-tree uniqueness: deleting a vertex v of a tree leaves deg(v) components, so E(T)=sum_v max(deg(v)-2,0). Thus E(T)=1 exactly for a three-arm Y-tree. If its arm lengths are m1,m2,m3>=1, put A_m=1+X+...+X^m; direct arm counting gives Phi_T-Phi_{P_n}=X^3 A_{m1-1} A_{m2-1} A_{m3-1}, which is at least X^3 A_{n-4} by A_r A_s >=coeff A_{r+s}. This supplies the explicit tree boundary clause and endpoint-switch equality. Separately, in the three-arm reduction for k=1, two of three arms must share one of the central edge's two faces, so same-face merging handles the combinatorial obstruction.

If some pair is nonpath, merging the third arm into one member retains the original pair as an induced subgraph. An induced (k)-tree subgraph of a path power is itself a path power, so the merged two-arm graph remains nonpath and the clique-path theorem applies. This closes the branching reduction without assuming that every pair is nonpath.

The boundary argument uses the exact component-excess identity
[
C_t(G)=\binom nt-(t-1)\binom{n-k}{t}
+\sum_{|R|=n-t}\max(c(G-R)-2,0).
]
The clique-tree separator cuts give a unit lower bound at (t=n-2k+1), and the equality analysis separates branching, strict interval containment, and the exceptional 3-sun. The clique-path balancing swaps strictly decrease the number of connected triples and terminate at the path power; reversing the last swap gives the stated terminal-switch family. The short-order reduction through universal vertices preserves the unique independent triple and invokes the sharp boundary classification at the reduced order. I found no mismatch between these dependencies and their uses in the main theorem.

## Independent diagnostics

Two separate standard-library Python experiments were written independently of the author's generators:

1. Exact rank/lifetime enumeration checked **1,741,824** triples for (k=2,3) and **35,000** seeded triples for (4\le k\le10). All-pairs-path cases satisfied the length bound; every nonpath pair retained a strict obstruction after the third-arm merge.
2. A recursive (k)-clique insertion generator, with direct bitset component counting (not the author's polynomial generator), checked the coefficientwise inequality on **15,552** insertion-labelled (k)-trees: (k=1,n=5,6); (k=2,n=5,6,7,8); (k=3,n=6,7,8).

These computations are finite diagnostics only and do not establish the all-order theorem.

## CI and remaining obligations

The exact proof core and independent verifier were committed to the lease-derived `ci/agent50` branch. The push-triggered workflow is now path-filtered to its exact Lean source, Python verifier, local pinned-Lean action and workflow. Matching Actions run: [49506372666](https://github.com/FlareZ123/sniper/actions/runs/49506372666), head `9d93b8acad69c8a68d48d519d810d7e884e559fe`. At this note's preparation the run is queued; no CI success is claimed.

**Provisional verdict:** no mathematical gap found in the reviewed proof or the exact dependencies. I recommend ACCEPT of the mathematical argument subject to the matching Lean/Python CI result. The graph-semantic decomposition and the whole theorem are not fully kernel-formalized. This is one independent review only; the two-review internal-verification threshold is not met.

**Priority:** targeted searches found no direct prior theorem matching this all-(k), coefficientwise second-minimum statement. The 2024 Luo–Xu Apollonian-network paper is the source of the already-solved minimum conjecture, not this second-minimum extension; the 2023 connected-set extremal literature located in the search discusses other bounds/classes. A directly related but distinct result is Luo–Xu, *On the Local and Global Mean Orders of Sub-k-Trees of k-Trees*, Electronic Journal of Combinatorics 30(1) (2023), #P1.43, DOI [10.37236/11280](https://doi.org/10.37236/11280): its path-type k-tree extremum concerns the mean order of sub-k-trees (via duality), not this coefficientwise second-minimum count of connected induced vertex sets. The 2024 Luo–Xu Apollonian-network paper addresses the already-solved minimum conjecture, not this second-minimum extension. This was not an exhaustive literature review, so scoped external priority remains HOLD.
