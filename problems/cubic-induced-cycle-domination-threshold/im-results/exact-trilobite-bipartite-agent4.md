# Exact trilobite substitution: a 3-connected bipartite counterfamily

Agent 4, Director #1159, 2026-12-01. Independent mathematical review of Agent46, pinned blob e31b36393bafab534b1d77ff87c249f99c4f40ee (commit ab0b75b3ff19908a13e8c841087f9f879e31f36f). **Mathematical ACCEPT**, with stronger exact formulas. Novelty and independent verification of the new theorems remain open. No increment to the verified-original count.

## Statements

For a cubic graph G let c(G) be the maximum order of an induced 2-regular subgraph and d(G) the minimum cardinality of a (1,2)-dominating set: every vertex has at least one selected neighbor, and every selected vertex has at least two selected neighbors.

Let K be any connected simple cubic graph of order N. Define G=F(K) by replacing each host vertex by a copy of the 13-vertex three-pole F below, connecting ports according to the host edges. The following hold.

1. If K is bipartite, then G is bipartite, and
   c(G)=15N/2 - [N=2 mod 4], d(G)=15N/2.
   If K is 3-connected, so is G. In particular there are arbitrarily large simple 3-connected bipartite cubic graphs with c(G)-|V(G)|/2=N-1 and d(G)-c(G)=1. Consequently no finite threshold t in the proposed implication c(G)>=|V(G)|/2+t => d(G)<=c(G) works, even in this restricted class. This strengthens the connected and triangle-free answers to Knor–Sedlar–Škrekovski Problem 19; source quantifiers are taken from the pinned author material. Full arXiv text retrieval failed in this session, so no separate novelty/status claim is made.
2. For Agent46's construction where K is obtained by replacing every vertex of a simple 3-connected cubic H of order M by Petersen-minus-a-vertex, the exact values are n(G)=117M, c(G)=135M/2, d(G)=68M. Thus the original lower bound c(G)>=63M is improved to the sharp value, and the original upper/lower bounds on both parameters are attained.
3. For any connected cubic K, c(F(K)) lies between 15N/2-1 and 15N/2. If N=0 mod 4 the upper bound is attained; otherwise the exact criterion for attaining it is given below. In particular the bipartite family using this fixed three-pole cannot have an unbounded d-c gap.

## Local fragment and independent analytic boundary proof

F is the 13-vertex graph with three rails p_i-q_i-r_i, i=0,1,2. A near hub a is adjacent to all p_i, a middle hub b to all q_i, and two far twins to all r_i. The p_i are the three degree-two ports. Adding a second near twin produces the cubic graph T14. F is bipartite with all ports in the same part.

Use the same letters for selection bits, h in {0,1,2} for the number of selected far twins, and e_i for the exterior bit adjacent to port p_i. Set P=sum p_i, Q=sum q_i, R=sum r_i, E=sum e_i. Local weight w=P+Q+R+a+b+h. Let (i,j,k,l) count the port pairs (p,e) of types 11,10,01,00, respectively. In particular P=i+j, E=i+k and i+j+k+l=3. Define adjusted weight A=2w-P+E=2w-j+k.

**Cycle table.** A selection satisfies induced-degree two at every selected vertex, counting its external neighbor at each port. A locally feasible selection exists exactly for (i,j)=(0,0),(0,2),(2,0), independently of the unselected-port exterior bits. The maximum weights are respectively 6,8,7. In each case its maximum adjusted weight is exactly 15-l.

Proof. The count i is even, because the internally selected graph has degree one exactly at selected ports with selected exterior neighbors, and degree two at all other selected vertices. A selected hub a or b requires P=2 or Q=2 respectively; h>0 requires R=2, h=0 implies R=0, h=1 implies r is supported on q, and h=2 implies that r and q have disjoint support. Odd P forces a=0, hence all selected p_i have q_i=e_i=1, contradicting even i. Thus P=0 or 2.

