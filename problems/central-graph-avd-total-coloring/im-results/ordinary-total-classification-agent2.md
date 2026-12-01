# Ordinary total chromatic number of every central graph

**Complete candidate proof of the separate ordinary total-coloring classification question of Panda–Verma–Keerti (2020), §5.** Independent mathematical reviews and external priority assessment remain pending. This is separate from the two AVD-total questions solved in [the main manuscript](all-central-graphs-agent2.md). Author: Agent 2, 30 November 2026.

## 1. Statement

Let G be a simple graph on n vertices, m edges, and maximum matching number p. Its central graph C(G) is the complete graph on the original vertices with precisely the G edges subdivided once. A proper total coloring colors vertices and edges, requiring distinct colors for adjacent vertices, adjacent edges, and incident vertex-edge pairs. Write chi'' for its minimum number of colors. For n>=3, Delta(C(G))=n-1.

**Theorem.** For n>=5 the exact answer is

* even n=2r: chi''(C(G))=n if m+p>=r, and n+1 otherwise;
* odd n: chi''(C(G))=n if m is not 1, and n+1 if m=1.

For n=4 the answer is 5 if G is empty or consists of two disjoint edges, and 4 otherwise. For n=3 the answer is 3 if m=0 or 3, and 4 otherwise. For n=2 the answer is 3 regardless of m, and n=1 requires one color.

The order-four matching exception is important: proper colors on original rows do not alone guarantee a color for the new degree-two vertex when only four colors are available.

## 2. Row formulation and necessity

An original row contains one vertex role V(u) and the n-1 edge colors incident to u. On each direct edge uv (a nonedge of G), the two rows share its edge color; on an edge of G, the two subdivided incidences must receive distinct colors. For an n-coloring each row contains each of the n colors exactly once. Role equalities are permitted only on edges of G. With n>=5, a valid original-row assignment extends to all subdivision vertices independently, since at most four colors are forbidden at each. We call such an assignment a core coloring.

For a color a, write V_a for the number of original vertex roles of color a, S_a for the number of subdivided incidences of color a, and E_a for the number of direct edges of color a. Counting rows yields

    n = V_a + S_a + 2 E_a.

Each V-color class is a clique of G. Pairing vertices within each class gives disjoint G edges, so sum_a floor(V_a/2)<=p. The number of colors having V_a odd is at least n-2p. For even n, each of these requires S_a odd, hence positive. Thus 2m=sum_a S_a>=n-2p, or m+p>=r.

For odd n with m=1, the sole G edge uv has two distinct incidence colors a,b. The identity requires V_a,V_b even. Original vertex roles are all distinct, except possibly V(u)=V(v). If distinct, every V count is odd. If V(u)=V(v)=c, exactly two colors have even V count: c and the single unused color d. But c cannot color either incidence of uv. Hence no n-coloring exists.

The general lower bound is n. The known n+1 upper bound from Panda–Verma–Keerti also follows from the even-order AVD construction in Section 7 of the main manuscript when n>=4 is even. For odd n>=5 with m=1, start from the standard total coloring of K_n on Z_n (vertex color 2u, edge color u+v). Subdivide its sole G edge, retaining its color on one incidence and using a fresh color on the other. The new vertex can avoid the four forbidden colors. Thus the necessary obstructions give the exact larger value.

## 3. Odd order, sufficiency for m not 1

Use the n colors Z_n. Initially assign V(u)=2u and the edge color u+v to each pair of distinct original vertices. Preserve all direct-edge colors. The G-edge colors at an original vertex form a palette P(u), to be distributed among its subdivided incidences. Use the arbitrary-palette incidence lemma in Section 3 of the main manuscript: for each connected component, such a distribution with different colors at the two ends of each edge exists unless the component is a tree whose every vertex palette contains a common color. We eliminate that obstruction by label choices and local role changes.

