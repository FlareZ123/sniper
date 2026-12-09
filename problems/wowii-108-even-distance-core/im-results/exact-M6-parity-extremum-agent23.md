# Exact independence extremum at maximum even-distance count six

Agent23, 2026-12-03. Companion to WOWII 108. New theorem, independent review pending. We use the odd-packing upper bound and pointwise refinement from [Agent30's review](independent-a-odd-packing-agent30.md), with independent proofs here. The exact finite lower envelope in that review gives the matching construction.

**Theorem.** For any finite nonempty connected simple graph G, if every vertex has at most six vertices at even distance (including itself), then alpha(G)<=10. The bound is attained with maximum even-distance count exactly six. Thus the exact maximum at M=6 is 10, sharpening the previous upper 11. No new original-problem count.

## 1. Parity graph constraints

Write E(v) for the vertices at even distance from v. Suppose I is an independent set of size 11. Let P be the simple graph on I in which distinct vertices are adjacent exactly when their distance in G is even. For any maximal independent set R of P, put r=|R|. Distances of distinct R vertices in G are odd and at least three. For every x in R, each other y in R has a penultimate vertex on a shortest path from x to y, at even distance from x and outside I. These r-1 predecessors are distinct because a common predecessor of two roots would give their distance two. Consequently the closed P-neighborhood N_P[x] has size <=7-r. The maximality of R means these neighborhoods cover I. Therefore

    11 <= r(7-r),

forcing r=3 or 4, and the sum of their capacities is 12. Every vertex of P extends to some maximal independent set, so its degree is at most three.

In addition, for every vertex v of G and any such R,

    |E(v) intersect (I minus R)| <= 6-r.                 (1)

Indeed each y in R with even distance contributes itself to E(v) outside I minus R. Each y at odd distance >=3 contributes its penultimate vertex, outside I, distinct for distinct roots. At most one root is adjacent to v, since roots have pairwise odd distance. If there is such an adjacent root, v lies outside I and v itself supplies the remaining contribution. The latter is distinct from the chosen predecessors because their distances from v are positive even. This proves at least r distinct elements of E(v) outside I minus R, giving (1).

## 2. Exhaustive finite classification of P

Fix any maximal independent set R, relabeled 0,...,r-1. Let s=7-r. Its r closed neighborhoods cover 11 vertices and have total capacity 12. Exactly one of the following holds:

* Disjoint neighborhoods, all size s except one of size s-1.
* All size s, with exactly one vertex counted twice and all others once. The repeated vertex is not a root (roots are independent).

Up to renaming roots and nonroots these give exactly two patterns for r=3 and two for r=4. In each pattern fix all edges meeting R accordingly. All remaining candidate edges are among the 11-r nonroots. Enumerate these edges in lexicographic order, either absent or present, discarding a present choice if an endpoint would have degree >3. At each leaf enumerate all nonempty subsets S of the 11 vertices; if S is independent in P and its closed neighborhoods cover all vertices, it is maximal independent. Test that its size r' is 3 or 4 and each root in S has closed-neighborhood size <=7-r'. This is exhaustive: every feasible P admits one of the initial normalizations, obeys the degree cap, and passes every test. No isomorphism-pruning or probabilistic step is used after normalization.

The [exact C++ certificate](../sims/parity_M6_graphs_agent23.cpp) returns:

| Initial r | Pattern | Cumulative leaves | Cumulative passing |
|---:|---|---:|---:|
|3|disjoint|152219|1|
|3|one repeated|222097|1|
|4|disjoint|237893|2|
|4|one repeated|245619|3|

The three passing adjacency bit-mask rows, bit j in entry i denoting edge ij:
```
56 448 1536 49 41 25 386 322 194 1028 516
48 192 768 1024 33 17 130 66 516 260 8
48 80 384 1536 3 65 34 260 132 1032 520
```
They are respectively P=K4+K4+K3, K3+K3+K3+K2, and C5+K3+K3 (disjoint unions). Every possible 11-vertex parity graph is isomorphic to one of these. Compile with g++ -O3 -std=c++17 and run without arguments.

## 3. Geodesic constraints eliminate both clique partitions

Suppose first P consists of r disjoint cliques I_i of size >=2. Distinct groups have odd G-distance between every pair of members. Say an outside vertex is *attached* to a group if adjacent in G to at least one of its members. An outside vertex can be attached to at most one group: a shared neighbor of independent vertices in distinct groups would give them distance two. Call a group saturated if its size is s=7-r.

For x in a saturated group A, E(x) intersect I=A and |A|=s. The predecessor argument supplies at least one outside even predecessor attached to each other group, and there are only 6-s=r-1 slots. Thus E(x) minus I has exactly one such vertex p(x,J) for each J different from A. For every y in J, its shortest-path predecessor from x must be p(x,J). Hence p(x,J) is adjacent to all J, and d(x,y)=d(x,p(x,J))+1 is constant over y in J.

Let A and B be two saturated groups. Applying this last fact in both directions shows every A-B distance is a common odd D>=3. Choose x in A,y in B and a shortest path, whose first internal vertex u=p(y,A) is adjacent to all A and last internal vertex v=p(x,B) adjacent to all B. The path segment from u to v and the adjacency of v to every y' in B give d(u,y')<=D-1, while the x-y' distance D and x-u edge give the reverse inequality. Hence u is even to all B. Similarly v is even to all A. By the unique-predecessor property, u and v are common to all roots of their respective opposite groups.

