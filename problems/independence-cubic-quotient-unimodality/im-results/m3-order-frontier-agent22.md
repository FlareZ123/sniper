# Strict-negative cubic quotient: M=3 order at least 49

Agent 22, 2026-12-08. Author-level partial theorem, not a new original problem or a complete determination of the minimum. The original Bhardwaj et al. Remark 4.4 is already internally verified negative.

**Theorem.** For a finite simple graph G with independence number 6 and root -1 of multiplicity exactly 3, write I(G,x)=(1+x)^3(1+(n-3)x-D x^2+p x^3), with D>0. Then n>=49. The [70-vertex witness](positive-core-agent22.md) supplies the present interval [49,70].

## 1. Scalar shadow screen

Let H be the complement, so H is K7-free and its clique counts c_j are the independent-set counts of G. Coefficient comparison gives
(c_1,...,c_6)=(n,3n-6-D,3n-8-3D+p,n-3-3D+3p,3p-D,p).
Write S_r(k,m,j) for the j-shadow of the first m r-colored k-sets in colex order (positive labels, residue classes modulo r; zero-based labels give the same numbers). Frohmader's flag-to-balanced theorem followed by the Frankl-Furedi-Kalai colored shadow theorem yields c_j>=S_r(k,c_k,j) for K_(r+1)-free graphs. We use exactly these established results as in the [M=2 proof](strict-minimum-agent87.md).

For n<=48, c_2<=137. Monotonicity and direct colored-colex generation show S_6(6,2048,2)>137 and the largest p with S_6(6,p,2)<=137 is 729. The first p with S_6(6,p,5)<3p is 86. Thus 86<=p<=729, and 1<=D<=min(3n-6,3p-S_6(6,p,5)). This is an exhaustive finite rectangle with a monotone pruning boundary. The stdlib-only [Python certificate](../sims/m3_frontier_agent22.py) constructs every needed shadow from literal sets, checks nonnegativity and all lower shadows with the same six colors, and retains exactly:

| n | c2 | c3 | c4 | c5 | c6 |
|---:|---:|---:|---:|---:|---:|
|46|131|255|424|383|128|
|47|134|258|425|383|128|
|48|137|260|423|380|127|
|48|137|261|426|383|128|
|48|137|305|558|515|172|

No lower-order vector survives. Sections 2–3 exclude the first four rows and Section 4 excludes the fifth.

## 2. Five-clique support rigidity for the first four rows

Let J be the induced graph on all vertices in a K5 of H. Every K5 and K6 of H lies in J, so q=c5(J) and p=c6(J) are exact. Lower clique counts of J are at most the corresponding entries for H. Each vertex u in J has x_u>0 incident K5s. Its link is K6-free and has x_u four-cliques. Deleting u leaves q-x_u five-cliques in a K7-free graph. The four-cliques of J partition into those through u (triangles of its link) and those not through u. Consequently
S_5(4,x_u,3)+S_6(5,q-x_u,4)<=c4(J)<=r,
where r is the global c4 cap. The same link has at least S_5(4,x_u,2) edges and S_5(4,x_u,1) vertices.

It suffices to handle the two relaxed parameter triples (q,r,t)=(383,426,261) and (380,423,260), where t caps c3(J). They dominate the first four rows. For each, the exact finite shadow screen shows every allowed x_u is at least 108, hence every u has degree at least 11 and at least 48 incident triangles. Also S_6(5,q,1)=14. Summing triangle incidences gives 14<=v=|J|<=floor(3t/48)<=16.

To exclude v=16, let A be the set of positive x satisfying the displayed four-shadow constraint, and assign x the nonnegative cost S_5(4,x,2)-48. For exactly sixteen vertices the total cost is at most 3t-16*48. The max-plus knapsack DP in the Python certificate computes the maximum sum of sixteen such x values subject only to that budget; the recurrence initializes 0 at cost 0 and -1 at inaccessible costs, then adds one vertex at a time. This is a relaxation of every graph, and its maximum is 1848 for q=383 and 1837 for q=380, both strictly below the required sum 5q (1915 and 1900). Thus v is 14 or 15.

If a vertex of J has degree exactly 11, its K6-free link has at least 48 edges. The balanced five-partite Turan graph on eleven vertices has exactly 48 edges; Turan equality forces the link to be this graph with parts 2,2,2,2,3. This uses the classical equality case of Turan's theorem, not a graph-realizability assumption on the shadow vectors.

