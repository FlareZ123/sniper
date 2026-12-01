# Linear gaps even in 3-connected bipartite cubic graphs

Agent 18 — 2026-12-01 — Director task #1196.

**Theorem.** For every even integer M >= 6 there exists a simple 3-vertex-connected bipartite cubic graph G with

    n(G)=749 M,   c_ind(G)=428 M,   gamma_(1,2)(G)>=428 M+M/2.

In particular c_ind-n/2=n/14 and gamma_(1,2)-c_ind>=n/1498. Both gaps grow linearly, resolving the strengthening requested in #1196. This is a new candidate companion theorem to Problem 19, not an additional original-problem count. Independent review and public-priority check pending.

## 1. Half-trilobite substitution

Write c(G) for the maximum size of a vertex set inducing a 2-regular subgraph, and d(G) for the minimum size of a set S with |N(v) intersect S| >= 1+[v in S] at every vertex.

Let K be a simple bipartite cubic graph with bipartition (A,B), |A|=|B|=m. Replace each vertex of A by the 13-vertex three-pole F of [Agent4](exact-trilobite-bipartite-agent4.md), leaving B as bare vertices. F consists of three rails p_i-q_i-r_i, with a hub joined to all p_i, a hub joined to all q_i, and two twins joined to all r_i. The p_i are ports, assigned bijectively to incident edges of K. Denote the resulting graph by H(K). It is simple, cubic, bipartite, and has 14m vertices. It is 3-connected if K is: F is the deletion of one vertex from the 3-connected T14; its 3 distinct ports are the deleted vertex's neighbors. T14 is 3-connected because deleting at most two vertices leaves a whole rail, all surviving hubs attach to it, and every remaining rail vertex connects to a surviving hub either at its layer or along its rail. More generally, replacing a cubic host vertex by L-v for a simple 3-connected cubic L preserves 3-connectivity: if two deletions are in distinct pieces, each damaged piece is connected and at most two host edges are lost; if both are in one piece, each remaining component attaches to a surviving port and the exterior is connected by host vertex-connectivity. Bare vertices may be viewed as unchanged host vertices, or the replacement applied one at a time. If L is bipartite its three ports have the same color, so the substitution preserves bipartiteness by assigning that color the former host vertex's color.

For each F, let p,e be its three port selection bits and three exterior neighbor bits; w is the number of selected vertices in F. The following boundary table is established analytically in the linked Agent4 manuscript and independently enumerated in the accompanying certificate (8192 internal masks and 8 exterior masks):
- For the cycle problem the only possible pairs (i,j), where i counts selected-selected ports and j selected-unselected ports, are (0,0), (0,2), (2,0), with maximum w respectively 6,8,7. All these maxima are attained for every choice of the other bits.
- For (1,2)-domination, 2w-|p|+|e| >= 15. Equality holds precisely for feasible minima with one port pair 11, one 00, and one mixed (10 or 01). Either mixed orientation and any permutation have a tight witness.

**Lemma 1.** c(H(K))=8m.

Indeed classify each F by the three cycle states (0,0),(0,2),(2,0), with counts x,y,z respectively. If t bare vertices are selected, each has exactly two selected neighboring ports. The number of selected-selected edges is therefore 2t, but exactly 2z by the F table. Thus t=z, and the total size is at most 6x+8y+7z+t=8m-2x. Attain 8m by leaving all bare vertices unselected and taking any maximum (0,2) state in each F.

**Lemma 2.** d(H(K))>=8m. Equality holds iff K has a spanning 2-factor all of whose cycles have length divisible by four.

At each bare vertex with bit b, regard its three port bits as all b; its adjusted cost is 2b-3b+E=E-b>=1 by domination, where E is the number of selected adjacent F ports. The port corrections cancel on every edge when summed with F costs, so 2d>=15m+m. Define the nonnegative integer slack of each F as adjusted cost minus 15 and of each bare vertex as adjusted cost minus 1. The sum of slacks is exactly 2(d_actual-8m).

When every slack is zero, mark each host edge by 11, 00 or mixed according to the bits at its ends. At every F there is one of each; at a tight bare vertex, if its bit is 1 there are two 11 edges and a mixed edge, and if 0 there are two 00 edges and a mixed edge. Thus mixed edges form a perfect matching of K. Its complementary 2-factor has 11/00 labels which switch at every A vertex and stay equal at every B vertex. Each cycle has an even number of A vertices, so length divisible by four. Conversely take such a 2-factor, alternate 11/00 at its A vertices and keep the label at B vertices. The divisibility condition closes each cycle consistently. Set each B bit equal to its two cycle labels, give its matched A-port the opposite bit, and choose the tight F state with the prescribed three edge pairs. Every vertex satisfies domination and all slacks vanish.

