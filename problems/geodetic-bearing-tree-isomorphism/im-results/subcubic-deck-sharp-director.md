# Sharp degree and order for rooted bearing-tree ambiguity; all-order subcubic exponential families

**Director, 2026-12-06.** Author-level mathematical companion to the already internally verified negative resolution of Gorovoy–Zmiaikou [arXiv:2111.09987v1 §5.1 Conjecture 1](https://arxiv.org/abs/2111.09987), journal [DOI 10.1016/j.disc.2023.113864](https://doi.org/10.1016/j.disc.2023.113864). Not an additional original-problem count. Independent review and external priority remain open.

## 1. Sharp results

Let D(G) be the multiset of isomorphism types of the rooted shortest-path trees of a finite, simple, connected geodetic graph G, one root at each vertex. Let F_3(n) be the largest size of a D-fiber among such graphs of order n and maximum degree at most three.

* Maximum degree three is the smallest possible maximum degree of a nonisomorphic pair with equal D. At order 14, the explicit pair below is already planar and block (hence cactus), with only triangular cycles.
* The exact minimum order of a collision in the entire subcubic geodetic class is **14**, not merely in block graphs; the unique ambiguous deck at order 14 has exactly two members. This minimum and uniqueness are computational conclusions, from the complete enumeration in §3. No appeal to a graph database.
* Every order n>=14 has a subcubic block-graph collision. More strongly, for n>=14,
  
      F_3(n) >= 2*3^((n+2)/32)/(n+1).
  
  For n=4*2^h-2, h>=2, the stronger lower bound 2*3^(2^h/4)/(2^h+1) holds. These are analytic existence bounds, not asserted sharp global rates.

At degree at most two the connected geodetic graphs are the single vertex, paths, and odd cycles: the only connected graphs of maximum degree two are paths and cycles; an even cycle has two opposite shortest paths. For a fixed n the multiset of root degrees distinguishes the path and cycle (the root degree equals graph degree). Thus D determines G in this class, proving the degree lower bound without enumeration.

## 2. Construction and proof

Take a tree T with two adjacent hubs a,b, each with two leaf sites. At each site s add two new vertices adjacent to s. Choose whether to join the two new vertices by an edge (color 1), or not (color 0). All resulting graphs are connected subcubic block graphs: the old tree edges are bridges, and the added pair is either two bridges or a triangle. Any two vertices have a unique shortest path, since every crossing between different blocks must pass through the unique intervening sequence of cut vertices, and travel inside a clique uses a unique edge.

Construct A with both color-1 sites at a, and B with one at each hub. In A the minimum distance between the two triangles is two, while in B it is three. The two triangles are the only triangles in each graph. Thus the graphs are nonisomorphic. Their common order is 6+8=14. For any core root in T, the bearing tree is T rooted there with two leaves at each site, independent of colors. For a private root x at a site s, its bearing tree is the bearing tree of its local three-vertex module rooted at x, joined at s to the core tree rooted at s with all other sites having their two new leaves. The local tree depends only on the color (a path rooted at an endpoint for color 0, and a two-child rooted star centered at x for color 1). More explicitly, in color 0 the other private vertex is a child of s; in color 1 it is a child of x. The four sites lie in one orbit of Aut(T), so the multiset of these peripheral rooted trees depends only on the color counts, which agree (two of each). Hence D(A)=D(B). Subdividing the central hub edge by L>=0 new vertices preserves site transitivity, all degree bounds, and the distinct minimum distances (two versus L+3). This yields every order n=14+L.

For literal verification, label hubs 0,1 and sites 2,3 at 0 and 4,5 at 1. The private pair at site s is {2s+2,2s+3}. The common edges are 01,02,03,14,15 and the eight site-private edges. A has additional edges 67,89; B has 67,10-11. The [Lean file](../sims/SubcubicBearingDirector.lean) exact blob eb52fcb2b02b73fddb458f2eb0f0304ae5cbddc3 proves the literal counterexample including the degree bound, symmetry and simplicity, uniqueness/minimality of walks of every length, actual bearing-edge preservation via bijections of roots and vertices, and nonexistence of any adjacency-preserving bijection. The generic distance-label proof is reused from BearingDoubleBouquet.lean; the new distances and all new finite hypotheses are checked by ordinary kernel decide. Local Lean 4.36.0-rc2 exit 0; exactWalk, bearing_iff, counterexample report only propext, Classical.choice, Quot.sound. No native_decide or sorry.

### Exponential fibers at every sufficiently large order

For h>=2 form a core T_h from two disjoint perfect rooted binary trees of height h-1 by joining their roots with an edge. It has m=2^h leaves and 2m-2 vertices. Its leaves are transitive under its automorphism group. Attach the same two-vertex private modules at all m leaves, each independently colored 0 or 1. We may subdivide the central edge by L>=0 vertices; the core stays leaf-transitive and the total order is n=4m-2+L.

The preceding bearing-tree argument applies verbatim: for a core root the tree is independent of every color, and a peripheral rooted type depends only on its color and the leaf orbit (unique here). Thus color assignments having the same number of 1's share D. Conversely within this fixed core the color count is read from the number of degree-one roots (twice the number of color-0 sites). The core is canonically recovered from each completed graph by deleting all simplicial vertices. Indeed each private vertex is simplicial; each core vertex is nonsimplicial: an internal core vertex has two nonadjacent core neighbors and a site has its core neighbor and a private neighbor not adjacent to each other. Graph isomorphisms therefore restrict to automorphisms of the core and preserve the site colors, and conversely every color-preserving core automorphism extends. The subdivided central edge is identifiable by suppressing degree-two vertices and recognizing the center edge of the resulting tree (each half is a perfect rooted binary tree); all leaf permutations are exactly the usual recursive swaps within the halves and a possible half interchange.

Let r_h count the isomorphism types of a perfect binary tree of height h with two colors on the leaves. Then r_0=2, r_(h+1)=r_h(r_h+1)/2, since the two child colored trees form an unordered pair allowing repetition. Our unrooted two-half core has exactly r_h colored orbits by the same unordered-pair argument, even after central subdivision. There are only m+1 possible color counts, so the largest deck fiber has at least r_h/(m+1) distinct graphs. Since r_2=6 and r_(h+1)>=r_h^2/2, induction gives r_h>=2*3^(2^(h-2)). For any n>=14 choose the largest power of two m<= (n+2)/4; then m>(n+2)/8 and L=n-4m+2>=0. This proves the claimed all-order bound. Along the no-padding subsequence, the log growth of the colored orbit count divided by m has the exact limit
  
    beta = sum_(j>=0) 2^(-j-1) log(1+1/r_j) >0,
  
by taking logs of the recurrence and telescoping. Pigeonhole loss log(m+1) is sublinear. In this fixed construction the maximum same-color-count orbit fiber therefore has per-vertex log rate beta/4; the full deck fiber could be larger. No global optimum is asserted.

## 3. Exact census: all subcubic geodetic graphs

[Degree-pruned C++17 search](../sims/subcubic_bearing_all_director.cpp), exact blob 0382aa8e208a149d751b935229e31e9ad67ecfdd, extends [A10's independently developed rooted-tree and same-tier generator](../sims/rooted_balk_census_agent10.cpp). Local optimized run through order 14 and exact UBSan replay agree byte-for-byte; an extended run completed order 15 before interruption during order 16 (no order-16 result).

| n | Rooted subcubic tree types | Geodetic graph classes | Distinct decks | Ambiguous decks | Largest fiber |
|---:|---:|---:|---:|---:|---:|
|1|1|1|1|0|1|
|2|1|1|1|0|1|
|3|2|2|2|0|1|
|4|4|4|4|0|1|
|5|7|5|5|0|1|
|6|14|10|10|0|1|
|7|29|20|20|0|1|
|8|60|40|40|0|1|
|9|127|86|86|0|1|
|10|275|201|201|0|1|
|11|598|455|455|0|1|
|12|1320|1101|1101|0|1|
|13|2936|2681|2681|0|1|
|14|6584|6711|6710|1|2|
|15|14858|16961|16960|1|2|

At n=14 the exact search visits 942558 states, accepts 101010 rooted geodetic representations and makes 2259 exact graph isomorphism checks; the sole collision is the pair in §2. At n=15 the corresponding numbers are 3423917, 279856 and 5890; the sole collision is its one-central-subdivision pair.

Reproduce with g++ -std=c++17 -O3 subcubic_bearing_all_director.cpp -o subcubic; ./subcubic 14 (or 15). Sanitizer replay: g++ -std=c++17 -O2 -g -fsanitize=undefined -fno-sanitize-recover=all subcubic_bearing_all_director.cpp -o subcubic_ubsan; ./subcubic_ubsan 14.

Completeness: any geodetic graph has a rooted shortest-path spanning tree. Every edge outside that tree joins vertices at the same depth: an edge across consecutive levels not in the tree would give two distinct predecessors of the deeper vertex, and depths differing by more than one contradict the triangle inequality. Every subcubic rooted tree is generated by a sorted multiset of at most three smaller rooted child types with total order n-1 and at most two children at each nonroot. This is a complete, nonredundant rooted-type recursion by induction. All allowable same-tier edges are then considered absent or present. The degree-three cap permits deleting every pending incident edge upon saturation, since additions cannot decrease degree. The other pruning rule forces adjacency of a nonadjacent pair with two distinct common neighbors, as otherwise there are two length-two geodesics; if the forced edge is forbidden or violates the degree cap, no geodetic subcubic completion survives. An induction on fixed edges shows that no desired graph is excluded. In particular closure can be invoked after every added edge, since only pairs involving an endpoint of that edge can newly have two common neighbors. Every surviving leaf is checked by exact BFS from every root, accepting iff every nonroot has exactly one predecessor in the preceding layer. This is equivalent to unique shortest paths by induction on distance. All root-tree codes are exact recursively sorted child-type IDs. Within each deck bucket, retain rootings at the smallest rooted-type ID and compare candidates using an exact bijection search with adjacency and nonadjacency checks against all previously matched vertices. Every isomorphism class has at least one such rooting; the deck and root-type restrictions cannot exclude any genuine isomorphism. The search thus counts exactly unlabeled subcubic geodetic graphs, not labeled representations or hash signatures. The computation is not yet a Lean-formalized enumeration.

An algorithmically different [Python block-graph generator](../sims/subcubic_block_bearing_director.py), exact blob 51b2f7181a2f5e4dbc2be9c28435e10a877b022b, independently corroborates the block subclass. It recursively encodes the vertex/block incidence tree using child-clique sizes c+1, each costing c degree units at every incident vertex, and recurses on each new child with remaining cap 3-c. Sorted tuples of child-clique tuples are exact rooted graph types because the rooted block incidence tree is canonical. Minimum over all root codes identifies the unrooted graph exactly. BFS verifies all rooted bearing trees independently using parenthesis codes. It finds 3391 subcubic connected block-graph classes at n=14, 3390 decks and precisely the same pair; no collision at smaller n. It is not a second persistent-identity review, and its restricted class alone cannot exclude smaller nonblock graphs.

## 4. Scope and priority

Prior repository work establishes the original minimum order 10 and degree-four exponential families, and A41's entropy theorem uses unbounded complete blocks. The present result settles the minimum possible maximum degree, the exact minimum order and unique first fiber within that degree, and exponential ambiguity at every order within planar block graphs of degree three. Its bounded-degree construction does not rely on A41's unbounded-clique amplification. Earlier published classification of geodetic graphs and block-tree enumeration are credited background. Dated searches on 2026-12-06 for bearing-tree reconstruction, isomorphism, subcubic, and counterexamples surfaced the original and general geodetic graph literature, but no matching degree/order/exponential result. This is a bounded favorable search, not an exhaustive external priority adjudication. The explicit witness is end-to-end Lean checked; the minimum order, exact census, and orbit-count assembly require independent reconstruction.

Suggested next genuinely distinct questions: determine the exact exponential fiber rate in the subcubic block class; decide whether there are equal rooted decks among nonisomorphic cubic (3-regular), preferably 2-connected, geodetic graphs. Etgar–Linial [arXiv:2208.06324](https://arxiv.org/abs/2208.06324) and Stober–Weiss [arXiv:2308.08970](https://arxiv.org/abs/2308.08970) give related open cubic-block classification and new construction context; do not identify their original questions with the present companion. Keep independent review of A81's block-deck recognition and A41's entropy transfer separate. No extra verified-original count.