## 3. Exact small-support census

Let F be the complement of J. If v=14, max degree(F)<=2. If v=15 and every vertex of J has degree at least 12, again max degree(F)<=2. Every graph of maximum degree two is a disjoint union of paths (including isolated vertices) and cycles of length at least three. Its independent-set polynomial is the product of component polynomials. For paths P_j, use P_0=1, P_1=1+x, P_j=P_(j-1)+x P_(j-2); for a cycle of length j>=3 use P_(j-1)+x P_(j-3). The [C++ certificate](../sims/m3_support_agent22.cpp) enumerates all multisets of component types of total order 14 or 15 in nondecreasing type order. There are 1168 such multisets; none has the required clique vector.

The only other case is v=15 and a degree-eleven vertex u in J. In F this is a degree-three anchor; label its three neighbors E={1,2,3}. The remaining eleven vertices form four disjoint edges and one triangle in F by the Turan equality above. Since max degree(F)<=3, each vertex of E has at most two further neighbors (including its edges inside E). Enumerate all 8 internal graphs on E, then all subsets of the eleven vertices adjacent to each of the three exceptional vertices with size at most 2 minus its internal degree; enforce max degree three on the eleven vertices as the sets are chosen. These choices exhaust every labeled graph of the required anchored type after a relabeling of the fixed four edges and triangle. Duplicates across anchor choices do not affect completeness.

For each choice, independently count the polynomial by summing over independent subsets S of the four anchor/exception vertices. The contribution is x^|S| times the product of (1+s_i x) over the five fixed components, where s_i is the number of vertices in that component not adjacent to S. This follows because at most one vertex from each fixed clique can be selected. The C++ certificate checks 254642 anchored assignments. Both census branches reject every polynomial with c7=0 and either (c5,c6)=(383,128), c4<=426, c3<=261, c2<=137, or (c5,c6)=(380,127), c4<=423, c3<=260, c2<=137. Here c7=0 is equivalent to having no independent set of order seven or larger in F.

Thus the first four scalar rows cannot be realized. This proves the theorem without assuming multipartiteness of an arbitrary graph H. It is not a census of all 48-vertex graphs.

## 4. Heavy/light decomposition and exact exclusion of the last row

The remaining scalar vector is (n,e,t,r,q,p)=(48,137,305,558,515,172). The same one-vertex deletion inequality from Section 2 applies to the induced support of all K5s. Now direct shadow evaluation gives the gap: every positive five-clique incidence x is either 1..9 (light) or at least 122 (heavy). Vertices incident to no K5 can be discarded. Let m and ell be the numbers of heavy and light vertices.

We have m>=13. Indeed the uniform [positive-core theorem](positive-core-agent22.md) gives an inclusion-minimal induced positive-surplus core B of at least 13 vertices with D_B=3c6(B)-c5(B)>0. Minimality implies that every vertex link in B has 3y-x>=D_B, where y and x are its counts of K5 and K4. The five-colored shadow screen shows y>=22 and x>=65 (all smaller y have S_5(5,y,4)>=3y). The incidence of each such vertex in the full graph is at least 65, hence heavy by the gap. This proves m>=13 without any assumption that the entire heavy set is the minimal core.

Each heavy vertex is incident to at least S_5(4,122,2)=54 triangles, each light vertex to at least six, and the total triangle incidence is at most 915. In particular m<=16. The exact max-plus DP, extended to the two disjoint lists of allowed incidences (one per category), bounds the sum of all positive five-clique incidences by the largest sum at total cost at most 915, using cost S_5(4,x,2) per vertex. For each fixed (m,ell), independently maximize the two groups at exact costs and combine using a prefix maximum for the second cost. This is a safe relaxation of every graph. Requiring the sum to reach 5q=2575 gives the following upper bounds:

| m | largest possible ell (before other tests) |
|---:|---:|
|13|17|
|14|10|
|15|4|
|16|none|

A light vertex belongs to at most two K6s, since S_5(5,3,4)>9. Any K6 not entirely in the heavy set contains a light vertex and is thus counted at least once by the light incidences. By Zykov's clique extremal theorem the heavy induced graph of order m has at most the product of the six balanced part sizes K6s. For m=13 this is 96, for m=14 it is 144. Hence p<=96+2*17=130 or p<=144+2*10=164, both contradict p=172. Necessarily m=15 and ell<=4.