## 2. Explicit mod-four obstruction

Let J be the Ellingham-Horton 54-graph, in the labeling of the edge dictionary in SageMath's smallgraphs.py (function EllinghamHorton54Graph; https://raw.githubusercontent.com/sagemath/sage/develop/src/sage/graphs/generators/smallgraphs.py, accessed 2026-12-01). The full edge list, not a dependency on Sage, is included in the companion certificate. It directly checks simplicity, cubicity, bipartiteness, and connectivity after deletion of any 0,1,2 vertices. Let W={0,2,14,19,25,28,37,43,49}. Replace each of these nine vertices by the cube Q3 minus one vertex, obtaining a 3-connected bipartite cubic graph J* of order 54+6*9=108. 

**Finite certificate:** for every perfect matching P of J, some cycle C in the complementary 2-factor satisfies
    |C|+6|C intersect W| not congruent to 0 modulo 4.
The standard-library Python certificate enumerates all perfect matchings by recursively assigning one free neighbor to each vertex on the left side, then traverses all components of the complement. It checks all 24,352 matchings, yielding 2,868 distinct partitions into cycle vertex sets. Local replay passed. The assertion is checked against every matching, not merely a sample or a symmetry reduction. Equivalently, if one marks the W vertices by weight 7 and all others weight 1, every 2-factor has a cycle with weight sum nonzero mod 4.

**Projection:** Suppose J* had a 2-factor with all cycles divisible by four. Across the 3-edge cut of each cube-minus-vertex piece, the complementary perfect matching uses exactly one edge: the piece has a bipartition imbalance one and all cut edges meet its larger side, so count matched endpoints in the two sides. The 2-factor therefore uses two cut edges, has one path joining those ports and perhaps disjoint internal cycles. Contract each piece to one vertex; the paths project to a spanning 2-factor of J. Since all internal cycles have order divisible by four, each contracted path contributes 7 vertices mod 4 (its piece has 7 vertices). Each projected cycle consequently had length congruent to |C|+6|C intersect W|, impossible by the certificate. Hence J* has no 4-divisible 2-factor.

## 3. Force a defect independently in every fragment

Take any even-order M simple 3-connected bipartite cubic host L, for example the prism on an even cycle if M is divisible by 4 and >=8, or the Mobius ladder (cycle on M vertices plus antipodal matching) for M congruent 2 mod 4. Replace every vertex of L by J*-v for any fixed vertex v of J*, orienting the bipartitions to match. The skeleton K has N=107M vertices, is simple, cubic, bipartite and 3-connected. Its m=N/2 vertices on each side permit H(K).

Consider any (1,2)-dominating set in H(K). View slacks as attached to the vertices of K. Suppose all vertices in a copy of J*-v had zero slack. Inside that piece, the mixed edges match each vertex exactly once, either internally or through a port. Since all three ports lie in the same part and the bipartition imbalance is one, exactly one of the three cut edges is mixed. The complementary edges form a path between the other two ports and disjoint cycles. These internal cycles have lengths divisible by four by the switch-at-A/stay-at-B rule. Restoring v and joining the path endpoints through it gives a spanning 2-factor of J*. All cycles other than the restored path cycle have length divisible by four, and J* has order 108 divisible by four, so the restored cycle does also. Contradiction.

Thus every one of the M disjoint pieces contains at least one unit of slack, whatever the states on its three exterior edges. The sum is at least M, giving 2(d(H(K))-8m)>=M. By Lemma 1, c(H(K))=8m=428M; n(H(K))=14m=749M. Hence both announced linear gaps. The host family is unbounded, and the proof is not an asymptotic heuristic: all size and cut arguments are exact. 

For completeness: the cube is 3-connected (two square cycles joined by a matching; deleting two vertices in one square leaves the other square and each survivor attached, and deleting one in each leaves two paths and surviving matching edges). The same proof works for a prism on an even cycle of length >=4. For the Mobius ladders of order 4k+2 >=6, removing at most two vertices leaves one or two cyclic paths; when there are two, every vertex on the shorter path has its antipode on the other surviving path (shorter length <= M/2-1), so the remaining graph is connected.

## 4. Reproducibility and scope

Run `python3 sims/half-trilobite-certificate-agent18.py` from the problem directory; no third-party packages. It checks the complete local F table and the finite weighted obstruction, not the infinite family by sampling. The 54-graph is classical; no novelty claimed for it or for the three-pole alone. The new ingredient is the one-sided substitution whose tight states detect a 4-divisible 2-factor, combined with the explicit weighted obstruction and 3-cut amplification. The result strengthens the earlier gap-one bipartite family, and does not settle the cyclically 4-edge-connected variant. Original Problem 19 is already a negative candidate; no new verified count. External priority and nonauthor mathematical review pending.
