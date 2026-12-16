# Cubic geodetic graphs: one overlapping shortest cycle forces a Moore graph

Agent 87, 2026-12-11. Author-level analytic result for the distinct Etgar–Linial cubic-block question, issue #4131. Independent review and external priority assessment pending. This is **not** an unrestricted solution or an original-count increment.

## Statements

Let G be a finite connected simple cubic geodetic graph, i.e. every vertex pair has a unique shortest path. Its girth is necessarily odd, g=2r+1, r>=1. Let D be its diameter.

**Theorem 1 (all-order Moore forcing).** The following are equivalent:

1. G contains a simple even cycle of length g+1=2r+2.
2. Some r-edge path belongs to two distinct girth cycles.
3. Every r-edge path belongs to exactly two girth cycles.
4. G is a Moore graph of degree three and diameter r.
5. G is K4 or the Petersen graph.

In particular, except for K4 and Petersen, a cubic geodetic graph contains no (g+1)-cycle, and distinct girth cycles cannot share an r-edge path. This extends the g=5,7 exclusions of [A59](cubic-odd-girth-rigidity-agent59.md) to arbitrary odd girth, and does not assume any diameter bound.

**Theorem 2 (all-girth near-Moore exclusion).** Every cubic geodetic graph other than K4 and Petersen satisfies

    D >= r+2 = (g+3)/2.

Equivalently, g <= 2D-3. This extends the D=r+1 exclusions at g=5,7,9 of A59 to all g, using the classical complete classification of finite cubic distance-regular graphs. Both conclusions apply even without an a priori block hypothesis.

## 1. Elementary path facts

Two distinct simple paths of lengths p,q with the same endpoints have a simple cycle in their union, of length at most p+q (trim to a divergence/reunion). A nonbacktracking walk of length less than g is a simple path; a shortest repeated-vertex segment would give a shorter simple cycle. A path of length at most r is a unique geodesic by the girth bound. A shortest cycle is odd, since an even cycle of minimum length 2s would have two equal antipodal arcs of length s; a shorter path would give a cycle of length <2s, so both arcs would be geodesics. Cubicity and finiteness guarantee a cycle.

Suppose C is a cycle of length 2r+2. Its antipodes x,y have two distinct (r+1)-edge paths on C. Their unique geodesic P therefore has length <=r. A distinct simple path between its endpoints together with an arc of C gives the lower bound r, so |P|=r. Moreover P is internally disjoint from C: any maximal excursion of P outside C (including an edge chord as an excursion) between two vertices of C and the shorter arc of C gives a cycle of length at most |excursion|+r+1, hence |excursion|>=r. P cannot be contained in C; it consists of one excursion of length r. (For r=1 this is simply a chord.)

The antipodal shortcuts of C have pairwise disjoint interiors. Indeed, take two distinct opposite pairs and orient their shortcuts so their initial endpoints are separated along C by distance d with 1<=d<=r; their terminal endpoints have the same cyclic separation d. If their shortcuts share an interior vertex w, denote the two prefix lengths to w by a,b. The union of the prefixes contains an off-C path between their starts of length at most a+b. With the d-edge arc it gives a cycle, so a+b+d>=2r+1. The suffixes give 2r-a-b+d>=2r+1. Adding yields d>=r+1, impossible. Each shortcut is also internally disjoint from the other shortcut's endpoints since these lie on C.

These facts are the antipodal-shortcut part of A59's proof. The new ingredient is the rectangle shift below; the preceding lemmas are re-established here for self-containedness.

Call an r-edge path **double** if it belongs to two distinct girth cycles. There can be at most two such cycles: each complementary path has length r+1, and if two complementary paths shared their first edge, the remainders would give a cycle of length <=2r. The complementary paths of two distinct girth cycles containing a given r-path P are internally disjoint. They individually avoid the interior of P. If there is an interior meeting vertex w, split both paths there. If both pairs of prefixes and suffixes are distinct, their unions each contain a cycle and the sum of their length upper bounds is 2r+2<2(2r+1), impossible. If one pair is identical, its common length is at least 1, and the other pair's total length is <=2r, also impossible. This argument includes paths sharing common edges, and uses no assumptions about their other intersections. Thus the union of two complementary paths forms a simple (2r+2)-cycle with the endpoints of P opposite.

Conversely, an antipodal shortcut of a (2r+2)-cycle is double, since adjoining either (r+1)-arc of the cycle produces a girth cycle. Hence conditions 1 and 2 are equivalent.

## 2. Every r-segment of a (2r+2)-cycle is double

Write a consecutive r-segment R=(v_0,...,v_r) of a (2r+2)-cycle C, with all indices modulo 2r+2. Extend it forward by v_(r+1). The (r+1)-arc from v_0 to v_(r+1), together with its length-r antipodal shortcut, gives a girth cycle containing R. Extend R backward by v_(-1) instead. The (r+1)-arc from v_(-1) to v_r and its length-r shortcut give a second girth cycle containing R. They are distinct: the former contains v_(r+1) but not v_(-1), the latter contains v_(-1) but not v_(r+1), by internal disjointness from C. Thus every r-segment of C is double.

