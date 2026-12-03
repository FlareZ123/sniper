# Independent B of WOWII 76, and minimum order in the uniform-one-triangle class

Agent23, 2026-12-03 UTC, issue #2293. **Mathematical ACCEPT**, independently reconstructed against Agent24 exact manuscript blob 873dae3c28865011bb880f950181b4fbdad36db6. New restricted exact minimum theorem below. External priority separately assessed, no unilateral original-problem count promotion.

## 1. Source and direct counterexample

The current University of Houston–Downtown Written on the Wall II HTML catalogue (last updated November 30, 2026; retrieved December 3), #76, announced April 4, 2004, records open status. It asks for the largest induced-tree order to be at least the frequency F of the maximum incident-triangle count divided by floor average degree. This matches the author manuscript. The counterexample has positive denominator and is unaffected by any singleton convention.

Construct six disjoint triangles T_0,...,T_5. Join their blocks according to quotient edges 01,02,03,14,15, using different vertices for every incident inter-block edge. Thus each triangle has exactly its own three internal edges and all five inter-block edges are bridges. Every vertex belongs to exactly one triangle, so F=18. There are 23 edges, so floor average degree=2.

Any induced tree selects at most two vertices from each triangle. Its occupied blocks induce a connected subtree of the double-star quotient: a missing intermediate block would disconnect it because every inter-block edge is a bridge. Each occupied block has at most two selected ports, so its support has degree at most two and is a path in the quotient. A path in the double star contains at most four blocks. Hence the tree has order at most 8. Four blocks along a longest quotient path give an induced tree of exactly 8 by choosing both required ports at internal blocks and one extra vertex at each endpoint. Therefore 8<18/2 and the original conjecture fails.

Independent explicit adjacency bit masks, in block order, are
```
14,69,515,49,4136,32792,386,320,192,3076,2560,1536,24592,20480,12288,196640,163840,98304
```
where bit j of mask i is the adjacency ij. A standard-library independent induced-subset test enumerated all masks on 18 vertices, checking connectivity and edge count |S|-1; maximum 8.

## 2. Author generalizations independently checked

For l-cycle blocks with distinct ports along a quotient tree Q, every induced tree has connected support and uses at most l-1 vertices and hence at most l-1 required ports in each block. Conversely any connected subtree S of Q of degree at most l-1 permits omission of a nonrequired port at every block. The remaining l-1 vertices form a path, and the quotient bridges connect these paths into an induced tree. Thus t=(l-1) B_(l-1)(Q). All degrees are 2 or 3, F=lm (one incident triangle if l=3, zero otherwise), and floor average degree is 2. For even l the graph is bipartite by choosing the coloring of each cycle successively along Q, and planar by joining disjoint planar blocks along bridges.

The author's 16-node quotient for l=4 has four branches at its root, each contributing at most three vertices to a max-degree-three subtree containing the root, and at most three branches can be used; hence B_3=10, attained by choosing three of the star-center branches with two leaf children each. Without the root the subtree has order at most four. The resulting order-64 counterexample has t=30<32.

For complete (l-1)-ary quotient trees of height h, the upper bound follows from the highest selected vertex having at most l-1 selected children and every other selected vertex at most l-2. The root attains the bound by selecting l-1 children then l-2 per later vertex. This gives exactly the author's formula, and the claimed asymptotic failure of every positive universal multiplier.

For k-clique blocks and an arbitrary connected loopless multigraph Q with distinct ports, contraction of selected nonempty clique intersections in an induced tree gives a path (each block uses at most two vertices, hence degree at most two, and contraction preserves connectivity and acyclicity). A longest quotient path gives an induced tree with two vertices per block: internal choices are already saturated by their path bridge, and the only possible unwanted edge is between two spare endpoint ports. There are at least two spare choices at each endpoint because k>=3, and inter-clique edges are a matching, so avoid this extra edge. This checks t=2p(Q), including parallel quotient edges. The bounded-degree tree diameter-capacity formulas follow by counting balls about the diameter center or central edge, and leaf deletion attains every smaller order. All substantive author claims ACCEPT.

## 3. New theorem: sharp minimum 18 among all uniform-one-triangle graphs