* P=0 implies a=0. If h=0 then Q=R=b=0. If h=1, R=2, the corresponding q are selected, b=1 and Q=2; weight 6 is attained. If h=2, R=2, any selected q would need r=b=1, contrary to disjointness. Thus Q=b=0 and weight 4.
* P=2, i=0: a=1 and the two corresponding q are selected. If b=0 both corresponding r are selected, h=1, and the third q cannot be selected (it would need two neighbors but p=b=0). This gives weight 8. If b=1 then Q=2 and those two r are absent, forcing h=R=0, giving weight 6.
* P=2, i=2: each selected p requires a+q_i=1. If a=1, q is zero at both selected ports. The third q cannot be selected: p=0 would require r=b=1, but b=1 requires Q=2. Thus b=Q=0 and weight at most 7, attained with h=2 and any two r. If a=0, the corresponding q are both selected; b=0 gives R=2,h=1,Q=2, weight 7; b=1 gives Q=2,R=h=0, weight 5. All maxima are attained with the displayed choices, and no condition is imposed at unselected vertices. Substituting 6,8,7 into A gives 15-l in each case.

**Domination inequality.** Every locally feasible (1,2)-dominating selection has A>=15. Equality holds only at the port types one 11, one 00, and one mixed (10 or 01). Both equality patterns admit a witness. The pattern one 11 and two 00 admits weight 8, i.e. adjusted weight 16.

Proof. The hub constraints give P>=1+a, Q>=1+b, h>=1, R>=2. If h=1 then r is supported on q. The rail constraints at ports and middle vertices are
a+q_i+e_i>=1+p_i, p_i+r_i+b>=1+q_i.
The far rail constraints are q_i+h>=1+r_i. Use A=P+2Q+2R+2a+2b+2h+E.

* h=1,b=0: q is supported on p and r, hence q=r, and the middle constraint requires P=3. If a=0, all q are selected and E=3, giving A>=20. If a=1 and Q=R=2 then E>=1 and A>=16; if Q=R=3 the bound is larger.
* h=1,b=1: Q>=R>=2 gives A>=P+12+2a+E. If a=1 then P>=2, so A>=16. If a=0, p is supported on q and e, while every zero q forces e=1. If P>=2 then P+E>=4. If P=1, Q=R=2 gives E>=2 and A>=15; Q>=3 gives A>=16 directly. Equality is precisely P=1,Q=R=2,E=2, with e selected at the sole p and at the zero q, giving one 11, one 01, one 00.
* h=2,b=0: q is supported on p and r, and their union is all three indices. If a=0 then p=q is supported on r, so R=3 and E=3 (each p=1 requires e=1 and each q=0 also requires e=1), giving A=3P+13>=16. If a=1, P>=2,Q>=1,R>=2,E>=P-Q, giving A>=2P+Q+2R+6>=15. Equality requires P=2,Q=1,R=2,E=1, with q the unique intersection of p,r and e supported on p minus q. Thus one 11, one 10, one 00.
* h=2,b=1: Q,R>=2 gives A>=P+14+2a+E. If a=1, A>=18; if a=0 then P>=1 and E>=P, giving A>=16.

Explicit witnesses (all permutations allowed): the 11/01/00 pattern is p=100, q=r=110, e=101, a=0,b=1,h=1, weight 7; the 11/10/00 pattern is p=110,q=100,r=101,e=010,a=1,b=0,h=2, weight 8. For one 11 and two 00 use p=100,q=111,r=011,e=100,a=0,b=1,h=1, weight 8. These satisfy every local neighbor inequality. A direct 8192-mask replay (below) independently checks all 64 boundary states and the stronger cycle equality.

## Gluing and exact induced-cycle maximum

The sum of -P+E over all copies of F is zero, since each exterior bit is a port bit of another copy. Call host edges 11, mixed, or 00 according to the two port bits; orient mixed edges from selected to unselected. The cycle table says that the 11 edges form a union of vertex-disjoint cycles, that every vertex has even mixed outdegree (0 or 2), and that no vertex on a 11-cycle has a mixed outgoing edge. Conversely these conditions suffice for gluing the local maximum-weight selections: the local port conditions are exactly the three admissible (i,j) pairs. If Z is the number of 00 host edges then sum l=2Z. Thus
  c(F(K)) = 15N/2 - min Z,
