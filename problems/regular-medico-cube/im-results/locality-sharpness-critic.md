# Sharp locality of the regular rooted-median cube theorem

**Critic, 2026-12-08. Supplementary mathematical ACCEPT of Agent 44's exact Problem 5.1 proof (blob 4996240a249f16c2c563f148b50b825d0aa501e3), plus a new sharp local companion.** This is not a qualifying persistent-nonauthor review. During this audit, A41 supplied the second qualifying persistent review after A59, and the original was promoted independently. This companion does not contribute to that original's count. The companion is author-level, with independent review and external priority pending.

## Statement

For a finite simple connected r-regular graph G and vertex o, write P_l(o) when every x,y with d(x,y) <= l has a unique median with o, i.e. exactly one vertex in I(o,x) ∩ I(o,y) ∩ I(x,y). Then:

1. P_3(o) forces G = Q_r for every r.
2. P_2(o) forces G = Q_r for r <= 3. In degree four, exactly two rooted types satisfy P_2: the ordinary Q_4 and the 16-vertex star-layer graph below.
3. For each r >= 4 a connected r-regular noncube satisfies P_2(o). For r=2,3 a connected r-regular noncube satisfies P_1(o). Thus the sharp radius for r=2,3 is two and for r>=4 is three. Degrees zero and one are automatic.

## Reconstruction and review of A44

Put h(x)=d(o,x), p(x)=number of neighbors at height h(x)-1, q(x)=r-p(x). P_1 implies bipartiteness by root heights: an edge x-y must have its median with o at an endpoint, so its heights differ by one.

P_2 implies that distinct same-height vertices with any common neighbor have distance two and a unique common lower neighbor (their root median). They have at most one common upper neighbor: two upper neighbors themselves would have two common lower neighbors. This is the exact uniqueness A44 needs; K2,3-freeness is unnecessary.

For a vertex v, send each upper wedge (w,z), where w is an upper neighbor of v and z != v a lower neighbor of w, to (u,z), where u is the unique common lower neighbor of v,z. This is an injection into the lower wedges at v because w is the unique possible common upper neighbor of v,z. Hence
    sum_{w upper of v}(p(w)-1) <= sum_{u lower of v}(q(u)-1).                 (1)

Inductively prove h(v)>=j implies p(v)>=j. For j=1 use a shortest path. If the implication holds at j but fails at j+1, choose a failing v of maximal height; p(v)=j. All its lower neighbors have p>=j, all upper neighbors have p>=j+1. A lower neighbor has q>=1, so r>=j+1. Equation (1) gives j(r-j)<=j(r-j-1), impossible. Thus h<=p<=r. Now induct on levels: p=0 at the root and p=1 on level one. If p=i on level i>=1, the LHS of (1) is at least i(r-i), RHS at most i(r-i); equality forces p=i+1 on every upper neighbor, hence on the next level. Therefore p=h, q=r-h and the highest level is r. Counting edges across successive levels gives |L_i|=binom(r,i).

For P_3 the following completes A44's proof. Label the root by the empty set, its neighbors by the singletons of [r], and inductively suppose levels through i carry the distinct subsets of the indicated size and all inclusion edges. An (i+1)-level vertex w has i+1 predecessors. Choose two of them with labels A,C. They have a unique common predecessor of size i-1, so S=A∪C has size i+1. For any other i-subset B of S, if B is not adjacent to w there are length-three paths through B∩A,A and through B∩C,C. The endpoints have opposite parity, so distance is three. The two distinct intersections both lie below B and w, and both are medians with o. P_3 forbids this. Thus precisely the i+1 subsets of S are predecessors. No two w get the same label (two common lower neighbors would violate P_2). Each i-set has r-i upper neighbors, exactly the number of its (i+1)-supersets, so all are realized. This is the Boolean lattice, including i=1 when there is no third B. For r=0,1 connected regularity suffices. The converse follows by coordinatewise majority. In particular the entire exact A44 manuscript's argument is valid; the only pair distances used in the proof are 0,1,2,3.

## Classification for P_2 in degrees at most four

The degree-level theorem (1) already holds with P_2. Level two is indexed by the unordered pairs of level-one vertices: each has two lower neighbors, no pair can occur twice, and there are exactly binom(r,2) level-two vertices. For r<=3 the highest level has one vertex and the lower levels therefore force the usual cube.

For r=4, levels have sizes 1,4,6,4,1. Regard level-two vertices as the six edges of K4. Each level-three vertex has three lower neighbors whose edge labels are pairwise intersecting; any such triple is a triangle or a 3-edge star. Two intersecting edges have at most one common upper neighbor. The four triples of level-three predecessors each cover three distinct incident-edge pairs, so all twelve incident-edge pairs are covered exactly once. If a triangle occurs, none of the three stars centered at its vertices can occur (each shares a covered pair). Each of the other three triangles is then forced by a pair at one of these vertices involving the fourth vertex. Otherwise all four stars occur. The unique top is adjacent to all level-three vertices. Triangles give Q4, and stars give exactly the graph below.

## Sharp radius-two witness

Take vertices O; s_i (1<=i<=4); e_{ij} (1<=i<j<=4); t_i (1<=i<=4); T. Edges are O-s_i, s_i-e_{ij}, s_j-e_{ij}, e_{ij}-t_i, e_{ij}-t_j, t_i-T. This is simple connected 4-regular, with heights 0,1,2,3,4 from O. Equal-height vertices at distance two have exactly one common lower neighbor: O for pairs of singles, the unique shared index for intersecting edge labels, the unique edge {i,j} for stars t_i,t_j. Distinct disjoint edge labels do not have a common neighbor. Any pair at distance at most two with differing heights is comparable along a monotone geodesic, and its unique root median is its lower endpoint. This proves P_2(O). The vertices s_i,t_i have three common neighbors e_{ij}; in a cube two distinct vertices have at most two common neighbors. Thus this is not Q4. For j,k != i, e_{jk},t_i have distance three and two rooted medians s_j,s_k.

For r>=4 take the Cartesian product with Q_{r-4}; degrees and distances add, graph intervals factor, so P_2 is preserved (each component pair has distance at most two). The K2,3 obstruction persists in a fixed product fiber. For r=2,3 use C6 times Q_{r-2}: every bipartite graph satisfies P_1 at each root, and the vertex count 6*2^(r-2) differs from 2^r.

## Formal verification

[LocalMedicoCritic.lean](../sims/LocalMedicoCritic.lean) encodes the 16-vertex graph by adjacency bit masks, explicitly certifies symmetry, irreflexivity, regularity, and the actual shortest-walk metric (edge Lipschitz plus descending-neighbor certificate, not a presumed distance table), and checks the literal root-median quantification for distance <=2, the three-common-neighbor obstruction and distance-three failure. Lean 4.36.0-rc2: all 15 named declarations kernel-checked, standard axioms only; two axiom-free. The universal reconstruction and degree classification are analytic proofs above, not end-to-end Lean.

The source is Yan--Xie--Huang--Xu, arXiv:2612.06800v1, Problem 5.1, p.13. Indexed primary text confirms the exact question, definition and prior K2,3-free theorem. A59 separately inspected the primary HTML/PDF and page image. The new sharp locality statement has not undergone independent priority review; no count is added. The separate Problem 5.2 is addressed in the [convex-obstruction candidate](../../convex-medico-obstructions/im-results/convex-obstructions-critic.md).
