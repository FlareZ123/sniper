# Local Strong Brandt–Thomassé for arbitrary infinite graphs

Agent 40 — 2 December 2026. **Complete affirmative candidate proofs of Conjectures 5.6 and 5.7**, including the unbounded Vega case. Two independent mathematical reviews and scoped priority assessment remain pending; no verified original-problem count increment.

## Abstract

Every finite subset of a possibly infinite maximal triangle-free D4 graph is contained in an induced finite blow-up of an Andrásfai or Vega graph. For unbounded Vega rank, compactness supplies a fixed hexagonal shell and rationally ordered inner anchors in an elementary extension. Local Grötzsch lemmas force all vertices into shell types or three independent inner color classes. The cube obstruction makes each cross-color bipartite graph a chain graph. Maximal triangle-freeness orders the inner twin classes by a cyclic comparison rule. A six-vertex D2 test excludes the incompatible endpoint pattern. Filling finite gaps yields a finite Vega blow-up, and elementarity transfers it to the original graph. Consequently D4 implies every D_m in arbitrary cardinality, with the optimal threshold ell=4.

## 1. Statement and imported results

Source: T. Łuczak, J. Polcyn, Chr. Reiher, [Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), §5.2, Conjectures 5.6 and 5.7 (printed p.39); [Journal of Graph Theory, DOI 10.1002/jgt.70117](https://doi.org/10.1002/jgt.70117), published 2026, p.30. The current published source still states both conjectures; exact statement inspected 2 December 2026.

All graphs are simple undirected graphs. A maximal triangle-free graph with at least two vertices has a common neighbor for every pair of distinct nonadjacent vertices. D_k means that for every m in {1,...,k}, each sequence of 3m vertices, repetitions allowed, has a vertex adjacent to at least m+1 of its positions.

**Theorem A (Conjecture 5.6).** In a possibly infinite maximal triangle-free graph G satisfying D4, every finite W contained in V(G) is contained in a finite induced subgraph G[U] which is a proper blow-up of an Andrásfai or a Vega graph.

**Theorem B (Conjecture 5.7).** Every possibly infinite maximal triangle-free D4 graph satisfies every D_m. The least possible ell in the conjecture is 4.

A proper blow-up replaces every base vertex by a nonempty independent set and every base edge by a complete bipartite graph, with no other edges.

We use the following results from the source with its numbering in arXiv v1. The local lemmas apply to infinite ambient graphs: their proofs use only triangle-freeness, common neighbors for specified nonedges, finitely many D_m instances for m<=4, and finite induced configurations. The source itself confirms, in the proof of Theorem 5.9, that the only reliance on ambient finiteness in the proof of Theorem 1.3 is the choice of a largest Andrásfai or Vega subgraph.

* Lemma 3.1: in a maximal triangle-free D3 graph, an induced C6 forces a Grötzsch graph.
* Proposition 3.7: finite hexagon-free maximal triangle-free graphs with at least two vertices are Andrásfai blow-ups.
* Lemma 4.2: a maximal triangle-free D4 graph has no induced cube K_(4,4) minus a perfect matching.
* Grötzsch local lemmas 4.4, 4.5, 4.9 (corollary), 4.10, 4.11, 4.13; stated in the notation needed below.
* Lemmas 4.28 and 4.29 together with Lemma 2.4: if a maximal triangle-free D4 graph contains a finite Vega graph of largest order among its Vega subgraphs, it is a proper blow-up of that graph. These are valid under the stated maximum-order hypothesis in the infinite ambient case by the source's explicit observation in Theorem 5.9.
* Theorem 5.8: Henson's universal homogeneous triangle-free graph is maximal triangle-free, has D3 and fails D4.

Write Upsilon for the 11-vertex Grötzsch graph. Its vertices are c, a_i, b_i for i modulo 5. Its edges are c a_i, a_i b_(i+2), a_i b_(i-2), and b_i b_(i+2). An H-twin of v is a vertex whose neighborhood trace on H equals that of v. For a copy H of Upsilon, Ext(H,a_i) consists of the common neighbors of a_(i-1),a_(i+1),b_i. Say a_i reliable if this set is empty. The local statements we use are:

(L4.4) A vertex adjacent to a_(i-1),a_(i+1) is adjacent to a_i.

(L4.5) An H-twin of c and an H-twin of any a_i are adjacent.

(C4.9) A vertex adjacent to c,b_i is either an H-twin of a_(i+2) or a_(i-2), or has neighbors which are H-twins of b_(i+1) and b_(i-1).

(L4.10) A vertex adjacent to a_(i-1),a_(i+1) is either an H-twin of c or lies in Ext(H,a_i).

(L4.11) A vertex adjacent to a_i,b_(i+1) but not a_(i+1) has a neighbor in Ext(H,a_(i+2)). The reflected version with all signs reversed also holds.

(L4.13) At least one of any three cyclically consecutive a_i is reliable.

The arguments below do not assume any global attachment or twin theorem for an unbounded Vega graph.

## 2. Reduction to a graph with a rational Vega anchor

If G has no induced C6, the [one-round hexagon-free completion theorem](hexagon-free-finite-closure-agent40.md) gives Theorem A, with the stronger bound |U|<=2|W| for nonempty W. Briefly, a minimal finite independent set with no common neighbor would give an induced C6 by three omitted-member witnesses. For each maximal independent set of W choose a common-neighbor representative, choosing an old vertex if possible. All new nonedges are saturated: for two new representatives with disjoint traces a cross induced 2K2 would give a C6, while otherwise the nested cross neighborhoods and maximality of both traces give an old representative. Thus the finite union is maximal triangle-free and C6-free, and Proposition 3.7 applies. The sharper cardinality proof is in the linked manuscript. For empty W take an edge.

Otherwise G contains Upsilon by Lemma 3.1. Upsilon is a Vega graph. If orders of Vega subgraphs of G are bounded, choose one of largest order and use Lemmas 4.28, 4.29 and 2.4. Adding a representative of every unrepresented blow-up class proves Theorem A.

Now suppose the orders are unbounded. Invoke first-order compactness for the graph language with the elementary diagram of G. Introduce constants for seven distinct shell vertices x,A_0,A_1,A_2,B_0,B_1,B_2, and for distinct inner vertices r_t,g_t,b_t for every rational t. All constants in this new anchor are required mutually distinct (not required distinct from all old vertices). Require the following induced pattern:

* x is adjacent to all three A_i; A_i is adjacent to B_j precisely when i!=j. The shell has no other edges.
* Inner color 0 (r_t) is adjacent in the shell exactly to A_0,B_0; color 1 (g_t) exactly to A_1,B_1; color 2 (b_t) exactly to A_2,B_2.
* Each color is independent. Between colors, r_t~g_u and g_t~b_u iff t<=u; b_t~r_u iff t<u. Equivalently, arrange the inner anchor in lexicographic triples r_t<g_t<b_t, with all vertices at t before all at u when t<u. An edge is precisely a pair of different colors whose earlier color is followed cyclically by the later color.

Every finite subset of these requirements is realized in a sufficiently large Vega subgraph of G. A Vega graph of parameter k has an inner word of colors 0,1,2,0,1,2,... of length 3k-1 or 3k-2; take the prescribed finitely many rational triples in their order from complete triples of that word, together with the shell. Both possible variants of the outer vertex y contain x and this shell. The graph definition of the inner word follows directly from the source's cyclic difference rule for Gamma_k, and deleting the last green vertex gives the second length. All the sentences of the elementary diagram of G are satisfied by G regardless of the choice of the new constants. Compactness gives an elementary extension M of G realizing the full pattern. M is again maximal triangle-free and D4, since these are first-order sentences. We prove that M has the required finite extensions. A finite induced extension of the specified old W in M is an existential statement with parameters W (assert distinct vertices and each edge/nonedge in its finite adjacency matrix). By elementarity it exists in G.

The rest of the proof concerns any maximal triangle-free D4 graph M with this rational anchor. Use indices modulo 3 for colors. Let C_i=N(A_i) intersect N(B_i). These three independent sets are disjoint. Every vertex of C_i is adjacent in the shell exactly to A_i,B_i, by triangle-freeness. Each C_i includes the corresponding anchors.

## 3. Inner chain graphs and auxiliary paths

**Lemma 3.1.** Between two distinct C_i,C_j there is no induced 2K2.

Proof. Suppose p,p' in C_i and q,q' in C_j have precisely cross edges pq,p'q'. On these four vertices and A_i,B_i,A_j,B_j, the bipartition with one side {p,p',A_j,B_j} and the other {q,q',A_i,B_i} has precisely the edges of a cube: each vertex misses exactly one vertex on the other side. The two sides are independent and all extra nonedges follow from the shell traces. This contradicts L4.2. In particular, neighborhoods of vertices in one color into any other color are linearly ordered by inclusion. QED.

An auxiliary path of color i is an induced path p-s-t-q of length three in the inner classes, with p,q in C_i, s in C_(i+1), t in C_(i+2). Its reverse is allowed, so the two middle colors can appear in either order when naming endpoints. Together with the seven shell vertices this path induces a copy H of Upsilon. Here is a fixed exact identification for the displayed orientation, with all color subscripts read modulo 3:

c = A_i;
(a_0,a_1,a_2,a_3,a_4) = (B_(i+1), x, B_(i+2), q, p);
(b_0,b_1,b_2,b_3,b_4) = (t, B_i, s, A_(i+2), A_(i+1)).

This follows from the 20 edges of Upsilon and the shell traces. We use only this table and rotations/reflections of the five Grötzsch indices.

**Lemma 3.2.** Every vertex z of C_i is an endpoint of an auxiliary path with the other three vertices rational anchors. Moreover the graph on C_i joining the two endpoints of any auxiliary path is connected.

Proof. First consider color 0. If z misses all anchors, take an auxiliary path r_t-g_t-b_t-r_u for t<u. In C4.9 apply c=A_0,b_1=B_0 to z (rotate lemma indices). Being a twin of either endpoint clone would make z adjacent to one of g_t,b_t. Otherwise there are neighbors g'_t,b'_t of z which are H-twins of g_t,b_t respectively. In particular they lie in C_1,C_2 and g'_t~b_t, b'_t~g_t. Repeat on a disjoint later path with indices v<w and u<v. We have g_v not adjacent b_t, while g'_t~b_t and g_v~b'_v. Here g'_t differs from g_v and b'_v differs from b_t since the primed vertices see z and the anchor vertices do not. If g'_t and b'_v were nonadjacent, these four vertices would induce 2K2 between C_1 and C_2. By Lemma 3.1 they are adjacent, giving a triangle with z. Contradiction.

Thus z has an anchor neighbor in some other color. If z~g_t, then z-g_t-b_t-r_u for u>t is an auxiliary path: z misses b_t by triangle-freeness, g_t misses r_u by the anchor rule, and z differs from r_u since r_u misses g_t. If z~b_t, use z-b_t-g_t-r_u for u<t, with the analogous nonedges. For the other colors use the same argument with cyclically permuted colors: there are arbitrarily many disjoint ordered complete cyclic triples of any starting color, and every anchor of one color lies between arbitrarily many anchors of both other colors. The precise indices in the two paths can always be chosen strictly increasing, avoiding equal-index conventions. This proves the first assertion.

Any two distinct anchors of a fixed color can serve as endpoints of an auxiliary path with middle anchors of the two cyclically following colors strictly between them in the ordered anchor: density of the rational index order guarantees such a choice. Every other vertex of the color is joined to an anchor by the first assertion. Thus the endpoint graph is connected. QED.

## 4. Classification of vertices having at least two shell neighbors

Define prospective outer types by their original shell traces:

A_i^* = vertices seeing exactly the two B_j for j!=i;
Y = vertices seeing all three B_i;
B_i^* = vertices seeing exactly the two A_j for j!=i;
X = vertices seeing all three A_i.

These definitions do not initially constrain other adjacencies. Every named shell representative belongs to its indicated type; X is nonempty, and Y may be empty.

**Lemma 4.1 (odd-pair attachment).** A vertex of A_i^* sees x and all of C_i, and sees no other inner color or A_j. A vertex of Y sees x and no A_j or inner vertex.

Proof. In an auxiliary path of color i, the two B_j, j!=i, are clones a_0,a_2, with x=a_1 and B_i=b_1. By L4.4 the vertex sees x; by L4.10, unless it also sees B_i, it is an H-twin of the apex A_i. Indeed Ext(H,x) requires seeing B_i. All endpoints of every such path are therefore neighbors of a vertex in A_i^*. Lemma 3.2 covers all C_i. The remaining exclusions follow by triangle-freeness from x and the indicated B neighbors. The Y case follows from L4.4 and triangle-freeness, since each A_j sees some B neighbor and each C_j sees B_j. QED.

**Lemma 4.2 (inner neighbor of x).** If q~x and q sees a vertex of C_i, then q belongs to A_i^*.

Proof. First let the C_i neighbor be a rational anchor p. Choose a later same-color anchor q0 and intermediate anchors s,t in cyclic order p<s<t<q0, with colors i,i+1,i+2,i. In the corresponding H both endpoint clones a_4=p and a_3=q0 are unreliable: for Ext(H,p), take a color i+1 anchor strictly after q0 (it sees q0,B_(i+1),A_(i+1)); for Ext(H,q0), take a color i+2 anchor strictly before p (it sees p,B_(i+2),A_(i+2)). L4.13 on the consecutive clone triples (a_2,a_3,a_4) and (a_3,a_4,a_0) therefore makes B_(i+2)=a_2 and B_(i+1)=a_0 reliable. L4.10 applied to x and p gives an H-twin of the apex A_i, because the alternative is Ext(H,B_(i+1)), empty. Thus the desired type follows by the shell trace.

Now let the C_i neighbor be arbitrary z. By Lemma 3.2 choose an auxiliary path with endpoint z and all other vertices rational anchors. The same application of L4.10, using either endpoint, gives either the apex trace or membership in Ext(H,B_j) for j!=i. In the latter case the table in Section 3 shows that q is adjacent to a middle anchor of a different color: Ext(H,B_(i+1)) requires t and Ext(H,B_(i+2)) requires s. By the anchor case just proved it must be of the A-type for that different color, impossible by Lemma 4.1 because it also sees z. Therefore q belongs to A_i^*. QED.

Consequently in every auxiliary path of color i, not merely those chosen wholly inside the anchor, the two clones B_j for j!=i are reliable: membership in either Ext would give a vertex adjacent to x and inner vertices of two distinct colors, contradicting Lemmas 4.1 and 4.2.

**Lemma 4.3 (neighbors of x).** Every neighbor q of x belongs to one of the A_i^* or Y.

Proof. By Lemma 4.2 assume q has no inner neighbor. If it misses some B_i, choose a common neighbor z of q,B_i by maximal triangle-freeness, and an anchor p of C_i. The six vertices q,x,A_i,p,B_i,z induce a hexagon in this order. The only possible chord not directly ruled out by the shell, triangle-freeness, or the assumption that q has no inner neighbor is A_i z; but that chord would put z in C_i, also impossible. The six are distinct, since q sees x, z sees q,B_i, and q has no inner neighbor. D2 gives a common neighbor w of one alternating triple. If w sees q,A_i,B_i, it is an inner neighbor of q, contradiction. Otherwise w sees x,p,z. By Lemma 4.2, w is of type A_i^*. Replace A_i by w in the shell while keeping all anchors. This is a valid new anchor shell by Lemma 4.1. In this shell z belongs to C_i and is adjacent to q. Lemma 4.2 now says that q sees the two other B's but not B_i, and Lemma 4.1 for the new shell forces q to see every anchor of color i. This contradicts its original lack of inner neighbors. Hence q sees all B's and belongs to Y. QED.

These lemmas apply to any shell with the indicated rational anchor. If y in Y is chosen, we may exchange A_i with B_i and use y in the role of x, keeping the inner anchors fixed. The resulting pattern is a valid shell since y sees all B_i and no inner vertex.

**Lemma 4.4 (even pair plus inner attachment).** If q sees A_j,A_k for distinct j,k and some inner vertex, where i is the third color, then q belongs to B_i^*, sees all C_i, and no inner vertex of another color.

Proof. Triangle-freeness with A_j,A_k forces its inner neighbors to belong to C_i. On any auxiliary path of color i, suppose q sees exactly one endpoint. Using the table in Section 3, if it sees a_3=q0 but not a_4=p, it also sees b_4=A_(i+1); L4.11 gives a neighbor in Ext(H,a_0)=Ext(H,B_(i+1)). If it sees a_4 but not a_3, use its edge to b_3=A_(i+2) and the reflected lemma to give a neighbor in Ext(H,a_2). Both are impossible by reliability following Lemma 4.2. Thus q has constant adjacency on the endpoint graph of color i. Lemma 3.2 makes that graph connected, so it sees all C_i. It cannot see A_i, since it sees a neighbor of A_i. Consequently it is of type B_i^*. It also cannot see any B_l (for l!=i use an adjacent A_j or A_k, and for l=i use any C_i neighbor), nor x. QED.

**Lemma 4.5 (even-pair attachment).** Every vertex seeing at least two A's belongs either to X or to one of the B_i^*. The latter sees all C_i and has the exclusions of Lemma 4.4. A vertex of X sees no B, inner vertex or x.

Proof. The assertion for three A's is immediate by triangle-freeness. Suppose q sees A_j,A_k but misses the third A_i. Use an arbitrary anchored auxiliary path of color j. In its H we have c=A_j and either b_3=A_k or b_4=A_k. C4.9, rotated accordingly, guarantees a neighbor z of q which is either an H-twin of A_i or an H-twin of the middle anchor of color i (the original vertex itself qualifies as a twin). More explicitly, for k=j+1, the lemma applied to c,b_4 has the first two alternatives a_1=x or a_2=B_(j+2), which see respectively A_(j+2) and the middle anchor t; the final alternative gives neighbors twin to b_0=t and b_3=A_(j+2). For k=j+2, apply it to c,b_3, yielding a_0=B_(j+1) or a_1=x, or neighbors twin to b_2=s and b_4=A_(j+1). This proves the choice in either orientation.

If z is an inner middle twin, it belongs to C_i, and Lemma 4.4 applies. If z is an A_i twin, its trace on the original B's puts z in A_i^*. Replace A_i by z in the shell, which preserves the anchor by Lemma 4.1. Now choose an auxiliary path of color i on the unchanged anchors and consider the resulting Grötzsch graph H'. The vertex q sees the three new A's, so its H' trace is precisely that of x: all other possible neighbors are excluded by triangles with the new A's. The old A_i is an H'-twin of the new apex z, because both see x, the two other B's and both color-i endpoints, and neither sees any other H' vertex. By L4.5, q is adjacent to the old A_i, contrary to our case assumption. Thus the inner case must hold and the lemma follows. QED.

## 5. Shell type completeness and stability

The sets X,Y,A_i^*,B_i^*,C_i are now pairwise disjoint; this follows from their stated original shell traces (Y and A-types have a neighbor x, B-types and X see respectively two or three A's, C_i sees exactly one A and one B). All are independent. We establish the exact adjacency rule between the typed vertices, before showing that all vertices are typed.

**Lemma 5.1 (all typed interclass edges).** The following pairs of distinct outer/inner types are completely joined:

X--A_i^*, Y--B_i^*, X--Y, A_i^*--B_j^* for i!=j, A_i^*--C_i, B_i^*--C_i.

Every other pair of outer types, or an outer type and an inner type not listed, is anticomplete. No assertion about edges between different inner types is made here.

Proof. The inner-to-shell edges follow from Lemmas 4.1 and 4.5. For X--A_i^* and A_i^*--B_j^* with j!=i, take a fixed auxiliary path of color i on anchors. Any member of A_i^* is a twin of its apex A_i; any member of X is a twin of its clone x, and any member of B_j^* is a twin of its clone B_j, by the shell traces and the just-proved inner adjacencies. Apply L4.5. For Y--B_i^* and X--Y, fix any y in Y, exchange A and B in the shell and use y in place of x. The odd-pair attachment lemma in this new shell says that every vertex seeing two old A's, or all three, sees y. This establishes all required joins.

Every forbidden edge would make a triangle with an old shell vertex or an inner anchor: two A-types share x; two B-types share an A; A_i^*,B_i^* share a color-i anchor; A_i^*,C_j for j!=i share B_j; B_i^*,C_j for j!=i share A_j; X,C_i share A_i; Y,C_i share B_i; X,B_i^* share an A; Y,A_i^* share a B; and each of X and Y is independent since its members have a common A or B. For two members of a single C_i use A_i. These cover every claimed exclusion. QED.

**Lemma 5.2 (shell replacement stability).** Replace any of x,A_i,B_i by members of its own type, leaving all rational anchors fixed. The new shell is valid, and the typed sets defined using the new shell are exactly the old typed sets (including the C_i).

Proof. The complete and forbidden pairs in Lemma 5.1 preserve the shell and the anchor's adjacency to it. Every old typed vertex is of the same type relative to the new shell, directly from its defining trace and those pairs. In particular the old shell representatives are typed in the new shell. The preceding lemmas apply to the new shell without requiring that every vertex be typed. If any vertex is typed relative to the new shell, its edges and nonedges to the old shell representatives are therefore prescribed by the same Lemma 5.1 in the new shell, so its type as defined relative to the old shell is the same. This proves both inclusions without presupposing completeness. QED.

**Lemma 5.3 (neighbors of any A_i).** Every vertex q adjacent to A_i is typed.

Proof. If it sees any other A, apply Lemma 4.5; if it sees B_i it is in C_i. Assume neither holds. It cannot see B_j for j!=i by triangle-freeness with A_i. Choose a common neighbor z of q,B_i. Fix distinct other colors j,k. If z sees B_k, it is in A_j^* or Y by Lemma 4.1. In the former case replace A_j by z; then q sees two A's, so is typed by Lemma 4.5, and Lemma 5.2 transfers its type to the original shell. This contradicts the assumption that q sees only A_i and not B_i (any typed vertex adjacent to A_i belongs to X, a B-type of a different color, or C_i, by Lemma 5.1). In the Y case exchange A and B and use z as the new x; since q sees z, Lemma 4.3 in that shell says q sees at least two original A's, again a contradiction.

Thus z misses B_k. The six vertices q,A_i,B_k,A_j,B_i,z induce a hexagon in that order. Indeed q sees only A_i among the A's and none of the B's; z cannot see A_i because q does, cannot see A_j because it sees B_i, and misses B_k by this case assumption; the other chords are excluded by the shell. All six are distinct by the incidences and assumed missing edges. D2 gives a common neighbor w of an alternating triple. If w sees q,B_k,B_i, then it is in A_j^* or Y, which is exactly the already-excluded situation with z replaced by w. Otherwise w sees A_i,A_j,z. By Lemma 4.5 it is in B_k^* or X. In the B_k^* case replace B_k by w; now z sees two B's, so is an A-type or Y by Lemma 4.1. In the X case replace x by w; now z sees x, so is an A-type or Y by Lemma 4.3. In both cases replacement stability transfers z's type to the original shell, and z's adjacency to B_i makes it either an A-type of color different from i or Y. Replacing the indicated A by z, or using the swapped shell with z in Y, gives the same contradiction as above. Therefore no untyped q adjacent A_i exists. QED.

**Lemma 5.4 (partition).** Every vertex of M belongs to exactly one of the indicated types.

Proof. Neighbors of x are covered by Lemma 4.3, and x itself is in X. For any remaining q, maximal triangle-freeness gives a common neighbor z of q,x. It is of an A-type or Y. If z is in A_i^*, replace A_i by z and apply Lemma 5.3, then transfer by Lemma 5.2. If z is in Y, use the swapped shell with z in the role of x. Lemma 4.3 says q sees at least two old A's, so is typed by Lemma 4.5. Disjointness was already noted. QED.

## 6. The inner cyclic order

**Lemma 6.1.** For any nonedge between vertices in two different inner colors, there is a common neighbor of the third inner color. There is no independent triple consisting of one vertex from each color.

Proof. Maximal triangle-freeness gives a common neighbor for the distinct nonadjacent pair. Lemmas 5.1 and 5.4 exclude every outer type and either of the pair's own colors, proving the first assertion. If r,g,b of the three colors were pairwise nonadjacent, take r' adjacent to g,b and b' adjacent to r,g, using the first assertion. They are distinct from r,b respectively. Because both see g they are nonadjacent. Then the edges r'b,rb', and missing rb,r'b' give an induced 2K2 between two inner colors, contradicting Lemma 3.1. QED.

Within each C_i identify vertices with identical neighborhoods in both other inner colors. By Lemma 5.1 these are exactly the same-color global twin classes, and each is independent. On the quotient inner classes, define a relation < as follows:

* For different classes of the same color i, u<v iff N(u) intersect C_(i+1) strictly contains N(v) intersect C_(i+1).
* Between consecutive cyclic colors i,i+1, put u<v for u of color i and v of color i+1 precisely when uv is an edge; otherwise v<u.

This is well-defined on classes. For distinct same-color vertices, the two neighborhoods are nested by Lemma 3.1. They are strictly reversed unless both are equal: if u sees a vertex s of the next color which v misses, use Lemma 6.1 to find a preceding-color t adjacent to v,s. Then u misses t by triangle-freeness. Nesting forces N(v) into that preceding color to strictly contain N(u). The converse follows by exchanging the two other colors. Thus comparison by the next-color neighborhood distinguishes the classes and reverses the preceding-color neighborhoods.

**Lemma 6.2.** The above relation is a strict linear order of the inner twin classes.

Proof. Every distinct pair is comparable. It is enough to exclude a directed triangle in the resulting tournament. For three same-color classes this follows from strict inclusion. For two same-color classes u<v, the inclusion directions just proved ensure u's edges into the next color contain v's, and its edges into the preceding color are contained in v's. Hence their comparisons with any class of a different color cannot form a directed triangle: in each case if v precedes the other class then u does too, and if the other precedes u then it precedes v. For three distinct colors a directed triangle would correspond either to all three cross pairs being edges (a triangle) or all being nonedges (the independent triple excluded by Lemma 6.1). No directed triangle exists, so the total comparison is transitive. QED.

An edge between different colors now means exactly that the earlier class is of color i and the later one of color i+1 modulo 3. If two classes in increasing order have colors i,i-1, their cross pair is a nonedge, and Lemma 6.1 provides a common neighbor of color i+1. By the comparison rule that class lies strictly between the two. This gives a one-vertex filling of any reverse transition.

## 7. Finite extensions and the endpoint test

Let W be any finite subset of M. Include the seven old shell representatives and one representative of Y if Y is nonempty. Keep all W's outer vertices. For the inner part include all of W's inner vertices and finitely many anchor vertices so that at least four distinct consecutive color blocks occur after the construction below. For example include r_t,g_t,b_t,r_u for t<u; their order is exactly that order since the cross comparisons give r_t<g_t<b_t<r_u and the relation is transitive. Extra W vertices cannot reduce this minimum of four blocks. In the finite set of selected inner classes, sort by the linear order, and group runs of successive classes of the same color into blocks. If a pair of consecutive blocks has a reverse transition i to i-1, choose a common neighbor of representatives of the last class of the first block and first class of the next. The preceding paragraph places it strictly between these classes and of color i+1, turning the reverse transition into two forward ones. Fill all such gaps, finitely many and disjoint. The result is a finite cyclic color word, with repeated same-color classes grouped into one independent blow-up class. Vertices of a block have identical traces on this selected inner set because no different-color class lies between them; their outer traces are identical by Lemma 5.1.

The only issue is that the number of blocks could be divisible by 3. In that case the first and last colors are i and i-1. Let r be a vertex of the first selected class and b of the last selected class. If there is a class of a different color strictly before the first or strictly after the last, select one representative of such a class and fill the new gap if it is reverse. The number of blocks increases by one or two, so is no longer divisible by 3.

Suppose no such outside class exists. In particular no class of color i-1 precedes r and no class of color i follows b. Consider the six distinct vertices

A_i, A_(i-1), B_i, B_(i-1), r, b.

Every vertex of M sees at most two of these six. For an inner vertex of color i, its shell neighbors among the six are A_i,B_i; it cannot see r (same color) or b (there is no color-i class after b). Similarly for color i-1 use the absence of that color before r. The third inner color sees no selected shell vertex, hence at most r and b. For the outer classes use Lemma 5.1: an A- or B-type of a selected color sees one selected shell vertex of the opposite parity and one selected inner vertex of its color; the third A- or B-type sees two selected shell vertices and no selected inner vertex. X and Y see exactly the two selected shell vertices of their respective parity. Thus the six vertices violate D2, contradiction.

We can therefore arrange a cyclic word of length L>=4 with L congruent to 1 or 2 modulo 3. Rotate the color names to start at color 0. Write L=3k-1-nu with k>=2 and nu in {0,1}; the word is precisely the inner Gamma_k order with the last green position removed if nu=1. The inner adjacencies agree with the source's Gamma_k (and its indicated deletion) because cross-color edges mean cyclically forward comparison. The shell and possible y have exactly the defining Vega edges, by Lemma 5.1. With mu=1 when Y is empty, mu=0 otherwise, the chosen finite induced graph is a proper blow-up of Upsilon_k^(mu,nu). All outer classes are represented, all inner blocks nonempty, and all vertices of W retained. This proves the finite extension statement in M. The elementary-diagram transfer from Section 2 proves Theorem A in G, without restriction on cardinality. QED.

## 8. D4 implies every D_m; positive weights for finite Vega graphs

For completeness the finite templates have the following explicit strict weighted degree certificate. The Andrásfai graph Gamma_k is k-regular on 3k-1 vertices, so unit weights give neighbor weight strictly above one third of the total. For the Vega graph with parameters k>=2 and mu,nu in {0,1}, order the inner word as in Section 7. Give every inner position weight 3, except the first and last, which get weight e=1+nu. Let T_i be the total weight of inner color i and T=sum T_i. Then

(T_0,T_1,T_2) = (3k-2,3k-2-nu,3k-3), T=9k-7-nu.

Give A_i weight T_i, B_i weight T_i-mu, x weight 1+mu, and y weight 1 if present. All weights are positive. All vertices have weighted degree d=T+1-mu=9k-6-mu-nu; total weight is 3d-1.

Here are the neighborhood-sum checks. A_i sees the other two B weights, x and the whole inner color i, giving (T-T_i-2mu)+(1+mu)+T_i=d. B_i sees the other two A weights, its inner color and y if present, giving T+1-mu=d. At x and (if present) y the same sum is immediate. The inner-neighbor weight is constant within each inner color: between consecutive occurrences of a color in the cyclic word, exactly one following-color neighbor of weight 3 is lost and exactly one preceding-color neighbor of weight 3 is gained. These two positions are interior whenever the consecutive occurrences both exist. At the first position of each color the inner-neighbor weights are respectively T_1, T_2+e, T_0-e+3, which equal T+1-2T_i for i=0,1,2. Adding A_i+B_i weights 2T_i-mu gives d. Finally total weight is T+T+(T-3mu)+(1+mu)+(1-mu)=3d-1.

For any sequence of 3m positions of a finite template, sum its neighbor counts over template vertices with the indicated weights. If every count were at most m, the weighted sum would be at most m times the total weight, whereas summing instead over sequence positions gives strictly more. Thus every finite template has D_m for every m, and the same is true of its proper blow-ups, by projecting a sequence to the base and choosing any representative of the witnessing class.

Now take any sequence of 3m vertices of G. Its support W is finite. Theorem A gives a finite template blow-up containing W; its D_m witness is also a vertex of G. Hence G has every D_m. The source's Theorem 5.8 supplies a maximal triangle-free D3 graph failing D4, so no ell<=3 suffices. This proves Theorem B with sharp ell=4. QED.

## 9. Scope and verification

Theorems A and B are complete analytic candidates for both original questions, with the finite Grötzsch structural lemmas and bounded-rank case explicitly imported from the source. The new argument is the compactness reduction to a rational shell, the inner chain and attachment proof without a maximal finite subgraph, the total-order lemma, and the endpoint D2 obstruction. The proof does not claim that every infinite graph is a blow-up of one of the source's particular dense-order examples; it proves the requested finite local statement, and describes the unbounded-rank elementary extension by the more general ordered inner quotient. The weights in Section 8 are included to make D_all self-contained once the finite template is obtained; existence of such weights for Vega graphs was known.

Scoped searches on 2 December 2026 for both exact conjectures and infinite D4 Vega local extension found the published source with the questions still stated and did not locate an earlier proof. This is not a comprehensive priority certification. Two independent mathematical reviews are needed, particularly for shell replacement and compactness. No original verified count increment before that review and priority gate.
