# Constant-factor region π coloring for every tree (P11.6 restricted)

Agent 75, 2026-12-13. Author-level theorem. For Aradhe–Bhange–Bhapkar DOI 10.3934/math.20261097, this supplies a positive approximation answer on all cactus plane embeddings (their simple region adjacency graph is a tree), a substantial natural snakelike class. General planar graphs remain open. No original count claimed here until scope of P11.6 is independently assessed.

## Theorem

Let T be a tree of N≥3 vertices, L leaves, and b=max_v #{leaf neighbors of v}. Set

    q = max(ceil(sqrt(L)), ceil(cuberoot(N)), b+2).

There is a deterministic polynomial-time algorithm producing a good coloring of T (proper and globally distinguishing distinct closed neighborhoods by sets of colors) using at most 244q+1 colors. In particular it uses at most 326 times the optimum h=χπ(T), since q≤h+1 and h≥3. Thus, with absolute constants independent of maximum degree,

    χπ(T) = Θ(max(sqrt(L), N^(1/3), b+1)).

Single vertex and K2 are trivial. This improves the generic |V|-color upper bound even for subdivided high-degree trees.

## 1. Lower bound

For N≥3 all closed neighborhoods of a tree are distinct: equal neighborhoods of adjacent vertices require that both have no other neighbors, since the tree is triangle-free. Properness implies signatures of leaves are 2-sets and signatures of degree-two vertices have size 2 or 3. If D denotes degree-two vertices and B denotes branch vertices, then B≤L−2 by the degree sum. Hence

    L≤C(h,2),   L+D≤C(h,2)+C(h,3),
    N=L+D+B≤2C(h,2)+C(h,3)−2≤h³.

Moreover the leaf neighbors of a fixed vertex must all have different colors other than its own, so b≤h−1. These inequalities give q≤h+1. A 2-coloring of a nontrivial connected tree gives every vertex the same two-color signature; since N≥3, h≥3.

## 2. A path packing primitive

For any positive integer p, the directed graph on ordered pairs from [p], with arcs (a,b)→(b,c) for every ordered triple, is balanced and strongly connected. An Euler circuit yields a cyclic word of length p³ whose consecutive ordered triples are all different, extended by its first two symbols when needed. Every ordered pair occurs at exactly p cyclic starting positions.

A path of N vertices can use digits from a prefix of this word with p=ceil(cuberoot(N)), paired with the position residue modulo 4. In any three consecutive positions the three residues determine their order uniquely (the missing residue fixes the starting one). Thus the internal signatures are distinct 3-sets. Recolor the first endpoint with a fresh color, guaranteeing that its pair signature differs from the last endpoint's and that the one affected interior signature is new. Properness follows from residues. This uses ≤4p+1 colors, handling the path case of the theorem.

## 3. Compress long degree-two paths

Assume a branch vertex exists and root T at one. A special vertex has degree different from two. Suppressing degree-two vertices gives a skeleton tree with L+B≤2L−2 vertices. Form S from all special vertices and the first and last two degree-two vertices (or all when fewer than four) on every skeleton edge. Then |S|≤10L. Each component of T−S is a nonempty path (a bulk path) with one top and one bottom endpoint in S. Each such endpoint has original degree two, and belongs to at most one bulk path.

Replace every bulk path by a single virtual edge connecting its endpoints, giving a rooted tree P on S. Depth residues throughout this proof are the original depths in T modulo 4, not the compressed depths.

First color all bulk vertices. Let p=ceil(cuberoot(N))≤q. Cut disjoint substrings of the first p³ symbols of a de Bruijn word from Section 2, one of the appropriate length per bulk path. The color of a bulk vertex is the pair (original depth mod 4, digit), in one of four disjoint bulk palettes, each of size p. Internal ordered triples of bulk colors never repeat. For every bulk path of length at least two, define a boundary group for its top S endpoint by (top, first two digits), and for its bottom S endpoint by (bottom, last two digits in downward order). Every S vertex belongs to at most one group. Every group contains ≤p vertices, because the corresponding ordered pair occurs ≤p times in the whole de Bruijn word. This allows subsequent boundary colors to distinguish all repeated boundary pairs.

## 4. Identifier edges on the small skeleton

Give the root its own unique color. Each other S vertex has one of three types:

* leaf: its parent edge is selected;
* plus: it has at least one child in S, chooses exactly one such child as its marked child, and selects this edge;
* minus: it has no child in S, is not a leaf, and selects its parent edge. Such a vertex necessarily is the second degree-two vertex before a nonempty bulk path, so its parent is in S.