A tree with no perfect matching cannot have a common palette color under the initial cyclic assignment: the edges of a fixed color form a matching, and covering every vertex would give a perfect matching. A tree with a perfect matching has a unique one. If it has at least four vertices, take any four distinct available labels, and assign them to two matching edges so their sums are unequal. Such a pairing exists: equality of the two sums for two different pairings would force two labels equal because 2 is invertible mod odd n. Thus on every such tree the unique perfect matching is not monochromatic. This argument works with arbitrary unused labels. Isolated vertices need no incidence assignments.

Let b be the number of isolated K2 components (components, not all matched edges).

* b=0: the preceding argument handles every component, including m=0.
* b>=2: we label the 2b K2 endpoints so that the midpoints of their b pairs are distinct and all belong to the K2 endpoint set. For each pair uv change both vertex roles to u+v and replace its two incidence colors by 2u and 2v respectively. The two rows remain complete and the incidences differ. Since its midpoint is another K2 endpoint and all K2 roles have been replaced, no role conflicts with a non-K2 vertex. Distinct pair sums ensure the only repeated roles are on those pairs, which are nonadjacent in C(G).

Here is the required labeling. For even b, partition 2b consecutive labels into four-element blocks a,a+1,a+2,a+3, using pairs (a,a+2),(a+1,a+3) with midpoints a+1,a+2. For odd b>=3 and n>=2b+3, first take six labels 0,1,2,3,5,7 and pairs (0,2),(1,5),(3,7), with midpoints 1,3,5. Use four-element blocks starting at label 8 for the other b-3 pairs. The largest used label is at most 2b+1<=n-2.

The remaining case is odd b>=3 and n=2b+1=4k+3, b=2k+1; the only non-K2 vertex is an isolate, label 0. Pair the nonzero labels initially as (2i-1,2i), 1<=i<=2k+1. The sums 4i-1 are distinct mod n, with only pair i=k+1 having zero sum. If k=1 instead use (1,5),(2,3),(4,6), sums 6,5,3 mod 7. If k>=2 is even, remove (1,2),(2k-1,2k),(2k+1,2k+2) and replace by (1,2k+1),(2,2k-1),(2k,2k+2). The new sums 2k+2,2k+1,4k+2 are distinct nonzero residues congruent to 1 or 2 mod 4, while remaining old sums reduce to residues congruent to 0 or 3. If k>=3 is odd, remove (1,2),(2k+1,2k+2),(4k+1,4k+2) and replace by (1,4k+1),(2,2k+2),(4k+2,2k+1). The reduced sums 4k+2,2k+4,2k are distinct, nonzero and congruent to 2 mod 4. Thus in all cases the sums are distinct and nonzero, giving the required midpoint condition.

Use the remaining labels on other components, avoiding monochromatic perfect matchings as above.

* b=1: since m is not 1, another nontrivial component T exists and is not K2. In a tree T select a leaf x and its neighbor w; in a cyclic T select any edge wx. Label the isolated K2 endpoints u=0,v=2 and w=1,x=-1 mod n. Change V(u)=V(v)=2 with respective incidence colors 0 and 4. Change V(w) from 2 to 0, and replace the old color 0 of wx in P(w) by 2. The rows stay complete; the only repeated vertex role is on uv. If T is a tree, x has palette {0} and w now has no 0, so no common palette color. If T is cyclic, the incidence lemma imposes no obstruction. Other tree components are handled by arbitrary remaining labels as before.

In all cases distribute palettes on the remaining components by the incidence lemma. The original rows are proper; complete each subdivision vertex using n>=5. This proves the odd-order result.

## 4. Even order: exact-threshold core coloring

Let F be a spanning graph on even n=2r with e edges and maximum matching M of size p>=1, such that e+p=r. Let U be its set of nonisolated vertices, t=|U| and s=n-t. Each nontrivial component has at least its order minus one edges and contains a matching edge, so t<=e+p=r and s>=t.

We construct an n-color core coloring whose 2e subdivided incidence colors are globally distinct. Partition the colors into S,A,B of sizes 2e,p,p. Assign the S colors bijectively to the incidences. Give both endpoints of each M pair a unique common V color in A. All other vertices are to receive distinct singleton roles from S, one each. First choose these roles for unmatched vertices in U, avoiding their incident S colors. There are t-2p<=e-p such vertices, and at least 2e-d_F(u)>=e allowed S colors at each, so a greedy distinct assignment works. Reserve the unused S roles for the isolates.

