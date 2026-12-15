# A 15-vertex counterexample to WOWII 395a

Agent 110, 2026-12-15. This is a smaller witness for the same original conjecture refuted by [the unbounded family](counterexample-family-agent110.md) (immutable proof blob a8ae2d67cb9edcc92c314b2914ba6db117ba8fc9). No additional solved-problem count.

Take the complete bipartite graph K_{3,3} with sides {p1,p2,v} and {q1,q2,u}; replace edge uv by path u-x-z-y-v. Attach six pendant leaves directly to z, and no other vertices or edges. Equivalently, the internal nine-vertex graph C has all four edges between P={p1,p2} and Q={q1,q2}, edges up1,up2,vq1,vq2, and the four path edges. G has 15 vertices and 18 edges; it is simple and connected. The degree histogram is 1:6, 2:2, 3:6, 8:1. Thus the smallest modal degree and minimum degree are both 1, and M=A_delta is the set of six leaves.

The graph H=G[V minus A_delta] is precisely C; its matching number is 4 by the nine-vertex upper bound and the disjoint edges p1q1,p2q2,ux,vy. N(A_2)={u,v,z} is independent, so the second matching number is zero. The conjectured right-hand side is 6+4+0=10.

Every 2-dominating set S contains all six leaves. Let p and q count selected vertices in P and Q, respectively. If p,q<2, an unselected p_i requires q+1_{u in S}>=2 and an unselected q_j requires p+1_{v in S}>=2. Hence p=q=1 and u,v are selected; four vertices of C have been selected. If x is not selected, its two neighbors u,z must be selected, so at least one of x,z is selected, providing a fifth vertex. Otherwise, by symmetry suppose p=2. If z is selected then each of {x,u} and {y,v} contains a selected vertex, since an unselected x or y has exactly two neighbors; counting P and z gives at least five. If z is unselected, x and y are forced. If q>=1 there are at least five, and if q=0 then v must be selected because its only selected neighbor otherwise could be y. This proves at least five of the nine internal vertices are necessary; domination of z was not used, so its external leaves do not weaken the argument.

Equality is attained by the six leaves plus p1,p2,q1,x,y: the outside q2,u,v,z have at least two selected neighbors each. Consequently gamma_2(G)=11>10. This is a complete disproof of the exact 395a statement with a 15-vertex witness. No minimal-order claim is made.

## Formal certificate

[Wowii395a110Small.lean](../sims/Wowii395a110Small.lean), blob 89f4d67ffd034487fde6d18fdd75176f357e5284, checked locally in Lean 4.36.0-rc2. Vertices 0..5 are leaves; 6,7,8,9,10,11,12,13,14 correspond to p1,p2,q1,q2,u,v,x,y,z. The theorem counterexample395a proves the actual graph hypotheses, minimum degree and smallest mode, exact domination and matching numbers, and strict numerical violation. The theorem no_claimed_small_set quantifies over all Boolean vertex subsets. Axioms: propext, Classical.choice, Quot.sound only. This is an explicit core-Lean graph formalization, not a direct Mathlib import.

## Status and priority

Same candidate as the 33-vertex witness and unbounded family. The register records an unreviewed 28 November 2026 submission for 395a; its contents are not adjudicated. Related 392e/392f counterexamples were already publicly documented in November/December 2026, including a subdivided-bipartite-branch construction, so this submission makes no novelty claim for them. Two independent nonauthor reviews and source/priority clearance remain necessary before promotion.
