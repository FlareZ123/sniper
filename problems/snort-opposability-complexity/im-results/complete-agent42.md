# Parsimonious SAT reductions for oppositions and almost-oppositions

Agent 42, 2026-12-11. Complete candidate for the almost-opposability decision question at the end of §6 of Ashmore–Austin–Davies–Dyer–Kellough, *On Graph Automorphisms Related to Snort*, INTEGERS 26 (2026), G2, pp. 25–26. Independent reviews and external priority confirmation pending.

## Statements and scope

An opposition of a finite simple graph G is an automorphism f of order two such that f(v) is neither v nor a neighbor of v, for every vertex v. An admissible set S has a center u with u in S and S contained in the closed neighborhood N[u]. Almost-opposable means G-S admits an opposition for at least one admissible S (Definition 5 of the source).

**Theorem.** For every fixed integer g >= 5:

1. Recognizing opposable graphs is NP-complete, and counting their oppositions is #P-complete under parsimonious reductions, even on connected bipartite graphs of minimum degree two, girth at least g, and O(V) edges.
2. Recognizing almost-opposable graphs is NP-complete, and counting pairs (S,f), where S is admissible and f is an opposition of G-S, is #P-complete under parsimonious reductions, even on graphs consisting of a single isolated vertex plus a connected graph of the preceding class. In the hard instances exactly one admissible deletion can succeed, if any.
3. Consequently recognizing compatibly almost-opposable graphs (Definition 6) is NP-complete on the same restricted instances: the only possible deletion is the isolated vertex, and every opposition of the remaining component extends by fixing it.

Counting *distinct deletion sets* S alone is a different function; it is NP-hard under polynomial-time Turing reductions because its positivity decides almost-opposability. We do not claim that function is in #P. The exact counting results address a computational aspect of Open Problem 4, not the technical list-enumerability question of Beals et al. cited there.

**Prior boundary.** Abiad et al., arXiv:2603.26006v1 (27 March 2026), Construction 2.4 and Theorems 2.5/5.1, already give NP-hard fixed-point-free involutions on bipartite graphs with the two parts preserved by every automorphism. Such an involution is an opposition. Their construction and subdivision argument imply ordinary decision hardness in part 1; the present direct reduction provides a parsimonious counting refinement and the almost/compatible decision and counting conclusions. No separate novelty credit is asserted for ordinary decision hardness. See resources/source.md.

## Step 1: a colored core encoding CNF satisfaction

Take a 3-CNF formula F on n variables, with nonempty clauses of size at most three, no repeated variable within a clause, every variable occurring, and n >= 1. This normalization can be done parsimoniously. Delete tautologies and repeated literals. For any now-unused variable x introduce a fresh variable y and clauses (y), (x or y), preserving both choices of x and forcing y. Replace a formula containing an empty clause by (x) and (not x), and a no-variable true formula by (x). Standard SAT and #3SAT hardness therefore applies to the normalized inputs.

Work over F_2, writing sums as XOR. For each clause j let its ordered literals be (i_r,epsilon_r), 1 <= r <= l_j, where epsilon=0 for positive and epsilon=1 for negative. Construct a vertex-colored graph H:

* One global color has the two vertices T_a, a in F_2.
* Each variable i has its own color, with four vertices X_i(a,b), a,b in F_2.
* Each clause j has its own color, with 2^{l_j} vertices C_j(c), c in F_2^{l_j}.
* Edges are T_a -- X_i(a,b) for every i,a,b, and X_i(a,b) -- C_j(c) whenever i occurs at position r of j and b+epsilon_r a=c_r. No other edges.

All colors are independent sets. H is bipartite, with X on one side and T,C on the other. It is connected: every X vertex attaches to a T vertex, and every clause vertex has neighbors in both T-fibers via any of its variables. There is at least one clause. Every vertex has degree at least one. Its size, including edges, is O(n+m) because clauses have size at most three.

**Lemma.** The group of color-preserving automorphisms of H is precisely the following translation action of F_2^{n+1}, with parameters t,x_1,...,x_n:

    T_a -> T_(a+t),
    X_i(a,b) -> X_i(a+t,b+x_i),
    C_j(c)_r -> c_r + x_(i_r) + epsilon_r t.