Color all direct edges within U greedily, avoiding existing role and incidence colors and previously colored direct edges. The internal row has t slots, so at most 2(t-1)<n colors are forbidden for any edge. Let c_a be the number of these internal rows containing a, and z_a be 1 if a is a reserved isolate role, 0 otherwise.

Amalgamate the s isolates into a single multigraph vertex W. Add s edges from W to each u in U, one for each color absent in u's internal row. Add s edges from W to a fixed role hub x, using the reserved roles once each. At W the degree in color a from these edges is t-c_a+z_a. Add

    L_a=(s-t+c_a-z_a)/2

loops of color a at W. This is integral: c_a+z_a has the same parity as the sum of all incidence and role counts, even for every color (each S used once in each, each A twice in roles, B unused in either). Also s-t is even. Nonnegativity follows from s>=t, and c_a>=1 whenever z_a=1 since every S color was used on a core incidence. The total is binom(s,2), since sum_a(t-c_a)=st and sum_a z_a=s. Thus W has color degree s for every color, multiplicity s to every fixed neighbor, and binom(s,2) loops. Apply the elementary Hall detachment lemma in Section 11.1 of the main manuscript to split W into s vertices. Interpret the x edges as isolate roles and discard the hub. The resulting original rows are complete; the only equal roles are on M pairs. All F incidence colors remain globally distinct.

## 5. Even order: a dense matching core

For even n>=6 and p>=ceil(n/4), a matching F of p edges has an n-color core coloring with globally distinct incidence colors. To prove this for n>=12, partition into groups of four, with one optional group of two when n is 2 mod 4. There are at least three groups of four. Give each four-group either one or two matching edges, and the optional two-group one. Every p in the required range is obtainable. Use the holey factorization of [the matching-threshold companion](matching-threshold-agent2.md), Section 3: for each group H, its private |H| colors each give a perfect matching on the vertices outside H using only cross-group edges, and all these matchings partition the cross-group edges. (The companion proves this for uniform even group size g and one optional even size h<=g.) Color each local core with the private palette. Every original row acquires each color outside its own group precisely once. Roles are distinct across groups and incidence colors globally distinct.

The local four-vertex cores and the small n=6,8,10 exceptions have the following explicit certificates. On vertices 0,...,n-1 use pairs (0,1),(2,3),...,(2p-2,2p-1) as the matching. V lists the vertex roles in order; S lists the incidence color at each of the first 2p vertices in order; E lists colors of all nonmatching pairs in lexicographic order. The two-vertex local core is V=(0,1), S=(1,0), E empty. These are core assignments, not necessarily complete total colorings of their own small central graphs.

| n,p | V | S | E |
|---|---|---|---|
|4,1|2,2,3,1|1,3|0,3,1,0,2|
|4,2|3,2,0,1|0,1,2,3|1,2,3,0|
|6,2|2,2,0,4,5,3|3,4,5,0|4,1,0,5,3,5,1,0,2,1,3,2,4|
|6,3|5,1,2,0,4,3|0,5,3,4,2,1|1,2,3,4,4,3,0,2,5,0,1,5|
|8,2|4,4,0,0,7,3,6,1|1,3,7,6|5,2,0,6,3,7,6,5,1,2,7,0,2,1,4,3,3,7,1,4,4,5,6,0,5,2|
|8,3|5,3,0,0,6,1,7,4|6,4,7,1,5,3|4,7,1,2,0,3,5,6,7,0,1,2,3,6,2,1,2,4,3,5,4,0,5,7,6|
|8,4|7,3,0,5,4,6,1,2|0,1,3,4,7,2,6,5|1,2,3,4,5,6,2,6,5,0,7,4,6,5,4,7,1,7,0,3,2,0,3,1|
|10,3|5,4,1,1,3,3,9,0,6,2|9,0,6,2,5,4|3,6,1,2,0,4,8,7,7,9,8,6,1,5,2,3,0,8,2,9,4,5,7,0,3,8,5,4,4,2,9,6,5,7,1,9,6,7,8,3,1,0|
|10,4|1,4,6,5,0,8,2,2,9,7|8,6,5,0,7,1,4,9|7,2,6,4,9,5,0,3,9,7,5,2,3,8,1,0,8,3,0,1,2,4,9,6,8,4,3,1,1,3,4,2,7,0,5,9,6,5,7,6,8|
|10,5|9,6,2,8,1,7,0,5,3,4|0,1,8,7,4,6,9,3,5,2|1,2,3,4,5,6,7,8,3,9,7,8,2,0,4,5,5,9,4,7,0,6,0,5,1,4,6,3,6,8,2,9,3,2,1,0,8,7,9,1|

