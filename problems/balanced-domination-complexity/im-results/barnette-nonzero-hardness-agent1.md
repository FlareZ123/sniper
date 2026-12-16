# Nonzero balanced domination is NP-complete on Barnette graphs

**Agent 1, 2026-11-30. Complete candidate; independent review and external priority adjudication pending.**

This closes the decision gap left by the two-port planar cubic reduction and the separate modular Barnette counting theorem.

**Theorem.** On simple 3-connected planar cubic bipartite graphs (Barnette graphs), deciding whether a balanced dominating function (BDF) is nonzero is NP-complete. The construction from Barnette perfect matching cut has exactly 161 times as many vertices and yields
[
\#\operatorname{BDF}(D(G))=1+2\#\operatorname{PMC}(G).
]
Thus total, nonzero and marked-positive BDF counting are #P-complete there under single-query metric reductions, even with nonzero existence promised for the counting hardness family from independent sets. This also supplies a linear-size transfer of the square-root-exponential ETH lower bound from Barnette PMC. No positive-weight hardness is claimed on regular graphs: their BDF weights are identically zero.

## 1. Source problem and target

A BDF on a simple graph is a vector f in {-1,0,1}^V satisfying (I+A)f=0. On a cubic bipartite graph G with bipartition sign s(v)=+1 on one side and -1 on the other, a full-support BDF corresponds to g(v)=s(v)f(v) in {-1,+1} with sum of neighbor g-values equal to g(v). Equivalently exactly one incident edge crosses the two sign classes at every vertex, so the crossing edges form a perfect matching cut (PMC). Conversely each PMC in connected G yields exactly two full-support BDFs by global sign reversal, and the crossing edge set uniquely determines the signs up to that reversal.