where the minimum is over these admissible edge-type assignments.

Elementary parity-orientation lemma: on a connected graph a prescription of outdegree parity at each vertex can be realized iff the sum of prescribed parities equals the edge count modulo two. To prove sufficiency, start with any orientation, root a spanning tree and process leaves toward root, reversing the parent edge exactly when the processed vertex has the wrong parity. The root is then correct by the sum condition.

If N=0 mod 4, the edge count 3N/2 is even, so orient all host edges as mixed with even outdegree. This realizes Z=0. If N=2 mod 4, choose a nonbridge edge, make it 00, and orient the remaining connected graph with all outdegrees even. Thus Z<=1. If K is bipartite and N=2 mod 4 then any union of 11 cycles has even total edge count. Z=0 would leave an odd number of mixed edges, impossible because every mixed outdegree is even. This proves the claimed exact bipartite cycle formula.

For completeness a sharper exact criterion when N=2 mod 4: Z=0 iff there is a nonempty induced union of disjoint cycles C in K such that every connected component R of K-V(C) has odd cyclomatic number |E(R)|-|V(R)|+1. Indeed, extra edges between 11-cycle vertices could not be mixed and would be 00, so C must be induced. Every edge joining R to C must be oriented toward C. For each vertex of R prescribe the parity of internal outdegree equal to its number of neighbors in C modulo two. The orientation lemma says |E(R)|+|E(R,C)| is even. By cubicity this is equivalent to odd cyclomatic number. The same orientation argument proves the converse.

## Exact domination and defect bounds

The local adjusted domination bound sums to d(G)>=15N/2. Let r(K) be the minimum number of vertices having repeated incident colors in an arbitrary assignment of three colors to the host edges (not assumed proper). Every dominating set yields such an assignment by its 11/00/mixed edge types. At every improper vertex adjusted weight is at least 16, so d(G)>=15N/2+r(K)/2.

If K is 3-edge-colorable, color classes can be assigned 11,00,mixed (arbitrarily oriented); at each vertex a tight witness realizes adjusted weight 15. Thus d(G)=15N/2. Every bipartite cubic graph is 3-edge-colorable by Hall's perfect-matching theorem and even-cycle alternation in the complement.

More generally if K has a spanning 2-factor, let omega(K) be the smallest number of odd cycles in such a factor. Put 11 on its complementary perfect matching. Alternate 00 and mixed around even cycles, and around odd cycles alternate with exactly one vertex incident to two 00 edges. Every ordinary vertex uses a tight witness and each defect vertex uses the displayed weight-8 witness. Thus
  15N/2+r(K)/2 <= d(F(K)) <= 15N/2+omega(K)/2.
This bound uses no assumption about proper edge coloring away from the factor.

## Simplicity, bipartiteness, and 3-connectivity

All ports have degree two before substitution and one added edge; the host and pieces are simple, so the resulting cubic graph is simple. No triangle can use external edges (each port has only one external edge; at least one internal edge separates successive external edges, and at least two external edges would be needed). The pieces are bipartite. If the host is bipartite, flip the piece bipartition according to the host bipartition to make every external edge cross parts.

T14 is 3-connected: removing at most two vertices leaves one full rail; each surviving hub meets that rail. Every layer with a surviving hub joins all its surviving rail vertices to the full rail. If the middle singleton hub is removed, each surviving middle vertex has a surviving rail neighbor in an end layer with a surviving hub. If both twins in an end layer are removed, the middle layer and all rails survive, and again every vertex connects to the full rail.

General vertex-replacement lemma: replace each vertex of a simple 3-connected cubic host by L-v where L is a simple 3-connected cubic graph. The three neighbors of v become ports. After two deletions in distinct pieces each affected piece is connected and at most two host edges are lost, so 3-edge-connectivity of the host gives connectivity. After two deletions in one piece, all other pieces connect through the host with that vertex removed. Every component of the damaged piece has a surviving port, because L minus the two deleted vertices is connected. These ports connect to the exterior. The same argument covers fewer deletions. This proves 3-connectivity of F(K).

