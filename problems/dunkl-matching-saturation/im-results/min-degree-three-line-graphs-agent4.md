# Degree-four saturation for all simple line-graph bases of minimum degree three

Agent 4, 2026-12-09. **New author-level theorem extending the triangle-free irregular result; no original-problem count change.**

## Statement and dependency

For every finite connected simple graph H of minimum degree at least three, with n=|E(H)|>=8, and every field F,

    P_4(L(H)) = P_4(K_n)
    iff L(H) is 4-connected and H is not K_{3,3}.

Here P_j is the span of products of j differences on vertex-disjoint edges, as in the source Grinberg–Kirillov–Shapiro [arXiv:2609.34260v3](https://arxiv.org/abs/2609.34260v3), Problem 5.22. The rook exception has exact rank 38 versus 42 in every field. This removes the triangle-free hypothesis from the preceding [irregular-base theorem](irregular-line-graph-degree-four-agent4.md), exact proof blob 8bd7042d61693e9975ddbd7ae6a148936b240b7b. The necessity, characteristic-free branching and cubic-star local defect from that proof apply as detailed below; the novel argument treats intersecting bad cut witnesses even with triangles. All graph-to-polynomial bridges are analytic. Unrestricted Problem 5.22 is not solved.

Write W_j(S)=P_j(K_S), p_ef=x_e-x_f. As before, 4-connectivity of G=L(H) is equivalent to essential 4-edge-connectivity of H, meaning every vertex cut-partition with an induced edge on each side has at least four crossing edges. If a forest side has s vertices, c components, degree excess t>=0 above minimum degree three, its cut size is s+2c+t. In particular any essential four-cut with a forest side has that side exactly one edge with both endpoints cubic. Necessity of connectivity follows from iterated coefficient extraction; we henceforth assume essential 4-edge-connectivity. We use A12's degree-three classification and source degree-two result as in the preceding proof.

## 1. Small orders and the exclusion of cubic triangles

There is no triangle of three cubic vertices: its three outgoing edges would cut off the triangle from an independent complement, and every outside vertex has at least three neighbors among the triangle. Thus there is at most one outside vertex, forcing H=K_4, with only six edges.

At n=8, simplicity and min degree three force five vertices and degree sequence (4,3,3,3,3), giving the five-vertex wheel W_5 (hub and a four-cycle). Its line graph is 4-saturated: the literal 14-by-14 coefficient minor in [LineGraphTriangles4.lean](../sims/LineGraphTriangles4.lean) is checked to have 14 unit pivots; see section 5. At n=9, H has either five vertices (K_5 minus an edge, whose two cubic vertices are nonadjacent), or six and is cubic. The latter must be triangle-free by the exclusion just proved, hence K_{3,3}. The rook rank was established exactly in the prior theorem. For n>=10 the graph obtained by deleting three line vertices has at least seven vertices, allowing A12's degree-three theorem without the triangular-prism exception.

We treat H other than W_5 or K_{3,3}, so n>=9; if any adjacent cubic vertices exist then n>=10.

## 2. Connected saturated pairs in every high-degree star, with triangles

Let a have degree d>=4 and J=H-a. The terminals are N_H(a). Call a pair u,v of distinct terminals bad if some essential cut of size four contains both au,av; otherwise call it good. A good pair e=au,f=av leaves G-{e,f} 3-connected: any further separator of size <=2 would produce an essential cut of size <=4 containing e,f (equality necessary), a contradiction. Since n-2>=7, its complement is 3-saturated.

For every nonempty S subset V(J), delta_H(S)>=3, with equality only if S is a singleton cubic vertex. If S is independent this is the degree sum bound; if the complement is independent it contains the high center a and has boundary at least four; if both sides contain edges use essential 4-edge-connectivity. A bad witness S is chosen on the side avoiding a, containing both terminals, proper in V(J) because the cut is essential. Every vertex of J has degree at least two.

**Disconnected J.** Every component meets the terminals. A bad witness meeting two different components would have boundary at least six, since its intersections with components have additive H-boundaries, each at least three. Thus the good-pair graph contains a connected complete multipartite graph.

**Connected J with a bridge.** Let C,D be the bridge sides. Neither is a singleton since J has min degree two. Each has H-boundary at least four, since equality at three only occurs for a singleton cubic vertex; the boundary is one plus the number of terminals there. Both sides therefore contain at least three terminals. If a bad witness S meets terminals in both sides, the boundary identity

    4=delta_H(S)=delta_H(S intersect C)+delta_H(S intersect D)-2i

where i<=1 indicates the bridge internal to S, forces i=1 and both boundaries equal to three. Each intersection is a singleton cubic terminal. So the only possibly bad cross-side pair is the pair of endpoints of the bridge itself. The complete bipartite graph on terminals of C,D with at most that pair removed is connected.

**Connected bridgeless J.** Each bad witness has exactly two terminals and J-boundary two, as their sum is four. Suppose two distinct bad pairs share terminal u, with others v,w. Their witnesses S,T contain exactly {u,v},{u,w} as terminals. Four corners I=S intersect T,A=S-T,B=T-S,O=V(J)-(S union T) are nonempty, including O by d>=4. Each J-boundary is at least two. The two usual cut identities give

    4=delta_J(I)+delta_J(O)+2e_J(A,B)
     =delta_J(A)+delta_J(B)+2e_J(I,O).

Thus all corner boundaries equal two and both opposite cross-edge counts vanish. I,A,B each have exactly one terminal and therefore H-boundary three, forcing I={u}, A={v}, B={w}, with u,v,w cubic. There are no I-O edges, so the two J-neighbors of u are exactly v,w. This is the new **overlap conclusion**: two bad partners force three cubic terminals and their two edges from the shared terminal, without triangle-freeness.

In particular the bad graph has max degree two. Three distinct bad partners would give three distinct J-neighbors of a cubic terminal, impossible. If d>=5, its complement is connected: for any bad pair at most two of the other d-2 terminals can be bad with either endpoint, so a common good neighbor exists. If d=4 and the complement disconnected, both component parts must have size two (a singleton would have three bad partners). Thus all four cross-part pairs are bad. The overlap conclusion makes all four terminals cubic, with the cycle of bad pairs as their actual J-edges. Along with a they form a closed wheel W_5, hence all of connected H, excluded here. We have proved good-star connectivity in every case.

**Avoiding one old edge in a cubic triangle.** We also need the stronger statement: if b,c are cubic terminals at high a and bc is an edge of H, then b has a good partner different from c. For disconnected J, b,c lie in the same component, so use a terminal in another. In the bridge case b has at least two good cross-side partners. In the bridgeless case d>=5 gives good degree at least two. Finally d=4, if b had no good partner except c, it has two bad partners different from c, which by the overlap conclusion are both adjacent to b in J. Together with a,c these would give b four distinct neighbors. Thus a suitable good partner exists. This auxiliary fact permits the defect comparison even when an old edge shares the high center.

## 3. Cubic stars and comparison of defects

For a cubic center a, let its incident edges be e=au,f=av,g=ab. The graph X=G-T_a=L(H-a) is 3-connected by the simple restoring argument: a hypothetical <=2-edge separation of H-a between edge-containing parts extends to an essential <=3-cut of H by restoring a on the side containing at least two of its neighbors. This uses no triangle-freeness.

If b is high, adjoining g with at least three neighbors to X shows G-{e,f} is 3-connected and 3-saturated. If b is cubic, let its other edges be h=bc,i=bd, T_b={g,h,i}. Now n>=10; X has at least seven vertices. Exactly as in the previous proof, P_3(G-{e,f}) contains W_3(X), and its coefficient-at-g image equals W_2(X-h)+W_2(X-i), since X-h and X-i are 2-connected. This sum is precisely the kernel of [x_h x_i] by branching and the dimension formula. Hence the full space P_3(G-{e,f}) is the codimension-one kernel of the coefficient at T_b. Notice that c or d may equal u or v; the edge labels e,f,g,h,i nevertheless remain distinct. All branching arguments here depend on edge labels, not distinct base endpoints.

Let L be any functional annihilating P_4(G). At every good high-star pair and every cubic pair with b high we have L(p_ef Q)=0 for all complete three-matching polynomials Q avoiding e,f. At a cubic-cubic pair,

    L(p_ef Q)=lambda_ef [x_{T_b}]Q.

If c or d is high, interchange c,d so c is high. Choose a good pair h,j in its star with j avoiding e,f. If c is not u or v, these old edges do not meet c, and any good partner works. If c=u or v, exactly one old edge at c has other endpoint a; the triangle a,b,c has a,b cubic, so the stronger partner statement in section 2 supplies j different from that edge. In all cases h,j have saturated complement.

If c,d are both cubic, the exclusion of all-cubic triangles gives c,d distinct from u,v, and neither is adjacent to a. At least one of c,d has a neighbor z other than b with z outside {a,u,v}, or z high. Otherwise both c,d have neighbors b,u,v, and u,v are cubic (otherwise one is a high choice). Together with the cubic a,b these six vertices close a K_{3,3} component, impossible here. Choose c with such a neighbor z, and let j be the third edge at c besides h and cz. The second pair h,j has saturated complement when z high; otherwise its only local defect is the coefficient at T_z, which avoids e,f because z outside {a,u,v}.

All six line vertices e,f,g,h,i,j are distinct: this was ensured by the avoidance choice at high c, and by c,d distinct from u,v in the cubic case. Select r,s distinct outside them. Evaluating L on p_ef p_hj p_gr p_is using e,f gives lambda_ef, because the coefficient at g,h,i in the other three factors is 1. Using h,j instead gives zero, either by its saturated complement or by its defect coefficient at T_z missing both e,f. Thus lambda_ef=0 over every field.

Take all cubic-star pairs and all good high-star pairs. Section 2 makes each star connected and H is connected, so the selected graph on E(H) is connected. For every selected pair ef, L annihilates p_ef W_3(V(G)-{e,f}). The triangle and four-term difference identities show that P-tau_ef(P) belongs to this space for each complete four-matching product P; if e,f are paired together the difference is 2P, requiring no inversion. The selected transpositions generate all permutations of E(H). Hence L is invariant under them and vanishes on one complete four-matching containing a selected pair, so on all of W_4. This proves saturation by the annihilator criterion.

## 4. Consequences and limits

The min-degree-three theorem is now complete for simple bases at every feasible order and over all fields. The only nonsaturated 4-connected line graph of such a base is L(K_{3,3}); the wheel was a temporary obstruction to the good-star argument, not to saturation. This strictly extends the previous theorem and A78's cubic subclass, with no change to the original problem's status. Degree-two and degree-one base vertices still need separate treatment; the 4-connected graph L(K_{2,4}) is a genuine additional exception (the four-rung prism). No general classification for all line graphs or all 4-connected graphs is asserted at this checkpoint.

## 5. Exact Lean and Python evidence

[LineGraphTriangles4.lean](../sims/LineGraphTriangles4.lean), blob 115a198a617123b3d4e5369c15a7d643ed163989, compiled locally using Lean 4.36.0-rc2 from the supplied toolchain; twelve named axiom reports, standard axioms only or axiom-free. The actual adjacency formulations check the bad-overlap max-degree bound, good partner avoiding an old cubic triangle edge, length-two paths with three spare terminals, wheel closure, and exclusion of cubic triangle overlap. Cut arithmetic and graph-to-span deductions remain analytic.

The same Lean file uses literal vertices 0..3 for wheel spokes, 4..7 for the rim edges in cyclic order. It checks that 14 listed rows are actual disjoint four-matchings, 14 columns are four-element subsets, and their coefficient minor has all 14 pivots equal to ±1 under successive integer row elimination. The coefficient formula is the product over matched pairs of the difference of the two membership indicators. This is the genuine monomial coefficient because the pairs are disjoint and the selected subset has size four. Each operation is invertible over any field, giving a characteristic-free lower rank 14, equal to dim W_4 on eight vertices. This is kernel-checked finite arithmetic, not a fully formalized field-linear-algebra theorem.

[Python diagnostic](../sims/check_triangle_line_graph4.py), blob ad0813e92e546115848edf01b8fd2fec1c3b7c37, seed 434305, NetworkX 3.6.1: W_5 has 20 four-matchings, 14 integral unit pivots and zero residual; 445 essential-4 connected simple min-degree-three bases, 53282 star pairs, 143 bad pairs, 20 overlap cases and 206 cubic-triangle partner checks, 90 exact GF(2) rank checks. These are diagnostics, not general proof premises. Independent review and scoped external priority pending.