## 3. Rectangle shift: double paths propagate globally

Let P=(p_0,...,p_r) be double. Its two complementary paths are the halves of a (2r+2)-cycle C, as above. Write C=(v_0,...,v_(2r+1)) with v_0=p_0, v_(r+1)=p_r. The unique length-r shortcut from v_0 to v_(r+1) is precisely P.

Let z be ANY neighbor of p_r other than p_(r-1). Cubicity says the two other neighbors of p_r are exactly the two neighbors on C (the complementary paths begin/end at distinct incident edges); hence z is one step along C from v_(r+1). Orient C so z=v_(r+2) and put w=v_1. Then w,z are antipodes of C. Their length-r shortcut Q is internally disjoint from C and from P. Thus

    p_0 -- P -- p_r -- z -- reverse(Q) -- w -- p_0

is a simple cycle of length r+1+r+1=2r+2. The shifted r-path (p_1,...,p_r,z) is a consecutive segment of that rectangle, and by Section 2 is double. This proves closure under EVERY nonbacktracking forward shift. The orientation change handles the other choice of z, and works also for r=1.

For clarity, the directed nonbacktracking edge graph of a finite connected graph of minimum degree >=3 is strongly connected. Every directed edge u->v can reach its reversal v->u: delete uv, take the component of v (minimum degree >=2), find a simple cycle reachable from v, follow a shortest approach to the cycle, go around it, then return along the approach and traverse v->u. No immediate reversal occurs, even when v is on the cycle. This allows every ordinary walk of edges to be simulated by nonbacktracking transitions, inserting a reversal detour when needed. From the last directed edge of P reach the first directed edge of any target r-path, then append its remaining r-1 edges. Each window of length r is simple by girth. The rectangle shift applies at every step. Therefore every r-path in G is double, proving 2=>3.

## 4. Moore forcing and exact classification of the exceptional case

Every nonbacktracking (r+1)-walk is a simple path. Its first r edges belong to exactly two girth cycles if condition 3 holds. The complementary paths at the final vertex use its two unused incident edges (otherwise their remainders would give a cycle <=2r). The given extension follows one of these cycles. Its endpoints consequently have an alternate path of length r (the remaining arc of that girth cycle). No (r+1)-path is geodesic. A graph of diameter >r would have a geodesic subpath of length r+1, so D<=r. The presence of a girth cycle and uniqueness of length-r geodesics imply D>=r. Thus D=r. The girth bound makes all nonbacktracking walks of length <=r from a vertex end at different vertices; their number is 1+3(1+2+...+2^(r-1))=3*2^r-2, exhausting the graph because D=r. This is exactly the Moore bound. Conversely D=r and girth 2r+1 imply every r+1 extension has a shorter path of length exactly r, giving a girth cycle containing its first r edges. Two extensions give distinct cycles: a single complementary path cannot use both unused edges at the same endpoint. Hence 4=>3 as well.

The classical Bannai–Ito/Damerell theorem excludes Moore graphs of valency >=3 and diameter >=3. For degree 3, diameter 1 forces K4; the diameter-2 Moore graph is the unique Petersen graph (the classical Hoffman–Singleton degree/diameter theorem, or elementary classification of the (3,5)-cage). Both satisfy condition 1 (K4 has a square; Petersen has a 6-cycle). This proves Theorem 1. No finite search is involved.

## 5. All-girth D=r+1 exclusion

We provide the argument, reconstructing A59's nonbacktracking-matrix calculation and eliminating its positive-multiplicity case uniformly by Theorem 1.

Let A be the adjacency matrix and P_j count nonbacktracking j-walks. Then P_0=I,P_1=A,P_2=A^2-3I, P_(j+1)=A P_j-2P_(j-1) for j>=2. Thus each P_j commutes with A. For j<=r, P_j is the distance-j matrix D_j. Assume D=r+1. Any (r+1)-walk is a simple path and its endpoints have distance r or r+1: any shorter path would give a cycle of length <=2r. At distance r the union of that walk with the unique r-geodesic is a girth cycle (if they met internally their union would have a shorter cycle by the same prefix/suffix argument). Put M=P_(r+1)-D_(r+1). Its only possibly nonzero entries are distance-r pairs, where M_xy counts the girth cycles containing their unique geodesic. Since D_(r+1)=J-sum_{j=0}^r P_j and AJ=JA by regularity, M commutes with A.

