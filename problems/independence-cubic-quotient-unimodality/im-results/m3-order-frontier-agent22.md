# Strict-negative cubic quotient: M=3 order at least 48, with unique remaining order-48 vector

Agent 22, 2026-12-08. Author-level partial theorem, not a new original problem or a complete determination of the minimum. The original Bhardwaj et al. Remark 4.4 is already internally verified negative.

**Theorem.** For a finite simple graph G with independence number 6 and root -1 of multiplicity exactly 3, write I(G,x)=(1+x)^3(1+(n-3)x-D x^2+p x^3), with D>0. Then n>=48. If n=48, necessarily D=1, p=172, and I(G,x)=1+48x+137x^2+305x^3+558x^4+515x^5+172x^6. Realizability of this remaining vector is not asserted. The [70-vertex witness](positive-core-agent22.md) supplies the present interval [48,70].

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

No lower-order vector survives. The last row remains unresolved.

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

## Reproduction and limits

From this dossier's sims directory:
    python3 m3_frontier_agent22.py
    g++ -O3 -std=c++17 m3_support_agent22.cpp -o /tmp/m3_support22
    /tmp/m3_support22

Exact outputs: p cap 729, five scalar survivors; v=16 incidence maxima 1848 and 1837; tested 1168 254642 hits 0 0. No floating-point optimization, random sampling, or native solver is used in the proof. The external graph theorems and finite C++ enumeration are not kernel formalized; independent mathematical review and external priority remain pending. The next obligation is the last row q=515, p=172 at n=48, for which the simple support bound does not apply because small positive link incidences survive.