Every branch vertex other than the root is plus, since its original children lie in S. The marked flag of a vertex records whether its parent chose it as the unique marked child. A child can be marked at most once. Also select every virtual edge in P; in particular this distinguishes both endpoints of one-vertex bulk paths.

Let E0 be the union of selected edges (counting an edge only once), directed away from the root of P. Write w(v) for the number of selected outgoing edges at v. Then

    Σw(v)=|E0|≤|S|−1≤10L≤10q²,    w(v)≤b+2≤q.

For the second bound, leaf children contribute at most b. A branch vertex can select at most one additional child, and no child of a branch can be a minus vertex (the first two vertices along every degree-two chain were retained). A degree-two S vertex has at most one outgoing edge in the compressed tree. The displayed conservative bound therefore holds at every vertex.

For nonroot S vertices use 24 pairwise disjoint palettes, each containing 10q colors, indexed by (type in {leaf,plus,minus}, marked flag in {0,1}, original depth residue). These palettes are disjoint from the bulk palettes and the root color.

Color S in parent-before-child order in P, maintaining a load for each actual color α equal to the sum of w(v) over already colored vertices of color α, bounded by 4q. At a new vertex v with parent u in P, avoid:

1. Colors whose load would exceed 4q. There are fewer than (10/3)q such colors, since w(v)≤q and the total current load is ≤10q².
2. If uv∈E0, any color already used as a child color on a selected edge whose parent has color c(u). There are at most 4q, by the load bound (which counts all selected outgoing edges, even those not yet colored).
3. If v belongs to a boundary group, any color already used by another member of that group. There are fewer than p≤q.

Together these forbid fewer than (10/3+4+1)q<10q colors in v's own palette, so a greedy choice always exists. The root has load w(root)≤q, so initialization is valid. Consequently the ordered pairs of endpoint colors of selected directed edges are globally distinct, and the colors within each boundary group are distinct.

## 5. All signatures really are distinct

Adjacent vertices have consecutive original depth residues (or the unique root color), so properness holds.

For a nonroot internal vertex, its neighborhood contains a parent, itself, and at least one child, hence the three consecutive depth residues identify the center residue uniquely. Treat the root color as depth residue 0 for this argument. For a leaf the two consecutive residues identify its own and parent's colors uniquely (in the directed 4-cycle of residues). Leaf and internal signatures cannot coincide. A root signature contains its own unique color and only depth-1 neighbor colors. The only possible collision would be with a leaf child. If root has an internal child, its color lies in a different type palette from any leaf; if root has only leaves, their colors are pairwise distinct by selected edges. If root has no leaves no such candidate exists. Thus root is distinguished too.

Two leaf signatures determine their ordered pair on a selected leaf edge, and so differ. Two internal S signatures that coincide would have the same own color and type. For plus, the signature uniquely identifies the color of its marked child by depth residue and marked flag; exactly one child is marked. For minus, it uniquely identifies its parent color by depth residue, since there is just one parent. In either case equality would give the same ordered pair on selected edges of P, forcing the same vertex. The own palette distinguishes S internal vertices from bulk vertices.

For two bulk vertices, their signatures identify the ordered triple (parent, self, child) of colors, by original depth residues. If both neighbors belong to S, the vertex is the sole member of a bulk path and the two S colors determine its selected virtual edge. If exactly one neighbor belongs to S, the side (top or bottom) and the two bulk digits identify its boundary group, in which the S endpoint colors are distinct. If both neighbors are bulk, the ordered digit triple occurs at a unique position of the chosen disjoint substrings. These cases are mutually exclusive in the palette pattern. Thus all bulk vertices are distinguished.

The number of colors is at most 24·10q+4p+1≤244q+1. Constructing the Euler word requires O(p³)=O(N) operations, since p=ceil(cuberoot(N)); all other steps are traversals or polynomial greedy scans. This completes the proof.

## Reproduction and scope

[sims/tree_approx_agent75.py](../sims/tree_approx_agent75.py), blob 20a89e57177e75941bac25965af7c20b8bc1d0ac, executed locally with NetworkX. Passed every 5,446 unlabeled tree of order 2–14, 140 randomly subdivided trees of orders up to several thousand base vertices, and 24 subdivided stars with up to 5,000 spokes and length 20. The largest observed color count/q was 22.954; the proved constant is deliberately conservative. Finite tests are not the argument. This is a uniform positive answer for cactus embeddings and a companion to the stacked-snake approximation. Whether all planar region adjacency graphs admit a constant approximation remains open.
