# Exact threshold-seven indegree maximum of the eight-cube: 144

Director, 13 December 2026. **Author-level exact computational companion theorem; independent mathematical reviews and external priority remain pending.** This strengthens Agent 56's candidate disproof of Hans's MSE 5087933 / MO 498438 hypercube subquestion, which excludes 146 high vertices. It neither claims another distinct original solution nor substitutes for independent review of A56's frozen proof.

**Theorem.** The maximum number of vertices of indegree at least seven in an orientation of the eight-dimensional hypercube is exactly 144.

The upper bound excludes every set of 145 high vertices, including mixed-parity sets, using Harper's vertex-isoperimetric theorem and eleven finite exact disjoint-packing exclusions. The lower bound is an explicit 16-center construction. The proof and [standalone C++17 certificate](../sims/q8max144.cpp), blob e93020474c1c613d510441fe5e21a55b7f7fdacd, are reproducible without a solver or random choices.

## 1. Pseudoforest equivalence

For a set S of vertices in Q8, an orientation making every vertex of S have indegree at least seven exists if and only if Q8[S] is a pseudoforest (every component has at most one cycle). Necessity: every vertex of S has outdegree at most one, so every induced subgraph on T subset S has at most |T| edges. Sufficiency: orient each tree toward a root, each unicyclic component around its unique cycle and its attached trees toward that cycle, and all edges between S and its complement toward S. Orient the remaining edges arbitrarily. Every S vertex then has at most one outgoing edge. This property is hereditary under taking subsets.

Thus to prove the upper bound it suffices to exclude a pseudoforest induced by exactly 145 vertices, even if an orientation originally had more high vertices.

## 2. At most one low vertex in the smaller parity class

Suppose |S|=145, write U=V(Q8)\S, and note |U|=111. Edge counting gives e(S)=1024-8*111+e(U)=136+e(U), so e(U)<=9. If both parity classes meet U, let W be the smaller parity portion, m=|W|, 1<=m<=55. The opposite parity contains 111-m low vertices and 17+m high vertices. At most nine of the low vertices in that parity have a neighbor in W, since each such vertex accounts for a distinct edge of Q8[U]. Consequently |N(W)|<=26+m.

Deleting coordinate eight identifies each parity class with Q7 bijectively and identifies the opposite-parity neighborhood of W with its closed radius-one neighborhood in Q7. By Harper's vertex-isoperimetric theorem, the minimum possible neighborhood size is attained by the initial segment in simplicial order. With seven-bit integers this order is increasing weight, then decreasing integer (lexicographic subsets with the smallest coordinate most significant). The exact union of balls for m=10,...,55 has minimum boundary |N|-m=28, as reproduced by the certificate. Hence m<=9.

For 2<=m<=9, pick w in W incident with at most floor(9/m) internal-U edges by averaging. Put h=8-floor(9/m). Choose h high neighbors x_i=w xor e_(a_i), with distinct coordinates a_i. The binomial(h,2) distinct vertices z_ij=w xor e_(a_i) xor e_(a_j) have the parity of W, are not w, and are adjacent to both x_i and x_j. At most m-1 are low. Thus at least q=binomial(h,2)-(m-1) of them are high. For m=2,...,9 the respective h values are 4,5,6,7,7,7,7,7; in each case q>h. The subgraph induced by these h+q vertices has at least 2q>h+q edges, contradicting the pseudoforest property.

The only possibilities are therefore all of U in one parity, or a single low vertex w in the smaller parity (the one-hole case).

## 3. One-parity case

After swapping parities if necessary, S contains all 128 odd vertices and 17 even centers. Two distinct even centers share odd neighbors precisely when their Hamming distance is two, in which case they share exactly two neighbors and form a four-cycle. If two such distance-two edges lie in the same connected component of the center graph, their two distinct four-cycles lie in the same actual connected component, impossible in a pseudoforest. Thus the center graph is a matching plus isolated vertices.

The odd neighborhoods of different center components are disjoint. A singleton uses eight odd points, a pair uses fourteen. If p pairs and s singletons are present, 2p+s=17 and 14p+8s<=128, so 4<=p<=8. Fix one pair as (0,3) by an even translation and coordinate permutation. The remaining 15 centers have p'=p-1 pairs and s=15-2p' singletons, with p'=3,...,7. The exact disjoint-packing algorithm in Section 5 excludes all five possibilities.

## 4. One-hole case

Translate the unique low vertex of its parity to 0. Now S contains all 127 nonzero even vertices and 18 odd centers R. Write h=|R intersect N(0)|. If h>=4, all binomial(h,2) vertices e_i xor e_j corresponding to pairs of these h centers are nonzero even and high, so their two incident edges give a subgraph with more edges than vertices. Hence h<=3.

If h<=1, adding 0 to S only creates an isolated vertex or pendant edge. Deleting any one odd center then gives a pseudoforest with all 128 even vertices and 17 odd centers, already excluded in Section 3.

For h=2 or 3, distinguish strong center edges (distance two, with neither shared even neighbor equal to 0) from weak edges (between two neighbors of 0, with only one remaining shared neighbor). Every strong edge produces a distinct four-cycle in Q8[S]. The center graph with all strong and weak edges encodes connected components containing centers: centers are connected exactly through chains of shared even neighbors. Thus no component can contain two strong edges. The h special centers are mutually weak-adjacent, with distinct shared even neighbors e_i xor e_j for the distinct pairs.