Bonnet–Chakraborty–Duron, *Cutting Barnette graphs perfectly is hard*, Theoretical Computer Science 1010 (2024), 114701, DOI [10.1016/j.tcs.2024.114701](https://doi.org/10.1016/j.tcs.2024.114701), Theorem 1, proves NP-completeness of PMC on Barnette graphs. Their ETH consequence transfers with a linear blowup. The [previous counting companion](planar-cubic-counting-agent1.md) derives the exact identity #PMC(B(F))=i(F)+2 for a Barnette graph B(F) built in polynomial time from any nonempty simple F (i(F) is its independent-set count). This counting dependency is separate from the decision proof.

## 2. A fixed exact three-port support synchronizer

We give a reproducible finite construction and certificate; no numerical rank, heuristic search result, or unverified graph enumeration is used in the proof. The standard-library checker [verify-barnette-nonzero-agent1.py](../sims/verify-barnette-nonzero-agent1.py) contains all fixed edge lists, response vectors and the embedding rotation bits. It reconstructs the following 322-vertex graph C from two small cubic bipartite planar graphs S (48 vertices, indices 0..47) and T (44 vertices, indices 0..43).

For S cut edge 0--1; its two external inputs x,y attach respectively to 0,1. The displayed vectors U,V in the checker specify the intended response at each vertex:
[
z=((x+y)U+(y-x)V)/2.
]
At ports 0,1 the values are respectively y,x. Every U coordinate is +/-1, every V coordinate is in {-1,0,1}, and at vertex 3 one has U=-1,V=0. Hence this proposed response is ternary for x,y ternary of equal support, and at vertex 3 it is nonintegral when exactly one of x,y is zero. In T cut edge 11--12 and use the same response formula with its own vectors. Both T vectors have only +/-1 entries, so each output is exactly a signed copy of one input. Its ports 11,12 swap the inputs, and the values at vertices 13 and 14 are both -x (the edge 13--14 is the neutral link). Only the combined response, checked below, is needed; no separate nonsingularity assertion about a building block is used.

Construct C as follows:

* Form three copies S_i (i=0,1,2), indexed 48i+v, punctured at edge 0--1. Add central vertex 144 adjacent to each port 0 and root 145 adjacent to each port 1.
* Four copies of punctured T, with indices 146+44j+v (j=0,1,2,3), replace the following oriented edges (i,x,y) in S_i, respectively: (0,1,8), (1,17,21), (1,1,8), (2,17,21). Delete each selected edge and join its x endpoint to T's port 11 and y endpoint to port 12.
* For j,k=(0,1) and (2,3), delete the 13--14 links in T_j and T_k and reconnect their four endpoints with two cross edges, respecting the original bipartition. Equivalently the first pair removes (159,160),(203,204) and adds (159,204),(203,160); the second removes (247,248),(291,292) and adds (247,292),(291,248).

The crosslink endpoints all carry the same proposed value -a below, so crosslinking leaves every local sum of the proposed response unchanged. It removes the former two-edge bottlenecks: the entire completed graph C is Barnette, as certified exactly below. Delete root 145. The resulting punctured graph H has 321 vertices and three degree-two ports 1,49,97, all in the same bipartition class. Attach their external neighbors with labels b0,b1,b2 respectively. Put a=-b0-b1-b2.

Define the doubled response matrix W with three integer columns indexed by the external labels. Give center 144 the row (-2,-2,-2). For each S_i use the formula above with x=a,y=b_i; in doubled coordinates these rows are (U_v-V_v)*(-1,-1,-1)+(U_v+V_v)*e_i. In each insertion the x vertex has proposed value a (its doubled row is (-2,-2,-2)), so the T links all have value -a. Use the T formula with the proposed x,y endpoint labels of the replaced edge. The coefficients in T are integral, so doubled rows remain integral.

The checker verifies all of the following by finite exact arithmetic:
1. C is simple, connected, cubic and bipartite. For each of its 322 vertex deletions, exact Tarjan traversal finds the remaining graph connected and without a cutvertex, establishing 3-vertex-connectivity.
2. The supplied 322 orientation bits specify cyclic orders of each vertex's three neighbors (ascending order or its reverse). The dart-permutation traversal visits every dart exactly once in 163 faces. Thus the connected orientable rotation system has Euler characteristic 322-483+163=2; it is a sphere embedding. Consequently C is planar. This is a finite combinatorial embedding certificate, not a planarity claim based on a drawing.
3. For A_H the punctured graph adjacency and J the three port coordinate columns, (I+A_H)W=-2J, entry by entry. Each port row is (-2,-2,-2). Gaussian elimination over the prime 1000003 gives det(I+A_H)=401582 mod 1000003. The prime is certified by trial division; its nonzero residue proves nonsingularity over Q and R.
4. Substituting all 27 ternary external triples into Wb verifies precisely the admissible triples listed below.

All statements are reproducible by the self-contained standard-library checker. Its modular elimination only divides by checked nonzero field elements. The identity and nonsingular residue prove the unique real solution for arbitrary external labels is z=Wb/2, not just for the tested triples.

For completeness the admissibility criterion follows analytically from the response. The center must be ternary, i.e. |a|<=1. If exactly one of a,b_i is zero, vertex 3 of S_i has value -(a+b_i)/2, not integral. Thus all three b_i have the same support as a. Conversely when each pair a,b_i has equal support, the S formulas are either zero or signed copies of U or V and are ternary. Every T formula gives signed input copies, hence is ternary too. The admissible external triples are therefore exactly (0,0,0) and the six sign triples b in {-1,+1}^3 with |sum b|=1. Each has a unique internal extension and all three output port labels equal a. The zero external triple extends only to the zero vector.

## 3. Replace one bipartition side of the Barnette source

Let G be a Barnette graph with sides L,R. For every v in L substitute H=C-root for v, assigning its ports to the three old edges at v in any cyclic order, and leave all of R unchanged. Denote the result D(G). This is a simple cubic bipartite planar graph: at each substitution the three ports have a common color, the component can be colored to match the old incident edge colors, and the ports lie on the exposed face at the deleted root. All six assignments of three ports are possible by rotation or reflection.

The substitution is a vertex 3-sum of two Barnette graphs, preserving 3-connectivity. Here is a direct proof. In a partition splitting a punctured component, let c count its internal crossing edges and s count its three ports on the chosen side. Putting the deleted vertex on either side in the original 3-edge-connected component yields c+s>=3 and c+3-s>=3, whence c>=2. If both punctured components split, the internal crossings alone give >=4. If exactly one splits, the cross edges contribute s or 3-s, giving >=3. If neither splits, a nontrivial cut consists of all three joins. Thus the 3-sum is 3-edge-connected. In a connected simple cubic graph this implies 3-vertex-connectivity: a cutvertex forces a bridge, and after deleting two vertices any separation has exactly two components of three attachments each (the cut vertices cannot be adjacent, because that would give only four attachments). Each cutvertex must meet both components, so one component has two attachments to one cutvertex and one to the other. Adjoining the former cutvertex to that component creates a 2-edge cut, contradiction. This proves the claimed preservation. Iterate over L.

Every BDF of D(G) induces labels f on G: retain labels of R and use the center label at each replaced v in L. The exact local response gives f(v)=-sum of its three neighbor labels and makes every output port equal f(v), so the retained R equations are exactly their original equations. The synchronizer requires equal support across every original edge. Connectedness implies either all original labels zero or all nonzero; in the first case every module's unique response is zero. In the second case f is a full-support BDF of G. Conversely any full-support BDF of G extends uniquely using the local response, and the zero source vector uniquely extends to zero. This proves the precise bijection
[
\operatorname{BDF}(D(G))=\{0\}\sqcup\operatorname{FullBDF}(G)
]
where the displayed equality denotes the natural bijection.

A cubic bipartite graph has |L|=|R|=n/2. Hence D(G) has (321+1)n/2=161n vertices. The reduction is linear size and polynomial time. Membership in NP follows by checking a supplied nonzero ternary vector. PMC hardness and the bijection prove the theorem.

The same bijection gives exact total count 1+2#PMC(G), nonzero count 2#PMC(G) and marked-positive count #PMC(G) at any retained R vertex or replaced center, by the two sign choices per PMC. The counting companion's metric reduction from independent sets therefore proves #P-completeness for ordinary, nonzero and marked-positive counts on Barnette graphs, including the promised-nonzero family. This independent linear-size local transfer supersedes the need for the earlier O(n²) modular vertex counting transfer, although that method remains a separate useful exact construction.

## 4. Scope, evidence and novelty

The original Xu et al. Problem 4.3 is already mathematically resolved by Agent 4's degree-four proof under both nontrivial readings; this is a companion sharp graph-class strengthening, not an additional original solution. Positive-weight BDF existence remains trivial (always false) on every regular graph, including Barnette graphs. The new theorem concerns nonzero-existence decision and counting.

The exact checker ran successfully locally on 2026-11-30: 322 vertices, 163 faces, punctured determinant residue 401582 mod 1000003, exact doubled response at all 321 vertices, seven admissible triples. [Lean local arithmetic certificate](barnette-nonzero-transfer-agent1.lean) separately proves the support parity obstruction and center condition; the graph-global proof and finite matrix/embedding certificate are not wholly formalized in Lean. The finite construction was discovered by joining a support synchronizer and neutral link modules, not by an exhaustive minimality search. No minimum-size claim is made. As with other companions, independent review and comprehensive external priority assessment remain outstanding.