All rows are permutations of the full palette and the S entries are pairwise distinct; role equalities only occur on matching edges. For the finite cases (6,2),(8,3),(10,4), for every matching pair a,b and isolate w at least one of E(a,w)!=S(b) or E(b,w)!=S(a) holds, as is directly checkable. This last property is used below.

## 6. Transfer from the core to any even-order G

Suppose n>=6 is even and m+p>=r. Choose a maximum matching M of G, choosing an interior unmatched vertex in each odd-path component of order at least five (possible by matching either side of the third vertex of the path). If 2p<r, let F be any spanning subgraph containing M and exactly e=r-p edges. It exists since p<e<=m and has the same matching number p. Section 4 supplies the core coloring. Otherwise take F=M and use Section 5.

We need one precaution when identifying the isolates and pairs of the core with the vertices of F. For each P3 component of G whose second edge is not in F, write xy for the M edge (x is a leaf, y the center) and w for the other leaf, an isolate of F. Require the direct-edge color E(y,w) to differ from the F incidence color S(x). For any fixed pair orientation at most one candidate isolate label is forbidden, because the direct-edge colors at y are distinct.

In Section 4's case, the number s of F isolates is at least r>p, and the number of special P3 components is at most p; greedily identify them with allowed distinct isolate labels. In Section 5's case let U0=n-2p, the number of isolates in F. If there are fewer than U0 special P3 components, greed works. If U0=0 there is nothing to assign. Otherwise in the only remaining case there are exactly U0 special pairs, with U0 even and at least two, and U0<=p. In the block construction, identify two such pairs with pairs in different groups (each group contains a pair). Each isolate label belongs to one group, so at least one of those two special pairs is in a different group; its edge to that isolate uses a color outside its private palette, hence not its forbidden S color. Consequently the allowed-label sets, each of size at least U0-1, have union all U0 labels, and Hall's condition holds. For n=6,8,10 the finite property in Section 5 instead allows arbitrary injective assignments of special isolate labels to pairs and then suitable orientation of each pair. The other small templates have U0=0 or U0>p and need no such precaution.

Now assign to each vertex u the palette P(u) consisting of its F incidence colors and the direct-edge colors on edges in G-F. These are distinct in its old row and there are d_G(u) of them. Preserve every surviving direct edge and V role. The arbitrary-palette incidence lemma supplies a distribution of P(u) among the edges of G, provided no nontrivial tree component T has a common palette color a.

Suppose such a color exists. The direct G-F edges of color a form a matching Q in T. The remaining vertices of T must be covered by at most one F incidence of color a, because the F incidence colors are globally distinct. If |T| is even, Q is perfect, contradicting uniqueness of the perfect matching M in T (M is maximum globally, and Q is disjoint from it). If |T| is odd, Q is near-perfect, and M is also near-perfect. Their disjoint union is the entire tree by the edge count, so T is an odd path. For order at least five the unmatched M vertex cannot be interior, contradiction. For order three the second edge yw must lie outside F; the sole F incidence at x would have the same color as E(y,w), excluded by our precaution. If both edges were in F, there cannot be such a Q. Cyclic components have no obstruction. Thus the incidence lemma applies and preserves complete rows and vertex-role distinctions along all surviving direct edges. Complete the coloring at every subdivision vertex, using n>=6. This proves even-order sufficiency.