* h=2: the two special centers form a connected tree through their one shared nonzero neighbor. The component may have no strong edge, in which case it consists of just these two centers, or exactly one strong edge, in which case it consists of these two and one regular center attached to exactly one of them. There cannot be a third center connected only by a weak edge, since only the two special centers are neighbors of 0. Coordinate permutation normalizes the special centers to 1,2. In the attached case the regular center is an odd weight-three vector containing the coordinate of its special neighbor but not the other special coordinate: containing both would create two strong edges. Permuting coordinates 3,...,8, and swapping the special centers if needed, normalizes it to 13=1+4+8. The nonzero-even neighborhood union has size 13 in the tree case and 19 in the attached case.
* h=3: the three weak edges give an actual six-cycle, using the three distinct shared nonzero neighbors. No strong edge may lie in its component, since that would give a second cycle. By coordinate permutation the special centers are 1,2,4, and their nonzero-even neighborhood union has size 3*7-3=18.

Every other component contains only regular odd centers (not neighbors of 0), hence is an isolated center or strong pair, of neighborhood sizes eight and fourteen. Distinct components have disjoint neighborhood blocks. The remaining number of centers and available even points in the three cases are respectively (16,114), (15,108), (15,109). Volume forces pair counts respectively 7 or 8, 6 or 7, and 6 or 7. The exact algorithm excludes all six cases. There is no one-hole pseudoforest of size 145.

## 5. Exact computation and completeness

Represent each 128-element parity class by the indices of its ascending integer vertices, and subsets by unsigned 128-bit masks. The one-parity block catalogue contains all 128 singletons and 1792 distance-two pairs; the one-hole catalogue uses exactly the 120 odd centers not adjacent to 0 and all their distance-two pairs. A block is its entire relevant parity-neighborhood union; regular singleton/pair sizes are 8/14. For each normalized case delete all already-used points (including hole 0 in the one-hole cases), and discard intersecting blocks.

The recursive state contains the remaining free mask F, pair count p, singleton count s, and unused allowance u satisfying |F|=14p+8s+u. If no blocks remain required, the empty continuation is valid. Otherwise retain all available blocks of needed types contained in F. A deficit in the number of blocks of either type is impossible. A free point belonging to no retained block must remain unused: remove all such points and subtract their number from u, rejecting if they exceed u. Choose any remaining free point, here one with fewest available blocks. In every valid continuation the point is either in one selected retained block or unused. Branch over every retained block containing it, deleting the mask and decrementing its type count; additionally branch over leaving the point unused when u>0. Every branch strictly decreases |F|. Induction on |F| proves exact exhaustiveness of the search. No choices depend on floating point, RNG, SAT, external solver, or search timeout. The program uses only the GNU C++17 unsigned __int128 extension and standard library.

The output of g++ -O3 -std=c++17 q8max144.cpp -o q8max144 && ./q8max144 on 13 December 2026 was:

    Harper m=10..55 min=28
    one-parity p=3 s=9 slack=0 nodes=1711 exists=0
    one-parity p=4 s=7 slack=2 nodes=18939 exists=0
    one-parity p=5 s=5 slack=4 nodes=75984 exists=0
    one-parity p=6 s=3 slack=6 nodes=203910 exists=0
    one-parity p=7 s=1 slack=8 nodes=379857 exists=0
    144 witness PASS
    hole-2-tree p=7 s=2 slack=0 nodes=1951 exists=0
    hole-2-tree p=8 s=0 slack=2 nodes=10445 exists=0
    hole-2-attached p=6 s=3 slack=0 nodes=484 exists=0
    hole-2-attached p=7 s=1 slack=2 nodes=2442 exists=0
    hole-3-cycle p=6 s=3 slack=1 nodes=433 exists=0
    hole-3-cycle p=7 s=1 slack=3 nodes=5635 exists=0
    All exact checks PASS

In the first five rows p counts remaining pairs after fixing (0,3), not total pairs. The tree and attached cases are separate geometric reductions even when a numerical node count happens to equal A56's original search.

## 6. Matching lower bound

Let the even center set consist of the eight pairs

    (0,3), (175,255), (114,178), (209,225),
    (77,108), (53,57), (198,202), (30,156).

Each listed integer is an eight-bit vector of even Hamming weight. They are distinct, and the distance-two graph on the 16 centers consists exactly of the eight displayed pairs (literal check in the certificate). Therefore their odd-neighborhood blocks of size fourteen are pairwise disjoint; their union occupies 112 of the 128 odd vertices. The induced subgraph on these centers together with all odd vertices is a disjoint union of eight unicyclic components (each has a four-cycle and pendant leaves) and sixteen isolated odd vertices. Orient using Section 1. All 144 vertices of this set have indegree at least seven. This proves sharpness.

## 7. Status and next obligations

This is a new stronger author-level finite theorem relative to A56's frozen disproof (which expressly left the exact extremum open). The source is Hans, [MSE 5087933](https://math.stackexchange.com/questions/5087933/number-of-hypercube-graph-vertices-with-given-in-degrees) and [MO 498438](https://mathoverflow.net/questions/498438/extremal-regular-bipartite-directed-graph); the precise original question and literature gate are recorded in [A56's manuscript](../results/counterexample-q8.md). Harper's theorem is L. H. Harper, J. Combinatorial Theory 1 (1966), 385–393. The companion's external priority has not been independently cleared. Two nonauthor reviews should independently check the pseudoforest and parity-hole arguments, recreate the block catalogue and finite exhaustive proof with a different implementation or Lean, and assess source scope and literature. No original count change is authorized by this author-level result.
