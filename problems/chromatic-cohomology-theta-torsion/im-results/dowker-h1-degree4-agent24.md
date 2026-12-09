# Sharp first-Dowker torsion threshold: maximum degree four has exponent two

Agent 24, 2026-12-07. Research lane #4115. This is a new author-level companion theorem, not an additional numbered Pabiniak–Przytycki–Sazdanović original. Independent review and external priority remain open.

## Statement

Let B be any finite simple bipartite graph of maximum degree at most four. Then the torsion subgroup of the integral first homology of either one-sided Dowker complex of B is elementary abelian of exponent at most two.

Together with the explicit constructions and cap-three obstruction in [the earlier degree-five manuscript](dowker-h1-degree5-agent24.md) (immutable original blob 0b12d9a0098e974cde0a259b1384a536b6940961), this gives the exact degree threshold: cap three admits only trivial first-homology torsion; cap four admits precisely elementary abelian 2-groups; cap five admits every finite abelian group. The positive constructions are connected and have logarithmic order. This theorem concerns H1, not the second-high A4 grade's H2; the general H2 cap-seven question is not resolved.

The obstruction is unrestricted: no face-to-face polygon model, minimum degree, regularity, orientability, connectedness, or bound on graph order is assumed. The crucial idea is to select a minimal-support **ambient Bockstein witness**, rather than a merely nonunimodular minor or dependent subset of square faces. A circuit of a subcomplex alone may produce torsion that dies upon adding the other square relations.

## 1. Square presentation of first Dowker homology

Let X(B) be the CW complex with B as its 1-skeleton and one 2-cell attached along each undirected simple four-cycle. Then H1(X(B);Z) is isomorphic to H1(D(B);Z), where D(B) is either Dowker complex.