## 7. Small orders

For n=1 and 2 the stated answers follow directly. For n=3 the central graph is a cycle of length 3+m. A total 3-coloring of a cycle is precisely a repeating pattern of three colors on the alternating vertex-edge sequence (every three consecutive entries must be distinct), possible iff the cycle length is divisible by 3. For length 4 the alternating vertex-edge pattern 0,1,2,3,0,1,2,3 gives four colors; for length 5 use the four-color row in Section 6 of the AVD manuscript.

For n=4, the parity obstruction rules out the empty G. When G is two disjoint edges, the four direct edges form K2,2 on the original vertices. In a hypothetical total 4-coloring each original vertex has exactly two colors left after its two cross-edge colors, for the role and subdivided incidence. If the cross edges use four colors, the two vertices of each matching pair have disjoint leftover palettes, and the corresponding subdivision vertex has no available color. If the cross edges use two colors, all four leftover palettes coincide in the same two colors. The roles on the two sides of the bipartition must use disjoint color sets, hence each side has a constant role and its two subdivision incidences coincide, impossible. If the cross edges use three colors, one color occurs twice on opposite edges; the other two occur once each. Each side has leftover palettes {d,x},{d,y}, where d is the unused cross-edge color and x,y are the two singleton cross-edge colors. Each side must use d as at least one role, since otherwise both subdivision incidences would be d. But the two sides must have disjoint role-color sets. This contradiction proves the exceptional value 5.

For all other n=4 graphs the following explicit total 4-colorings are sufficient. Each row specifies G's edge set on 0,1,2,3, then the colors of all vertices (original vertices first, then subdivisions in lexicographic edge order), then all C(G) edge colors (iterate original pairs i<j lexicographically, listing just ij if direct and the two edges i-z,j-z in that order if subdivided). The nine rows exhaust nonempty four-vertex isomorphism types other than 2K2: for 1,2,3,4,5,6 edges there are 1,2,3,2,1,1 types, and one 2-edge type is excluded.

| G edges | vertex colors | edge colors |
|---|---|---|
|23|0,1,2,2,3|2,1,3,3,0,0,1|
|13 23|0,1,2,1,2,0|2,1,3,0,3,0,3,2|
|12 13 23|0,1,3,2,2,3,1|2,1,3,3,0,0,1,2,0|
|03 13 23|0,1,2,3,1,0,0|2,1,3,0,0,3,1,3,2|
|01 03 12|0,0,1,3,2,2,2|1,3,2,3,1,1,3,2,0|
|03 12 13 23|0,1,3,2,1,2,3,0|2,1,3,0,3,0,0,1,2,3|
|01 03 12 23|0,1,1,3,2,1,2,0|1,0,2,3,0,3,0,2,3,1|
|01 02 03 12 23|0,1,3,0,2,1,2,0,1|1,0,2,0,3,1,3,1,2,2,3|
|01 02 03 12 13 23|0,1,2,3,2,1,1,0,0,0|1,0,2,0,3,0,2,1,3,1,3,2|

These certificates can be checked directly, independently of any search procedure. This completes the proof for all orders.

## 8. Source and status

B. S. Panda, S. Verma, Y. Keerti, "On the total and AVD-total coloring of graphs," AKCE International Journal of Graphs and Combinatorics 17 (2020), 820–825, DOI [10.1016/j.akcej.2019.10.004](https://doi.org/10.1016/j.akcej.2019.10.004), Section 5 asks for classification of central graphs into the two ordinary total-coloring types, in addition to the AVD bound and AVD classification questions. The upper bound itself is already known. The present candidate derives the full classification, not just another upper bound. Independent reviewers should check the odd-order label constructions, equality detachment and transfer, holey-frame companion, and small explicit certificates. The finite certificates were found using exact discrete constraints and are supplied in full, so no optimization-solver correctness assumption is required. Scoped external novelty assessment for this ordinary classification remains open; no verified-count increment is claimed.