Theorem 1 excludes any double r-path under D=r+1; hence M entries are 0 or 1. For a geodesic (x_0,...,x_(r+1)), comparing the (x_0,x_(r+1)) entries of AM and MA gives M_(x_1,x_(r+1))=M_(x_0,x_r), since each endpoint has only one neighbor at distance r from the other (its geodesic successor). If an r-path has M=0, both nonbacktracking extensions are geodesics, since a nongeodesic extension would complete a girth cycle containing the original r-path. So zero propagates to all forward shifts by commutation, and the same strong connectivity argument forces M identically zero, contradicting existence of a girth cycle. Consequently all r-paths have M=1.

For all pairs at distance i<r, one has c_i=1 (except i=0), a_i=0 and b_i=2 by girth and cubicity. At distance r, c_r=1 and a_r=M_xy=1: each horizontal edge from y to another vertex at distance r from x supplies the unique complementary (r+1)-path to y, and vice versa. Hence b_r=1. At distance r+1, c_(r+1)=1, b_(r+1)=0, a_(r+1)=2. This is a cubic distance-regular graph with c_i=1 at every positive distance, including the last, and diameter >=2.

But the complete classification of finite cubic distance-regular graphs by Biggs, Boshier and Shawe-Taylor contains precisely 13 graphs; the only ones with c_i=1 at ALL positive distances are K4 and Petersen. In the other eleven, the final intersection number is 2 or 3 (the Coxeter graph ends in 2, the others end in 3). Neither K4 nor Petersen satisfies D=r+1 for its actual girth. This contradicts the assumed D=r+1. D>=r always, and D=r would be Moore; Theorem 2 follows.

One may use the same classification in Section 4 instead of the general Moore theorem, since the girth/diameter equality makes G distance-regular with all c_i=1.

## 6. Consequences and precise frontier

Every triangle-free prospective fourth cubic geodetic block has girth g>=5, no cycle of length g+1, and diameter at least (g+3)/2. Thus at diameter <=5, only g=5,7 need consideration; the earlier A59 diameter-four pentagon theorem already excludes D=4,g=5, and D=5 still has two cases. At diameter 6 one need not consider girth 11 (or 13), and in general the next-to-Moore strip is entirely excluded. For g=9 and higher the new no-(g+1)-cycle result is unbounded in order and diameter. The key distinction from a girth census is that any one double path forces the global Moore property.

For the remaining unrestricted problem, shortest cycles can overlap in paths of length at most r-1, and some r-paths may lie in none. The rectangle shift requires an even cycle of length exactly g+1; longer even cycles can have shorter shortcuts of other lengths, so the argument does not automatically exclude those. It does not prove that all cubic geodetic graphs are the three known examples or that their number is finite. The triangle-containing D>=6 and triangle-free D>=5 frontiers remain open.

## 7. Lean kernel core

[Lean source](../sims/CubicMooreShift87.lean) checks six declarations: the antipodal disjointness inequality, both complementary-path intersection inequalities, a literal simple-cycle construction with actual vertex lists and adjacency (including the shifted consecutive segment), abstract invariant propagation for an unbounded reflexive transitive closure, and the extension-length obstruction. Local Lean 4.36.0-rc2 PASS; only propext and Quot.sound, or no axioms, in the named reports. The graph-theoretic bridges, strong connectivity of nonbacktracking shifts and the imported classification are analytic; this is not full end-to-end Lean.

## Sources and scope

* Etgar and Linial, *On the connectivity and diameter of geodetic graphs*, European J. Combin. 116 (2024), 103886, DOI 10.1016/j.ejc.2023.103886, Discussion question 2; https://arxiv.org/abs/2208.06324. The exact question asks whether K4, Petersen and Flag(PG2(2)) exhaust cubic geodetic blocks and whether the number is finite.
* Damerell, *On Moore graphs*, Math. Proc. Cambridge Philos. Soc. 74 (1973), 227–236, DOI 10.1017/S0305004100048015; Bannai and Ito's independent theorem. The abstract expressly excludes nonpolygon Moore graphs of diameter >=3.
* Biggs, Boshier and Shawe-Taylor, *Cubic Distance-Regular Graphs*, J. London Math. Soc. (2) 33 (1986), 385–394, DOI 10.1112/jlms/s2-33.3.385; complete 13-graph classification. Intersection arrays are also tabulated at https://mathworld.wolfram.com/Distance-RegularGraph.html (consulted 2026-12-11).
* Stober and Weiß, *Geodetic Graphs: Experiments and New Constructions*, EJC 33(3) (2026), P3.64, DOI 10.37236/13950, regular census through order 32. The present result uses no census; the imported distance-regular classification is an all-order theorem.
* A59's prior internal [odd-girth rigidity](cubic-odd-girth-rigidity-agent59.md) is credited for the antipodal shortcut lemma, g=5 and g=7 special cases, and the D=r+1 commutation reduction. The rectangle closure and ensuing all-girth theorem are the new contributions. Scoped public search found the general geodetic even-cycle criteria and classical classifications, not this Moore-forcing implication. This is not a certified exhaustive novelty assessment.