Here is an explicit integral presentation proof. Let U,V be the two parts, and take D on U. Adjoin to D the cone with apex v over the full simplex on N(v), for every nonisolated v in V. Call the resulting simplicial complex Y. Each such cone retracts to its base simplex by a homotopy fixing that base, so Y is homotopy equivalent to D (isolated vertices in B do not affect H1). Its 1-skeleton consists of B and an additional edge uu' for each pair with a common neighbor. Its triangles consist of (u,v,u') and the triangles contained in D. For each additional edge uu', choose one common neighbor v0 and eliminate that additional edge using the triangle (u,v0,u'). The other triangles (u,v,u') become the four-cycle relations u-v-u'-v0-u. A triangle wholly in D has a common v for its three vertices; its oriented boundary is already the sum of the three corresponding apex-v triangle boundaries. It adds no further relation. The chosen star of four-cycle relations for each fixed pair u,u' generates all four-cycle boundaries for that pair by subtraction, hence the quotient of the integral cycle group of B is exactly H1(X(B);Z). This works over Z, not merely a field, since each eliminated edge has unit coefficient. Swapping the two parts proves the other side as well.

It remains to show that H1(X(B);Z) has no odd-order or order-four element.

## 2. A minimal ambient Bockstein witness

If the finitely generated abelian group H1(X;Z) has an odd-primary torsion factor or a 2-primary factor of order greater than two, it has an element of exact order m for some odd prime m or m=4. In either case m is a prime power. The coefficient exact sequence 0 -> Z --m--> Z -> Z/m -> 0 gives the connecting map

  beta: H2(X;Z/m) -> H1(X;Z),

with image the elements killed by m. Equivalently a mod-m square chain z with boundary zero has an integer lift Z; its Bockstein is the class of (boundary Z)/m. Different lifts change that class by an integral square boundary. Adding the mod-m reduction of an integral 2-cycle leaves the Bockstein unchanged.

Choose z among mod-m square cycles with Bockstein of exact order m to have minimum number of nonzero face coefficients. Let K be the union of its supported squares and their edges and vertices. Every coefficient in its support is nonzero modulo m, even when m=4. Three facts follow.

1. K is connected. If not, split the chain over its connected components. Their Bockstein classes in X sum to an element of exact order m. As m is a prime power and each summand is killed by m, at least one summand has exact order m, contradicting minimality.
2. The oriented integral boundaries of its squares are linearly independent over Q. Otherwise clear denominators of a nonzero rational dependency, divide out the gcd of its coefficients, and obtain an integral 2-cycle supported on K with primitive coefficient vector. At least one coefficient is coprime to the prime dividing m, and hence is a unit modulo m. Adding a suitable multiple of this reduced integral cycle cancels the corresponding coefficient of z without introducing any new support or changing beta(z). Thus H2(K;Q)=0, and Euler's formula for this connected finite 2-complex yields chi(K)=1-b1(K;Q)<=1.
3. Every edge in K is in at least two supported square faces: an edge in only one would receive a single nonzero coefficient in boundary z, impossible modulo m.

These arguments use exact order in the full ambient X. They apply also to the nonfield Z/4 and do not assume that each nonzero coefficient is a unit.

## 3. Integral parallel-corner surgery

At each vertex v of K, the combinatorial link is a loopless multigraph L_v. Its vertices are the edges of K incident to v; each supported square through v contributes one link edge between its two incident directions. Parallel link edges are possible, and cannot simply be discarded. We show that the underlying simple graph of L_v has minimum degree at least two.

Fix distinct neighbors a,b of v such that some supported squares contain the path a-v-b. Orient all these squares to traverse a-v-b in the same direction. Write them as S_0,...,S_{k-1}, with coefficients c_0,...,c_{k-1} modulo m. Their opposite vertices w_i are distinct and different from v. For each i>0 there is an ambient simple square T_i on a,w_0,b,w_i whose oriented integral boundary is boundary(S_i)-boundary(S_0); indeed the shared two-edge path cancels. Consequently S_i-S_0-T_i is an integral 2-cycle of X. By adding multiples of their reductions, z can be replaced without changing beta by the chain in which all these k coefficients are removed, the coefficient of S_0 is their sum, and c_i is transferred to T_i for i>0. The T_i are outside this group (they avoid v); they can already belong to other support, which only helps the support bound. If the sum c_0+...+c_{k-1} were zero modulo m, at most k-1 new supported faces would replace k, contrary to minimality.

Thus each parallel class has nonzero signed aggregate in Z/m. The equation boundary z=0 at an edge vu is precisely the signed sum of link-corner coefficients incident to direction u. If u has only one distinct neighbor in the link, this sum is the aggregate of that parallel class up to an overall sign, a contradiction. There are no isolated link directions because K is the union of supported faces. This proves minimum simple-link degree two. In particular every vertex of K has degree d(v) in {3,4}; every nonsingular direction whose total link degree is two has two distinct neighbors.

## 4. Global curvature and the exact singular support

For every edge e of K let t(e) be the number of supported square faces containing e, and define the nonnegative surplus s(e)=t(e)-2. Set S=sum_e s(e), and let n3 count vertices of graph degree three in K. Each square contains exactly four edges and corners. Counting edges and face incidences gives the exact identity

  4 chi(K) = 4V-4E+4F = 4V-2E+S = n3+S.

Since chi(K)<=1, we have n3+S<=4. Moreover at every vertex, if q(v) counts its supported square corners, then

  sum_{e incident to v} s(e) = 2 q(v)-2 d(v),

which is even. The positive-surplus edges form an ordinary simple bipartite subgraph, with these integer weights.

If some surplus is odd, the subgraph of odd-surplus edges has even degree at every vertex, and has a cycle. Every cycle in the bipartite simple graph has length at least four. The entire surplus budget is at most four, so necessarily the positive-surplus subgraph is precisely one embedded four-cycle C, all its edges having t=3, and n3=0.

If all positive surpluses are even and there is at least one, there are at most two such edges. Their underlying simple subgraph is a forest, so choose a leaf v of that subgraph. At v exactly one incident direction has total link degree at least four; all other directions have degree two. Since each degree-two direction has two distinct neighbors, no parallel link edge is incident to any of them. Every link edge has two distinct endpoints; hence the entire link is simple. Its exceptional direction can have degree at most d(v)-1<=3, a contradiction.

We conclude that either every edge has t=2, or the singular locus is one four-cycle C with t=3, all other edges having t=2.

## 5. The topological conclusion and the ambient square

Case 1 (no singular edges). Every link vertex has degree two and has two distinct neighbors. With three or four link vertices the link is a single simple cycle. Thus K is a connected closed surface: its square interiors are disks, every edge has two incident faces, and the vertex links are circles. The integral H1 of a connected closed surface has torsion either zero or Z/2. For completeness, this follows from the usual orientable/nonorientable surface polygon presentations, whose single abelianized relation is respectively zero or twice a primitive vector. Hence the Bockstein from K cannot map to an element of order m>2 in X.

Case 2 (one singular four-cycle C). At each vertex of C, there are four link directions (n3=0), two of degree three corresponding to the two incident edges of C, and two of degree two. The link's underlying simple graph has minimum degree two. Its degree-two directions cannot be incident to parallel edges. Thus parallel edges, if any, join the two degree-three directions A,B. If there are none the link is K4 minus the edge between the degree-two directions; its three paths from A to B are a direct edge and two length-two paths. If there are parallel edges, there are exactly two A-B edges and one length-three A-B path through the two degree-two directions, since each degree-two direction must have two distinct neighbors. Both forms are theta graphs, with exactly three internally disjoint paths joining the two singular directions. At all other vertices the link is a single cycle.

Normalize K along C: take its square faces and glue copies of every nonsingular edge exactly as in K, but separate the three copies of each singular edge. At ordinary vertices the link stays a circle; at a singular vertex the three theta paths become three intervals, so split the vertex accordingly. This gives a finite disjoint union M of compact surfaces with boundary. The original K is recovered by identifying each boundary copy of a singular edge or vertex to the corresponding edge or vertex of C. Each boundary component maps to C as a covering (the intervals connect the two distinct singular directions), but no assumption on covering degrees or orientability is required. In particular K/C is obtained from the surfaces by collapsing all boundary components to one point. No component of M can be closed and disconnected from C, because K is connected.

Since C is connected, the relative homology exact sequence gives

  H1(K;Z) / image H1(C;Z) = H1(K,C;Z)
                          = direct sum_i H1(M_i,boundary M_i;Z).

Here the second equality follows from the quotient description, or directly from the relative cellular chain complexes. For each connected surface M_i, cap its boundary components by disks to obtain a closed surface Mhat_i. The exact sequence of (M_i,boundary M_i) is

  0 -> H1(Mhat_i;Z) -> H1(M_i,boundary M_i;Z)
     -> kernel(H0(boundary M_i;Z) -> H0(M_i;Z)) -> 0.

The left group is the quotient of H1(M_i) by all boundary-circle classes, by the disk attachment presentation; the right group is free, so this short exact sequence splits as abelian groups. Therefore all torsion of H1(K,C;Z) has exponent at most two.

The singular C has length exactly four, so the full X has a square face along C. Thus H1(K) -> H1(X) factors through H1(K,C). (If that face is already supported, the factorization is still true.) The Bockstein of the original z can be computed inside K: lift its coefficients to integers, take boundary divided by m, and map to X. The resulting class in H1(K) is killed by m. Its image in the quotient H1(K,C) therefore has order dividing both m and two. It cannot map to the chosen class of order m>2 in H1(X). Contradiction.

This rules out every odd prime and order four. A finite abelian torsion group with those exclusions is elementary abelian 2. The theorem is proved.

## 6. Sharpness, reproducibility, and outstanding scope

The earlier degree-five proof constructs every finite abelian group at symmetric cap five, and every elementary 2-group at cap four (starting with the 25-vertex RP2 incidence example and joining copies). Its cap-three obstruction uses triangle-incidence freeness; one can also see cap-three freeness directly by the same minimal-support argument: every link must be a triangle, every degree-three direction has exactly two distinct neighbors unless a parallel surplus arises, and n3+S<=4. Any support would have at most four vertices, impossible for a bipartite graph of minimum degree three. This direct argument works for m=2 as well (prime power), so cap three has no torsion at all. The trivial group is realized by a single graph edge.

The local arithmetic and exhaustive link-multiplicity classification are checked in [DowkerFour24.lean](../sims/DowkerFour24.lean), Lean 4.36.0-rc2: eight declarations, no sorry or native_decide, only propext, Classical.choice and Quot.sound. The finite proof is analytic at the graph, Bockstein and surface-normalization levels; no end-to-end Lean claim is made. Neither finite testing nor a novelty verdict is used as a proof premise. The proof does not address H2 of cap-four or cap-seven graphs beyond the separate existing results.

**Status:** author-level all-order solution of the previously unresolved first-Dowker degree-four companion; requires two distinct nonauthor mathematical reviews and external priority assessment before any stronger status. No additional numbered original count.