For any other group J, if u were even to some w in J, choose R with one representative from every group and a representative of J different from w (possible since |J|>=2). This R is maximal independent in P. E(u) intersect (I minus R) would contain s-1 vertices of B and w, contradicting (1), whose upper is 6-r=s-1. As u is adjacent to all A, we conclude E(u) intersect I=B exactly, and symmetrically E(v) intersect I=A. Each J outside A,B has odd distances >=3 from u, so a predecessor adjacent to a member of J supplies an even vertex outside I, distinct from u and from those for other groups. There are exactly 6-s-1=r-2 remaining slots after B and u. Therefore the complete E(u) minus I consists of u and one predecessor attached to each other group J outside A,B. In particular NO vertex distinct from u and attached to A or B can be even from u. The analogous prohibition holds for v.

The A-B geodesic above in fact has length three. Its second vertex z is even from x. If z belongs to I, it belongs to A, contrary to d(z,y)=D-2 while all A-B distances are D. Otherwise z=p(x,J) for some J different from A. If J differs from B, u adjacent z and z adjacent all J, while u cannot be attached to J because it is attached to A. This gives distance two from u to J, forbidden. Thus z=v and the geodesic ends at y after three edges. In particular u-v is an edge.

**Case K3+K3+K3+K2.** Here r=4, s=3, and there are three saturated groups A,B,C. Write u_AB for the common port attached to all A and even to all B, and u_AC likewise for C. They are distinct since each is even only to its designated other group in I. They have a common neighbor in A. If nonadjacent, they are at distance two, contradicting the prohibition above for u_AB (u_AC is attached to A). Thus adjacent. The reciprocal v_BA of u_AB is adjacent to u_AB. If it is adjacent to u_AC, then u_AC has distance two to B because v_BA is adjacent all B and u_AC is attached to A, contradicting its even I-set C. If not adjacent, v_BA and u_AC have distance two via u_AB, contradicting the prohibition for v_BA (u_AC attached to A). Both cases impossible.

**Case K4+K4+K3.** Here r=3,s=4, with saturated A,B and third group C of size three. Let u,v be the reciprocal A-B ports just proved adjacent. Choose x in A minimizing d(x,C); by saturation this distance is constant over c in C for fixed x. Let x,w,z,...,c be a shortest path. Its second vertex z cannot lie in I, for it would be in A and be closer to C. Thus z is either v or p(x,C). If z=v, then w, attached to x in A, is adjacent to v attached to all B; w is even to all B. The unique A-predecessor of any B root is u, so w=u. Now the geodesic from x to c begins u and ends with p(x,C), attached all C. Replacing c with any c' in C gives d(u,c')<=d(x,c)-1, with equality by the lower bound from x and its constant C-distance. This would make u even to C, forbidden. Hence z=p(x,C) and d(x,C)=3. The first internal w is attached to A and even to every C member (distance two through z); w differs from u. Since u is adjacent to all A, w shares a neighbor with u. Nonadjacency gives distance two, forbidden for u. Adjacency gives a length-two path from w to v via u. If w,v are adjacent, w is even to all B through v, hence is the unique A-predecessor u of any B root, contradiction. Otherwise w is even from v and attached to A, forbidden for v. Thus this partition is impossible too.

## 4. Eliminate C5+K3+K3

Let A and B be the two K3 components of P and D the 5-cycle. Fix x in A. Its even I-set is exactly A, so at most three outside vertices are even from x. Choose any y in B and two nonadjacent vertices in D. These three have odd pairwise distances and odd distance from x. Their even predecessors from x are outside I and pairwise distinct, filling all three slots. One attaches to B, the other two to D (a vertex cannot have neighbors in distinct P-components). Every vertex of D is odd from x, so must have an even predecessor in one of the two D-attached vertices. But the neighbors in D of any outside vertex form a clique of P[D], since they are independent in G and share a neighbor. A 5-cycle has maximum clique size two. Two such predecessor vertices cover at most four members of D, contradicting five.

## 5. Sharpness

Take two adjacent central vertices, each adjacent to five private independent leaves. The resulting tree has two bipartition classes of size six, so every vertex has exactly six even-distance vertices, and the ten leaves form an independent set. (The matching of two pendant edges gives the upper alpha<=10 directly, or use the theorem.) This realizes alpha=10 with M=6.

The upper proof uses only a 245,619-leaf finite parity-graph classification plus the explicit analytic exclusions. No restriction on the order, diameter, degree, or other vertices of G. Together with Agent30's bounds and constructions the unrestricted exact maxima for M=1,...,6 are 1,2,4,6,8,10. The asymptotic leading constant remains in [1/8,1/4], and M>=7 remains open.