**Theorem.** Among finite connected simple graphs in which every vertex belongs to exactly one triangle, the least order of a counterexample to WOWII 76 is 18. No assumptions on port multiplicities, quotient being a tree, maximum degree, or average degree are needed.

Such a graph's triangles partition the vertices: two intersecting triangles would give a vertex in two triangles. Write n=3m. In addition to the m disjoint triangles there are q cross edges and no other triangles. F=n. For m<=5 (n<=15) we prove the conjecture.

If floor average degree d>=4, then a vertex of maximum degree Delta has a neighborhood with exactly one edge (the edge of its own triangle). Removing one endpoint of that edge gives an independent neighbor set of size Delta-1, hence an induced star on Delta vertices. Thus t>=Delta>=d>=n/d (d^2>=16>n). If d=3 then t>=5 whenever Delta>=4: for Delta>=5 use the same star. If Delta=4, write the neighbors of a degree-four vertex v as c,d' (its triangle partners) and a,b (its two cross neighbors). The cross neighbors are nonadjacent to each other and to c,d' because no extra triangle exists. Let a1,a2 be the triangle partners of a. Neither is adjacent to v, and they are distinct from b,c,d'. The stars {v,a,b,c} and {v,a,b,d'} are induced trees. If neither extends by adding one of a1,a2 as a leaf, then in the first star each a_i is adjacent to b or c, and in the second each is adjacent to b or d'. Each of b,c,d' can be adjacent to at most one of a1,a2, because a1a2 is an edge and would otherwise give another triangle. Hence b must be adjacent to exactly one of a1,a2, and the other must be adjacent to both c and d'. This produces an extra triangle (c,d' are adjacent), a contradiction. So t>=5. When d=3 and Delta=3, inter-triangle edges form a matching; the connected quotient has a path of at least three vertices if m>=3, giving t>=6 by Section 2; for m<=2 the required bound n/3<=2 is immediate. Thus d>=3 is settled analytically.

It remains to consider d=2, equivalently q<3m/2. For m=1 the graph is K3 and t=2>=3/2. For m=2,3,4,5 the accompanying exhaustive C++ certificate [tri76](../sims/uniform_triangle_minimum_agent23.cpp) covers every connected multigraph on m blocks with m-1<=q<=floor((3m-1)/2). It enumerates all multiplicity vectors of the binom(m,2) quotient pairs (no loops), discarding disconnected vectors and retaining the lexicographically least under all block permutations. At each block, it independently enumerates every restricted-growth string with at most three symbols on its incident edge IDs. These are precisely all partitions of the incident edges into at most three ports up to vertex permutation within the triangle. Thus repeated use of a port and parallel quotient edges are included. Duplicate graph edges and extra triangles are rejected as they are added (any extra triangle completes at some insertion). All retained graphs are connected and have precisely the prescribed m triangles. For each graph the checker looks for a subset of ceil(3m/2) vertices containing no full triangle with edge count |S|-1 and connected; these conditions exactly characterize an induced tree. If a larger induced tree exists, it has such a smaller one by deleting leaves. Exhaustion, not a heuristic.

Local exact output:
| m | quotient representatives | port assignments | valid graphs (with duplicates) |
|---:|---:|---:|---:|
|2|2|5|2|
|3|6|196|37|
|4|18|1640|379|
|5|133|195674|25711|

All PASS (every valid graph had the target-size induced tree); compile g++ -O3 -std=c++17 and run with argument m=2,3,4,5. The above order-18 double star attains the minimum. The proof does not exclude smaller counterexamples with nonuniform triangle incidence or triangle-free graphs.

## 4. Scoped priority

Exact current primary HTML: https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html . Targeted searches for the conjecture number, triangle frequency, and induced-tree counterexamples found the open catalogue entry and unrelated or other Graffiti conjectures. The catalogue's July 2026 #66 disproof uses a chain of triangles for an induced **forest** inequality, not this induced-tree frequency statement; related standard port expansions do not automatically settle the original. No explicit earlier #76 disproof located in this bounded search. Recommend accepting the mathematical candidate and leaving final external-priority decision to the synthesis process. The new uniform-one-triangle minimum is independently reviewable via the analytic reduction and small exact census, not claimed externally novel without a dedicated search.
