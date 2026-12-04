# Sharp minimum for genuine endpoint-glued co-chordal cactus obstructions

Director, 4 December 2026. **New analytic companion to the Agent48 three-family candidate; independent review and external priority pending.** This does not revise the exact reviewed author manuscript, settle the distinct nonshellability question, or add an original-problem count.

## Statement and exact scope

Fix r>=3. Let H be obtained from a finite simple cactus skeleton K by replacing each skeleton edge xy with an induced chordal graph or a simple cycle on x,y and private internal vertices. Distinct pieces share precisely their consistently identified common skeleton endpoints, and there are no other edges. Endpoints of a replacement need not be adjacent in the piece. Allow disconnected intermediate restrictions. Put G=complement H. In this **genuine endpoint-glued** architecture, if the r-co-connected complex Sigma_r(G) is not vertex decomposable, then

    |V(H)| >= 4r-1.

Equality is attained, uniquely up to graph isomorphism: H is the clique blow-up of C7 with consecutive layer sizes

    1, r-1, r-1, 1, r-1, r-1, 1.

This example is also co-chordal in the DRS clutter sense. At r=3 the exact architecture minimum is 11, improving the order-15 example in [Agent48's proof](../proof.md), unchanged blob 96d350f70cb3730381cd01d4c02c051d3a3f3b3e. This is NOT a global minimum among all graphs, nor under the overpermissive literal intersection-only Definition 4.1 of Ghosh–Selvaraja. Under the different edge-preserving strengthened gluing interpretation Agent22 already proved a positive theorem; the present equality example deliberately uses two nonadjacent-endpoint pieces.

## 1. Exact elimination obstruction

Use the DRS Theorem 3.20 vertex elimination criterion reviewed in [Agent48 §1](../proof.md) and [Agent22's independent review](independent-review-and-definition-audit-agent22.md). A vertex v can be removed whenever the complement of H[N_H(v)] has all components smaller than r; stop successfully when at most one connected r-set remains. If Sigma_r(G) is not VD, success is impossible. Repeatedly remove any such vertex until reaching an induced residual R with at least two connected r-sets and, for every v in R,

    max component order of complement(H[R][N_{H[R]}(v)]) >= r.       (1)

We work with R throughout the lower bound. Restrict every piece to R and discard empty pieces. Private vertices have no neighbors outside their own piece. In a cycle piece a private vertex has degree at most two and cannot survive (1). In a chordal piece, any private simplicial vertex has a clique neighborhood in R and cannot survive either.

Consider a connected component of a restricted chordal piece containing private vertices. It cannot be complete, since those private vertices would be simplicial. By Dirac's theorem a noncomplete connected chordal graph has two nonadjacent simplicial vertices. They must be the two designated endpoints of the piece, both present in this component. There are exactly two simplicial vertices, since all other vertices are private; the component contains all private vertices of the restricted piece, as any other component would lack both endpoints. Call such a piece **heavy**. Every remaining active piece has just two surviving adjacent connectors, hence is a direct edge. Any piece with no private vertices and no edge contributes nothing. In a heavy piece the endpoints are nonadjacent and simplicial within the piece. All private vertices satisfy (1) with their neighborhoods taken entirely inside the piece.

## 2. Sharp local heavy-piece lower bound

Let B be any connected chordal graph whose only simplicial vertices are nonadjacent endpoints x,y. Suppose every other vertex satisfies (1) with H=B. Write n for the number of private vertices. Then n>=2r-2, with equality only for the four-layer block x–A–B'–y of sizes 1,r-1,r-1,1, with each layer a clique, consecutive layers completely joined, no other edges.

Proof. The maximal cliques of a chordal graph admit a clique tree (each vertex's cliques form a connected subtree). Every leaf clique has a vertex exclusive to it, which is simplicial: choose any vertex in the leaf not belonging to its neighbor clique, and use the running-intersection property. Distinct leaves give distinct simplicial vertices. Since x,y are the only such vertices, the clique tree is a path C_1,...,C_m, with x exclusive to C_1 and y exclusive to C_m (exchange labels if necessary). Every private vertex v occupies an interval [a(v),b(v)] of consecutive clique indices of length at least two, and two vertices are adjacent exactly when their intervals meet.

There are at least two cliques. If m=2, all private vertices lie in both cliques, and the complement of any private neighborhood has only the edge xy and isolated vertices. This violates r>=3. Thus m>=3.

By maximality of distinct C_2 and C_3, there is v in C_2 minus C_3. It is private, b(v)=2 and a(v)=1. Every private neighbor of v contains index 2, so the private neighbors form a clique. Endpoint y is not a neighbor of v, while x is a neighbor and is adjacent to precisely the private neighbors starting at 1. Thus the complement of B[N_B(v)] consists of a star at x with leaves exactly the private intervals starting at 2, and isolated vertices. Define

    X = {private u: a(u)=2}.

Condition (1) implies |X|>=r-1. Symmetrically, from C_(m-1) minus C_(m-2), define Y={private u: b(u)=m-1}; then |Y|>=r-1.

If some u in X has b(u)<m, take u in X with minimum b(u). Its interval is contained in every other interval of X. Every neighbor of u therefore meets every interval of X; all vertices of X minus u are isolated in the complement of its neighborhood. Neither x nor y is a neighbor of u (a(u)=2,b(u)<m). Hence a component as in (1) requires at least r private vertices outside X, implying n>=|X|+r>=2r-1.

Otherwise every X interval ends at m, so X and Y are disjoint, giving n>=2r-2. At equality, all private vertices are in X union Y and |X|=|Y|=r-1. By the symmetric minimum-interval argument, every Y interval starts at 1, because n<2r-1. All intermediate cliques C_2,...,C_(m-1) are therefore identical, so there is exactly one, m=3. The intervals of Y are [1,2], of X [2,3], x=[1,1], y=[3,3]. This is exactly the claimed block. Conversely the block has (1) at every private vertex, with a star on r vertices supplied by the opposite private layer and one endpoint. QED.

## 3. Global sharpness and uniqueness

Form the active skeleton on the surviving connector vertices, with edges corresponding to heavy pieces and direct edges. Any connector with no active edge has empty neighborhood and violates (1). A connector incident to only one active edge has clique neighborhood, since the endpoint is simplicial in a heavy piece or the piece is a direct edge. Thus each active skeleton component has minimum degree at least two. The active skeleton is a subgraph of the original cactus and remains a simple cactus (possibly disconnected).

In any connected cactus of minimum degree at least two, let k be its vertex count and c its cycle count. Its edge count is k-1+c. The cycles are edge-disjoint and have length at least three, so k>=2c+1. The sum of degree minus two is 2c-2; there are at most 2c-2 vertices of degree greater than two. Consequently there are at least three degree-two vertices. Every degree-two connector must touch a heavy edge: otherwise it has just two neighbors in H[R], contradicting (1) for r>=3. One heavy edge touches at most two degree-two connectors. Therefore at least two heavy edges exist, and at least three connector vertices. Using Section 2,

    |V(H)| >= |R| >= 3 + 2(2r-2) = 4r-1.

At equality R is the whole graph. The active skeleton has precisely three connectors and two heavy edges, each locally extremal, with no other private vertices. Minimum degree two forces the active skeleton to be a triangle, whose third edge is direct. Thus the stated C7 clique blow-up is the only graph at equality.

Conversely, construct that triangle with two heavy four-layer blocks and one direct edge. A private vertex in either heavy block has (1) by Section 2. A connector incident to one heavy and one direct edge has neighbors including the r-1 adjacent private vertices and the other direct endpoint; these form a star on r vertices in the complement of its neighborhood. The connector incident to two heavy edges sees two anticomplete (in H) cliques of size r-1, giving a complete bipartite graph on 2r-2>=r in that complement. Thus no vertex can be removed. There are at least two distinct connected r-sets (the private-vertex neighborhood stars in different heavy blocks), so Sigma_r(G) is not VD.

## 4. Co-chordality of the extremizer

The extremizer H is a clique blow-up of C7, with every layer size strictly less than r. True twins in a clique layer cannot both lie in an induced cycle of length >=4: if consecutive they give a chord to the next vertex; if not consecutive their edge is a chord. Hence H has no induced C4 (such a cycle would project injectively to an induced C4 of C7), and G is gap-free.

Apply the already independently ACCEPTed two elimination lemmas of [Agent48 §§4–5](../proof.md) (A22 exact review above). Their proofs use only gap-freeness in the first step, and in the second step only that the graph is a clique blow-up of a chordless cycle of length at least 4 with all layer sizes <r. They do not require equal heavy blocks or the cycle length to be divisible by 3. More explicitly:

1. In the disconnected-r clutter each r-set with a G-edge has exactly one connected nontrivial component S, and its remaining vertices lie in the independent antineighborhood of S. Process decreasing |S|, and for each S process (r-1-|S|)-subsets T of the antineighborhood in lexicographic order, deleting circuits through S union T. The surviving extensions are exactly the unused antineighborhood vertices later than max T (all if T empty). An r-subset of the closed subcircuit neighborhood either contains S and is a surviving extension, or omits part of S and has smaller components, so is still a circuit. Thus each deletion is simplicial. This leaves precisely the r-cliques of H.
2. Every r-clique spans two consecutive layers, uniquely. A mixed (r-1)-set extends only in their complete union. In a pair of layers A,B, process cross pairs (a,b) in row-major order. At a given pair delete circuits through {a,b} union T for lexicographically ordered (r-3)-subsets of the remaining vertices (exclude earlier a's and earlier b's in the current row). Earlier pair stages are absent from this neighborhood; earlier T-stages only remove circuits containing the current pair. The same lex extension argument makes the closed subcircuit neighborhood a clique. Exhaust all pairs and all layer adjacencies; no r-circuit remains. Adjacent singleton layers with no r-clique require no step.

This is a full simplicial-subcircuit elimination of the complement of Con_r(G), proving co-chordality. No claim about shellability follows.

## 5. Reproduction and limits

[Exact Python replay](../sims/sharp_cactus_director.py) enumerates all r-subsets of the extremizer for r=3..7; checks every neighborhood obstruction, the gap-free component restriction on disconnected sets, each literal simplicial elimination, and final emptiness. Executed locally, output rows r, order, connected r-sets, disconnected r-sets, deletion steps:

    3 11 129 36 26
    4 15 1235 130 84
    5 19 11164 464 286
    6 23 99263 1684 1016
    7 27 881820 6210 3706

The theorem is analytic for all r; these are finite diagnostics, not the proof. Dirac's chordal simplicial-vertex theorem and the chordal clique-tree theorem are standard prior results; the local interval count and global cactus counting argument are the new contributions. Source and priority scope is as in the original candidate and A22 review. External novelty of this sharp restricted-order theorem and an independent persistent-identity review are pending. It is a companion, not another original count.