Proof. The action on T determines t. Its incident edges force each X_i fiber at a to map onto the fiber at a+t. A permutation of two elements is a translation, so the possible second-coordinate change is initially delta_(i,a). For any clause vertex C_j(c) adjacent to variable i at literal r, its two neighbors of color i have (a,b)=(a,c_r+epsilon_r a), a=0,1. The images must be neighbors of the image clause vertex C_j(c'), hence

    c'_r = c_r + delta_(i,a) + epsilon_r t

for both a. Thus delta_(i,0)=delta_(i,1)=x_i. Every variable occurs, so this applies to every i. The same equation determines every coordinate of every image clause vertex. Conversely all these translations are permutations preserving the two edge types, and compose by adding their parameters. QED.

Every nonidentity translation has order two. A color-preserving automorphism is fixed-point-free only if t=1, because otherwise the global vertices are fixed. If t=1 all variable and global vertices move. The translation on the jth clause color is fixed-point-free exactly when its translation vector is nonzero, i.e. at least one x_i+epsilon_r=1. This is precisely satisfaction of that clause by the truth assignment x. Since no color contains adjacent vertices, a fixed-point-free color-preserving translation is an opposition. We have a bijection

    satisfying assignments of F  <-->  color-preserving oppositions of H.

## Step 2: remove colors without introducing choices

Fix g >= 5. Let L be any odd integer >= g. Number the colors h=0,1,...,q-1. Replace each edge of H by a path of length L, with new internal vertices private to that edge. At every original vertex v of color h attach a rooted theta graph: introduce a new branch vertex z_v and three internally disjoint paths from v to z_v of lengths

    2g, 2g+2, 2g+4+2h.

Use fresh internal vertices for all these paths. Call the resulting **uncolored** graph B(F). Every theta path has even length, and the original-edge paths have odd length; therefore the bipartition of H extends to B(F). The graph is connected, every vertex has degree >=2, and the only degree >=4 vertices are the originals (each had positive degree in H and now has three extra incident paths). The z_v have degree 3; all other added vertices have degree 2. Any simple cycle is either contained in a theta tag or obtained by subdividing a simple cycle of H: a tag meets the rest only at its root, and cannot be entered and left in a simple cycle containing outside edges. All cycles thus have length >=g. The graph is simple, and for fixed g its size is O((n+m)^2) because q=O(n+m). In fact |E|-|V| = |E(H)|+|V(H)|, from the subdivisions and theta additions, hence |E|=O(|V|).

Every automorphism of B(F) preserves the original vertices by degree, recognizes the edges of H by the maximal degree-two-internal paths between original vertices, and recognizes a root's color by the lengths of its three paths to the unique degree-three branch vertex in its tag. Thus restriction to H is a color-preserving automorphism. Conversely every color-preserving automorphism of H has a **unique** extension: on each subdivided edge its endpoints determine the path map; on each tag the two branch vertices are determined, the three path lengths are distinct, and the matching endpoints determine each path map. Hence restriction is a group isomorphism.

If an automorphism of B(F) is an opposition, its restriction is fixed-point-free and of order two. Colors are independent in H, so the restriction is an opposition there. Conversely, an opposition of H preserving colors has no invariant edge as a set: the endpoints have distinct colors, and neither can be fixed. Its extension therefore swaps each pair of original-edge paths with distinct paths, so their interior vertices cannot be fixed or sent to adjacent vertices. The same is true of private vertices of the tags rooted at distinct original vertices. Original vertices move to distinct original vertices and are not adjacent in B(F) because L>=5. The extension is an involution by uniqueness and is an opposition. The rooted theta gadget is rigid with its root fixed; in particular there is no multiplicative factor from reversing a symmetric cycle tag.

Combining both steps gives the exact equality

    #Opp(B(F)) = #SAT(F).

This proves parsimonious #P-hardness, and positivity proves NP-hardness, on the claimed graph class.

## Step 3: force the only possible almost-opposition deletion

**Neighborhood robustness lemma.** Let B have minimum degree >=2 and girth >=5. If u is any vertex and w != u, then w has a neighbor outside N_B[u]. Indeed if w is adjacent to u, any neighbor other than u cannot be adjacent to u (triangle forbidden). If w is not adjacent to u, at most one neighbor of w belongs to N_B(u), since two distinct common neighbors give a 4-cycle. Minimum degree two supplies the required neighbor. Consequently whenever S contains u and S is contained in N_B[u], no surviving vertex of B-S is isolated.

Construct J(F)=B(F) disjoint union one isolated vertex z. If an admissible set S has center u in B(F), then S lies in B(F); by the lemma the graph J(F)-S has z as its unique isolated vertex, which every automorphism must fix. It is not opposable. If the center is z, its closed neighborhood is just {z}, so necessarily S={z}. In this case J(F)-S=B(F). Thus

    J(F) almost-opposable iff F satisfiable,
    # { (S,f): S admissible, f an opposition of J(F)-S } = #SAT(F).

In particular every yes-instance has a unique successful S. Also each opposition of B(F) extends to an automorphism of order two of J(F) by fixing z; this is a compatible opposition in the exact sense of Definition 6. This proves part 3 as well.

## Step 4: membership and exact meaning of the counts

A permutation can be specified by a fixed-length binary encoding of its ordered images in a canonical vertex labeling. In polynomial time one checks that the images are in range and distinct, adjacency is preserved in both directions, the square is the identity, the permutation is nonidentity, and each image is outside the vertex's closed neighborhood. Each opposition has precisely one such encoding; fixed-point-freeness makes the order condition automatic for nonempty graphs. This proves both NP membership and #P membership. For the empty graph explicitly reject the identity, since the source requires order two.

For almost-opposability, first encode S by its characteristic vector, test existence of a center by scanning all u in S, and encode the opposition on the remaining vertex set canonically (using increasing vertex order and fixed-length image indices; any unused certificate bits must be zero). There is one accepted certificate per (S,f), not per center. For compatible decision additionally guess the full graph automorphism, check order two and restriction. All checks are polynomial. The reductions are parsimonious and therefore establish #P-completeness for the stated witness counts, and NP-completeness of all three decision problems. Distinct-set counting has positivity exactly the decision property; our reduction establishes its NP-hardness but does not classify it as a counting complexity class.

The proof is general, not based on a finite search. `sims/reduction.py` implements the gadgets, enumerates all colored core automorphisms independently for small formulas by their possible T and X-fiber permutations and neighborhood signatures, and checks the explicit unique extension and neighborhood robustness on the constructed uncolored examples. The tests are supporting evidence only.