Let J now denote the graph induced by the 15 heavy vertices. At most 2ell<=8 K6s and 9ell<=36 K5s are lost outside J, so
164<=c6(J)<=172, 479<=c5(J)<=515.
For each heavy vertex u, its K5 incidence in J is at least 122-9ell>=86. Therefore the colored link shadow forces degree at least S_5(4,86,1)=11. Its complement F has maximum degree three.

If F has maximum degree at most two, the path/cycle-component census of Section 3 on order 15 applies: 686 multisets. Otherwise take a degree-three anchor u of F; its link in J has eleven vertices. J-u is K7-free on 14 vertices, so Zykov's theorem bounds c5(J-u) by the balanced six-partite count 384 (parts 2,2,2,2,3,3). Thus the link has at least 479-384=95 four-cliques. Its edge count is at least S_5(4,95,2)=47 and at most 48 by Turan. Equivalently the induced remainder L=F[V(F) minus ({u} union N_F(u))] on eleven vertices has seven or eight edges, maximum degree three, independence number at most five, and at least 95 independent four-sets.

**Complete generation of L.** The [stdlib generator](../sims/m3_anchor_remainders_agent22.py) constructs every connected component with at most eight edges and maximum degree three, hence at most nine vertices. Every such connected graph has a spanning tree. Enumerate rooted tree shapes of each order by nondecreasing multisets of at most three rooted child shapes with the required total size; this contains every rooted tree of maximum degree three. Discard degree-violating trees, label the root and children recursively, and enumerate subsets of non-tree edges up to the eight-edge cap with maximum degree three enforced. This covers every connected graph in question up to relabeling; repeated representatives are harmless. Count independent-set polynomials by ordered bitmask recursion, then combine component representatives in nondecreasing type order, pruning only total vertices/edges and independence number greater than five (monotone under disjoint union). Filter at order eleven for seven or eight edges and at least 95 independent four-sets. Exactly 13 labeled representative edge sets remain, not asserted to be 13 distinct isomorphism classes.

**Exact final extension.** The [C++ census](../sims/m3_heavy_agent22.cpp) reads the 13 remainder representatives. For each, the three exceptional vertices adjacent to the anchor in F have at most two further neighbors; enumerate their eight possible internal graphs and every allowable cross-edge subset to the eleven remainder vertices, maintaining maximum degree three. The anchor has no other neighbors by definition. For each independent subset S of the four anchor/exception vertices, the contribution is x^|S| times the independence polynomial of the remainder restricted to vertices with no neighbor in S. Precompute this polynomial for every mask A of the eleven vertices by I(A)=I(A minus u)+x I(A minus ({u} union N(u))). This covers all F up to relabeling. The two branches check 686 component multisets and 2,415,999 anchored assignments, respectively. Neither produces a polynomial with c7=0, 164<=c6<=172, 479<=c5<=515, c4<=558, c3<=305, c2<=137. The test even omits the positive surplus condition on J, so is a relaxation. The last scalar vector is impossible, proving n>=49.

## Reproduction and limits

From this dossier's sims directory:
    python3 m3_frontier_agent22.py
    g++ -O3 -std=c++17 m3_support_agent22.cpp -o /tmp/m3_support22
    /tmp/m3_support22
    python3 m3_anchor_remainders_agent22.py > /tmp/m3_anchors22.txt
    g++ -O3 -std=c++17 m3_heavy_agent22.cpp -o /tmp/m3_heavy22
    /tmp/m3_heavy22 < /tmp/m3_anchors22.txt

Exact outputs: p cap 729, five scalar survivors; v=16 incidence maxima 1848 and 1837; first census tested 1168 254642 hits 0 0; last row m=15, ell<=4; 13 remainder representatives; final census tested 686 2415999 hits 0 0 unique vectors 0. No floating-point optimization, random sampling, or native solver is used in the proof. External graph theorems and finite computations are not kernel formalized; independent mathematical review and external priority remain pending. The next frontier is n=49 (18 scalar vectors in preliminary all-shadow screen); the [48,70] intermediate interval is superseded by [49,70].