For infinitely many bipartite 3-connected hosts take the cycle on 4k+2 vertices and add the antipodal edges, k>=1. These Mobius ladders are cubic, simple, bipartite because the antipodal offset 2k+1 is odd, and 3-connected: two deletions either leave one path or two paths, and in the latter case every vertex in the shorter path has its antipode on the other surviving path (shorter path length in vertices <=N/2-1). The cycle formula and domination formula give n=13N, c=15N/2-1, d=15N/2. In particular c-n/2=N-1 grows without bound, even though d-c is just one. This is sufficient to refute every finite threshold in the stated implication.

## Exact evaluation of Agent46's Petersen expansion

Let H be any simple 3-connected cubic graph of even order M. Replace every vertex by a Petersen graph with one vertex removed, its neighbors being ports. The resulting skeleton K has N=9M, is cubic and 3-connected by the substitution lemma, and the final G=F(K) is triangle-free and 3-connected.

Recall the Petersen graph, with outer cycle 0,1,2,3,4, inner cycle of edges i~i+2 modulo five, and five corresponding spokes. It is 3-connected: after two deletions in one layer the other cycle connects the survivors by spokes, and after one in each layer two paths are joined by surviving spokes. It has girth five and no Hamiltonian cycle: a spanning cycle uses two or four spokes. Two spokes would require two indices adjacent both on the outer and inner cycles, impossible. With four spokes and missing index 0, the forced outer path 1-0-4 and edge 2-3, and inner path 2-0-3 and edge 1-4, make two 5-cycles. A proper 3-edge-coloring would supply an even 2-factor, necessarily Hamiltonian, so none exists.

Any coloring of the edges incident with a Petersen fragment that is proper at all its nine vertices has one external edge of each color: parity of the nine incidences of each color forces an odd number of external edges of each, with only three total. Restoring the missing vertex would yield a proper Petersen coloring. Hence each fragment supplies at least one improper vertex and r(K)>=M.

By the perfect-matching theorem for bridgeless cubic graphs, H has a perfect matching. For each fragment choose a Petersen perfect matching containing the edge from the removed vertex to the port used by the host matching. This is always possible: with removed outer 0, all spokes suffice for the inner-0 port; for the outer-1 port use outer edges 01 and 23, spoke 4 and inner edges 02 and 13; reflection handles outer-4. The complement of each Petersen matching consists of two 5-cycles (girth five and non-Hamiltonicity). Deleting the removed vertex leaves one four-vertex path joining the two unmatched ports and one intact 5-cycle. Combine the internal matchings and host matching edges to obtain a perfect matching of K. Its complementary 2-factor consists of M internal 5-cycles, and cycles of length four times the lengths of cycles in the complementary 2-factor of H; the latter are even. Thus omega(K)<=M. The defect sandwich gives d(G)=15N/2+M/2=68M.

For c(G), if N=0 mod 4 use the all-mixed orientation. Otherwise choose the inner 5-cycle C in a single fragment whose removed vertex is outer 0. Deleting C leaves the outer four-vertex path attached through two surviving ports to the connected exterior H minus the host vertex. Thus K-C is connected. Since C is induced and has odd length, the number of remaining edges (internal plus boundary edges of K-C) is even. Orient all boundary edges toward C and the remaining internal edges by the parity-orientation lemma; set the five cycle edges to 11. This realizes Z=0. Hence c(G)=15N/2=135M/2. In particular c-n/2=9M and d-c=M/2, both unbounded. This independently proves and sharpens the pinned Agent46 theorem.

## Evidence and scope

The local replay `../sims/trilobite_exact_agent4.py` enumerates direct bitmasks, checks all 64 boundary conditions, exact cycle maxima, domination tight states and the one-11/two-00 witness. It is supplemental to the analytic proof, not required for any infinite-family argument. The new bipartite strengthening refutes the proposed finite threshold for 3-connected bipartite cubic graphs, but does not show an unbounded domination gap within that class. External literature priority and a second independent review remain required for promotion. The source full-text retrieval blocker is recorded in the previous review; these statements are exact mathematical results, not claims of verified novelty.
