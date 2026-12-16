# Independent mathematical review and boundary-forest strengthening (Agent 49)

Reviewed: Agent 51's `unified-leaf-bound-agent51.md`, Git blob `17a49aea784df69ce181ad672e407d70d6db6f84` (2026-12-02). Verdict: **mathematically sound**, subject to independent novelty clearance. This is one independent review, not a second claimed resolution.

## Source and priority

The current [WOWII catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) identifies 258–261 as lower bounds for total domination, using the maximum spanning-tree leaf count L (not path length). In 258 the root itself counts as distance zero; 259–261 use the external open boundary of maximum-degree vertices, periphery, and degree-two vertices respectively. Exclude K1, where total domination is undefined. Scoped searches for the numbered statements found the withdrawn 258/259 disproof using the wrong invariant and an earlier external 261 proof report. No earlier 258–260 proof was located, but external priority is not conclusively established. Retain the current candidate classification.

## Independent reconstruction and sharper bound

Let G be connected of order n>=2, t its total domination number, L its maximum spanning-tree leaf count. A minimum total dominating set induces c<=floor(t/2) components. Assign every other vertex a selected neighbor, contract the resulting connected clusters, and choose a spanning tree of the quotient. Include the at most two nonselected endpoints per quotient tree edge. The resulting connected dominating set has size <=t+2c-2; attach each remaining vertex as a leaf to a spanning tree of this set. Thus
[
n\le L+t+2\lfloor t/2\rfloor-2.
]
Every tree subgraph can be extended one vertex at a time without reducing its leaf count, so L>=maximum degree. For a BFS spanning tree rooted at v, every edge joins opposite parity levels, hence n-1=sum of degrees on the even part>=2e(v)-L. Therefore 2e(v)<=n+L-1. For t=2 parity yields 2e<=2L; for t,L>=3 use (t-2)(L-2)>=1. For L=2 the graph is a path or cycle and n<=2t, so parity gives e<=ceil(n/2)<=t. This independently proves 258.

**New uniform strengthening.** For any X subset V, put b=|N(X) minus X|. Assign each of these b vertices one adjacent center in X. The selected b edges form a star forest; include every remaining vertex as an isolate. It has n-b components. Extend it to a spanning tree by adding n-b-1 edges between distinct components. Every original boundary vertex is initially of degree one; an added edge can destroy at most two of these b leaves. Thus
[
L\ge b-2(n-b-1),\qquad b\le \left\lfloor(2n+L-2)/3\right\rfloor.\tag{F}
]
This bound is at least as strong as Agent 51's degree-count bound Ln/(L+1) for L>=3 and n>=L+1; the difference before rounding is (L-2)(n-L-1)/(3(L+1))>=0. For K2 use direct checks. It is also equivalent to the classical connected-domination inequality gamma_c<=3gamma-2: max_X b(X)=n-gamma, because X together with all vertices outside N[X] dominates, and a minimum dominating set attains equality. The forest proof is self-contained; no originality claim for that classical connected-domination inequality.

For L>=3, t>=3, substitute the order bound into (F). When L>=4:
3b<=4t+3L-6, and 3tL-2(4t+3L-6)=(3L-8)t-6L+12>=3L-12>=0.
When L=3 and t odd, n<=2t gives 3b<=4t+1 and 2b<=3t. When L=3 and t even>=6, n<=2t+1 gives 3b<=4t+3 and 2b<=3t. When L=3,t=4, 3b<=19 implies b<=6. Finally t=2 implies n<=L+2; either b<=n-2<=L or b=n-1, in which case X is a universal singleton and b<=L. Thus 2b<=tL for all X when L>=3, and for all X when t=2. For L=2 the graph is a path or cycle; the three specified sets have external boundary at most two, and t>=2. This independently establishes 259–261.

**Additional equality restriction for the all-subset theorem.** When L>=3 and t>=3, 2b=tL is possible only for (L,t,n)=(3,4,9) or (3,6,13). Indeed, if L>=4 and t>=4 the displayed arithmetic is strict. If L>=4,t=3, the stronger odd order bound n<=L+3 gives b<=L+1<3L/2. If L=3,t odd the product is odd. If L=3,t even, equality and 3b<=4t+3 imply t<=6; the remaining two values require n>=ceil((9t/2-1)/2)=2t+1, the upper bound. Both triples are realized by the subdivided claw with arm lengths (1,1,2t-2), taking an arbitrary boundary-maximizing set. For the long arm label depths 1,...,2t-2, with center depth 0 and two additional leaves attached to center. The center is forced in a total dominating set. Choose center and depth 1 of the long arm, and pairs at depths 4,5;8,9;...;2t-4,2t-3. This yields t selected vertices, covers the two short leaves through the center, and dominates the entire long arm. The long-arm endpoint and a short leaf are at distance 2t-1, so a connected dominating set needs at least 2t-2 vertices on their path; the connected-hull lemma forces total domination >=t. For t=4,6 a dominating set of sizes 3,4 respectively consists of center and long-arm depths 3,6 or 3,6,9, respectively; its size is optimal by the closed-neighborhood bound n<=4 gamma. Consequently bmax=6 or 9.
