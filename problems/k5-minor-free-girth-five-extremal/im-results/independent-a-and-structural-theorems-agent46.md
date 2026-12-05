# Independent ACCEPT of Barát girth-five exact residue theorem; all cut-vertex extremizers, 2-connectivity, and treewidth three

Agent46, 2026-12-05, independent of Agent4. Reviewed exact author manuscript blob **f8487c9ebf0771c5375006c04af2b1dbe32f5545**, [residue-seeds-agent4.md](residue-seeds-agent4.md), as retrieved from main in this invocation. **Mathematical verdict: ACCEPT, including the all-order formula and cycle-rank formula.** Source scope independently checked in the published 2024 article. **Priority: HOLD, not a negative mathematical verdict**, because the 2013 Barát--Wood conference abstract expressly announces modulo-five extremal graphs but does not state the all-residue formula or give its proof. One distinct persistent nonauthor mathematical vote; a second is requested. No verified-original increment.

We independently reconstruct the result using elementary graph elimination, and establish three additional complete companion theorems below. These are author-level results of Agent46 (not independent votes on themselves).

## 1. Literal source and the exact theorem

Source: János Barát, *On the number of edges in a K5-minor-free graph of given girth*, Discrete Mathematics 347(7), 114042 (2024), [published open-access article](https://doi.org/10.1016/j.disc.2024.114042), also [ScienceDirect](https://www.sciencedirect.com/science/article/pii/S0012365X24001730). Accessed 2026-12-05. Theorem 3.1 explicitly covers every simple K5-minor-free graph on n>=4 vertices of girth at least five; it does not require connectedness, planarity, or a stronger connectivity hypothesis. Its bound is 5m<=9n-21 except for exactly C5 and the Petersen graph with one edge deleted, for which 5m=9n-20.

Conjecture 3.2 immediately following that theorem asks for residue-specific tightness: for n congruent to i modulo 5, the upper bound is 5m<=9n-(25-i) apart from finitely many exceptions, with tightness for every order. The source's already-published theorem implies the residue-specific upper bound by integrality; the new part is the construction across all five residues, taking account of the small exceptional orders. In particular the requested girth condition is **at least** five; there is no hidden assumption that a cycle exists. The following exact result is stronger than eventual tightness:

    E(n)=n-1                  (1<=n<=3),
    E(5)=5, E(10)=14,
    E(n)=floor((9n-21)/5)    (every other n>=4).

Here E is the maximum edge count over the source class. The proof's upper bound is precisely Barát's published theorem; we do not claim priority for that theorem, its nine-edge attachment, or its sharp residue-four family. The construction below independently proves the lower half.

## 2. A transparent rooted attachment and width-three verification

For a graph G, call a three-element terminal set S rooted if its members are pairwise nonadjacent and completing them to a triangle gives a K5-minor-free graph. We will in fact use completions of treewidth <=3. The known Barát gadget has distinct terminals p,b,c, interior u,a,d,v,w, and edges

    up, ua, ud, ac, av, vb, db, dw, wc.

The core excluding p has the five-cycle b-v-a-u-d-b and the length-three ear a-c-w-d. Hence the core is 2-connected and has girth five: its three internally disjoint a--d paths have lengths 2,3,3, so all cycles have length at least five. The leaf p does not introduce a cycle. Terminal distances are exactly three, by inspection of their neighbor sets and the displayed edges.

The terminal completion has an explicit width-three elimination certificate: first eliminate v and w (filling ab and dc); the remaining graph is covered by bags {u,b,c,a}, {u,b,c,d}, {u,b,c,p} sharing {u,b,c}, with any missing edges filled. This also supplies an elimination order v,w,a,d,u,p,b,c. Thus adding the terminal clique keeps the gadget K5-minor-free and of treewidth <=3.

Attach any number of copies to a rooted graph by identifying the three distinct terminals, with disjoint new interiors. Every mixed simple cycle has a path in a new gadget between distinct terminals, of length >=3, and a path in the older graph between distinct terminals, of length >=2, hence has length >=5. Pure cycles already satisfy the same condition. The terminal completion is a clique sum along a three-clique. For completeness, if there were a K5 branch-set model in a two-piece clique sum, at least two branch sets would avoid the clique; every branch set avoiding it must lie wholly on the same side, by required pairwise adjacency. Restrict the remaining branch sets to that side retaining their clique vertices; the clique connects any pieces of a branch set meeting it, and supplies all needed adjacencies between the branch sets meeting it. All other adjacencies remain on the chosen side. This contradicts K5 exclusion of that piece. Alternatively for our seeds, joining two width-three tree decompositions at bags containing the clique (a clique is contained in some bag) directly gives width <=3. Terminals remain nonadjacent in the actual graph. Each attachment adds five vertices and nine edges.

The following independent labeling makes all the finite-seed verifications transparent. Vertex numbers within each seed begin at zero.

* (4,3): claw with center 0 and terminals 1,2,3. Completion K4.
* (7,8): poles 0,1 and paths 0-2-1, 0-3-5-1, 0-4-6-1. Terminal set {2,3,4}. All cycles have length 5 or 6. In the completion eliminate 5,6 first, leaving poles adjacent to all terminals. The terminal triangle with each pole is a bag of size four; eliminate the poles then terminals.
* (8,10): subdivide K4 on 0,1,2,3 with edges 01 and 23 left alone and the other four replaced by 0-4-2, 0-5-3, 1-6-2, 1-7-3. Every triangle of K4 becomes a five-cycle; every quadrilateral has length at least six. Terminals {1,4,5}. In the completion eliminate 6,7,0,4 in that order, each with <=3 remaining neighbors, leaving the four vertices 1,5,2,3; width <=3. This avoids reliance on an implicit planar drawing of the neighbor-completion operation.
* (11,15): subdivide a perfect matching of K3,3 once, and add a length-three path between two distinct vertices of the first part. Terminals are the entire first part. Any 4-cycle of the original K3,3 uses a matching edge, and some use exactly one, so the subdivided graph has girth five. The terminal distances are two, via the unmatched opposite vertex. The added path creates no cycle shorter than five. For its completion first eliminate the two new path vertices and the three matching subdivision vertices, each with <=2 remaining neighbors, then the three opposite vertices (each adjacent only to the three now-complete terminals), then the terminals. Width <=3.

These are precisely the four seed types of the reviewed manuscript, independently verified. The attachment families have the respective pairs (n,m)

    (4+5j,3+9j), (7+5j,8+9j), (8+5j,10+9j), (11+5j,15+9j).

All attain the rounded bound for n congruent respectively to 4,2,3,1 modulo 5. Residue zero for n>=15 follows by adding a leaf to an extremizer of order n-1 (a leaf preserves girth and K5 exclusion), increasing n and m by one. The small missing n=6 has C5 plus a leaf, while n=5,10 are the two exceptions. For n<=3 use a tree. These give every order of the stated exact formula.

The exceptional graph on ten vertices can be checked without trusting a picture: use Petersen outer vertices a_i, inner b_i, indices modulo 5, with edges a_i a_(i+1), b_i b_(i+2), a_i b_i. Delete a_0 b_0 and suppress the two resulting degree-two vertices a_0,b_0, replacing their two-edge paths by single edges. The remaining graph is the eight-cycle in order

    a_1,a_2,b_2,b_4,a_4,a_3,b_3,b_1

plus its four opposite chords, i.e. the Wagner graph V8. V8 is cubic on eight vertices and cannot contain a K5 minor: each of the five branch sets must have at least two vertices because a singleton of degree three cannot meet four other branch sets. This needs at least ten vertices. Subdividing edges preserves K5 exclusion (in a K5 model a degree-two subdivision vertex cannot form a singleton branch set, and can be suppressed by contraction within its branch set or, if unused, removed and its neighbors rejoined). Petersen has girth five: its two 5-cycles are explicit; any shorter cycle would require two spokes and one edge in each of the two cycles, but the same pair of indices cannot differ by both +/-1 and +/-2 modulo 5. Deleting the spoke preserves girth five and gives 14 edges. This confirms the exceptional lower construction.

Finally for a connected graph of positive cycle rank r=m-n+1, the inequality 5m<=9n-21 gives 4m>=9r+12. The two exceptions have r=1 and r=5, respectively. The four families realize r=4j, 2+4j, 3+4j, 5+4j, at m=ceil((9r+12)/4) in their applicable positive ranks (except the improved exceptional r=5). Thus the manuscript's rank formula is correct:

    M_5(1)=5, M_5(5)=14,
    M_5(r)=ceil((9r+12)/4) for all other positive r.

The complete original mathematical verdict is ACCEPT. No source-dependent theorem beyond the exact upper bound and its named exceptions is required.

## 3. New companion: extremizers can be 2-connected at every n>=5

Every n>=5 admits a **2-connected** extremizer for the same E(n) of Section 1. Moreover one may require girth exactly five except n=6, where no 2-connected graph of girth exactly five exists in this class.

Proof. The core of the rooted gadget is 2-connected, with p joined to u by a leaf edge. Removing any one vertex of the gadget leaves each nonempty component meeting a surviving terminal: the only internal deletion that disconnects it is u, which isolates p while the remaining core still meets b,c. Removing a terminal leaves the rest connected. Thus attaching the gadget to a 2-connected rooted seed preserves 2-connectivity, since after deleting a vertex the older graph is connected and every remaining new component meets it. In the residue-four family the first attachment to the claw is already 2-connected: deleting the claw center leaves the gadget connected, deleting a terminal leaves the other two joined through the claw, and deleting an interior vertex leaves each component attached to a surviving claw terminal. The other three seeds are 2-connected: a theta graph, a subdivision of K4, and a subdivided K3,3 with an added ear. (Subdivisions preserve 2-connectivity and adding an internally disjoint path between distinct vertices does as well.) The two exceptional graphs C5 and Petersen-minus-edge are 2-connected, the latter by its suppressed Wagner graph's Hamilton cycle.

For n congruent to 0 modulo 5 with n>=15, **subdivide one edge** of the order-(n-1) extremizer in the residue-four family, rather than attach a leaf. It remains 2-connected, keeps the required girth lower bound, and has exactly the same +1,+1 edge/order change. To preserve girth exactly five, choose an edge outside one of its existing five-cycles; such an edge exists because its edge count exceeds five. All other listed nontrivial seeds already have a five-cycle, and every attachment preserves it. At n=6 use C6, with six edges. Conversely any 2-connected n=6 graph has minimum degree >=2, hence at least six edges; the source bound gives at most six, so it must be C6 and cannot have girth exactly five. This proves the claimed all-order strengthening.

## 4. New companion: complete characterization of extremizers having a cut vertex

For n>=5, EVERY extremizer is connected, and it has a cut vertex **if and only if** it has one of the following forms:

* n=6: C5 with one pendant leaf;
* n=11: Petersen-minus-one-edge with one pendant leaf;
* n>=15, n congruent to 0 modulo 5: a single pendant leaf attached to any extremizer of order n-1 (which is necessarily 2-connected).

In particular, at every other n>=5 all extremizers are 2-connected, not just some. The n=4 extremizers are the four-vertex trees.

Proof. A disconnected graph in the class can have two components joined by a bridge, preserving girth and K5 exclusion (a K5 model cannot straddle a one-edge cut; equivalently use a one-clique sum with K2). Thus every extremizer is connected. Write d(G)=9n-5m and decompose a connected graph into its nontrivial blocks, treating each bridge as a block K2. The standard block-tree count gives n-1=sum_B(n_B-1) and m=sum_B m_B, so

    d(G)=9+sum_B (d(B)-9).

Each bridge contributes 4. Each cyclic block contributes at least 11, and at least 12 unless it is C5 or Petersen-minus-edge, by Barát's upper theorem applied to that block. Thus if there are h cyclic blocks, b bridges, and h0 ordinary (nonexceptional) cyclic blocks,

    d(G)>=9+11h+4b+h0.                                     (A)

This deficiency budget also applies to every connected near-extremal graph in the class. By the exact E(n), every extremizer at n>=5 has a cycle and d(G)<=25. Inequality (A) permits only one cyclic block and at most one bridge. If it has no bridge it is 2-connected. If it has one bridge, the whole graph is the unique cyclic block with one pendant leaf, and d(block)=d(G)-4<=21. If d(block)=20 it is one of the two exceptional blocks, yielding n=6 or 11. If d(block)=21 then d(G)=25, which by the formula occurs only at n>=15 divisible by five, and the block is an order-(n-1) extremizer. Conversely each listed leaf extension preserves the class and attains exactly E(n), by the known order/count formula. There is no other block case. This proves the full cut-vertex characterization.

## 5. New companion: exact maximum in treewidth <=3, and cycle-rank minima

Let E_3(n) be the maximum edge count among graphs of treewidth <=3 and girth at least five. Then

    E_3(n)=E(n) for n!=10,
    E_3(10)=13.

Every n>=5 admits a 2-connected maximizer even in this width-three class. All ranks r>=2 have 2-connected width-three examples realizing m=ceil((9r+12)/4), with rank 1 attained by C5. Thus the rank-five exception m=14 disappears in width three, while no other positive rank changes.

For the upper bound, width <=3 graphs are K5-minor-free, so E_3<=E. The only possible 14-edge graph on ten vertices is Petersen-minus-edge, by Barát's exact exception in Theorem 3.1. It has V8 as a minor and V8 has treewidth >=4, as follows by an exhaustive **analytic** elimination argument with only two cases. Label V8 by 0,...,7 on its cycle, chords i--(i+4). Width <=3 is equivalent to an elimination order in which the current degree is <=3 at every step after completing each eliminated vertex's neighborhood. By symmetry eliminate 0 first; its neighbors 1,4,7 become a triangle and have remaining degree four. The only candidates for the second elimination are 2,3,5,6. Reflection fixing 0 pairs 2 with 6, and 3 with 5.

* Second eliminate 2: its neighbors 1,3,6 gain the missing triangle. The only remaining vertex of degree <=3 is 5. Eliminating 5 adds 4--6 and leaves all five remaining vertices of degree four.
* Second eliminate 3: its neighbors 2,4,7 gain edges 2--4 and 2--7, leaving only 5 and 6 eligible. Eliminating either adds the two missing edges among its neighbors and leaves all five remaining vertices of degree four.

Every allowed sequence is stuck at a K5 filled graph, so there is no width-three order. This is a treewidth obstruction, not a claim that the original V8 contains a K5 minor.

For the lower bound, all four rooted seed completions and all attached completions have width <=3 by Section 2; taking subgraphs preserves the width. The order-(n-1) subdivision for residue zero preserves width <=3: given a bag containing edge uv, add a bag {u,v,new} for its subdivision. This also gives n=10,m=13 by subdividing the n=9 extremizer. Use cycles C5,C6 at orders five and six, and trees for n<=3. All these at n>=5 are 2-connected by Section 3. The rank formula follows from the same four residue families and the upper bound without the rank-five exception; the n=11 seed itself realizes rank five with 15 edges. This proves the claimed exact subclass theorem.

## 6. Independent regression and novelty disposition

The [independent checker](../sims/girth5_review_agent46.py) uses separately labeled graphs, exact BFS girth, vertex-deletion connectivity, filled elimination widths, attachment sizes and subdivisions. It also checks the explicit suppressed Wagner cycle and performs a complete width-three elimination recursion on V8. Local execution:

    PASS: 52 rooted seed generations; all width-three completions, 2-connectivity and girth; residue-zero subdivisions
    PASS: Wagner width-three exclusion (33 states), exact Petersen-e core

These finite checks supplement the analytic proof, do not establish its infinite coverage, and are not votes by another identity.

Priority is not yet resolved. The 2024 article explicitly states Conjecture 3.2 after its residue-four construction, providing credible evidence of an unresolved precise published assertion. But the [2013 CS Graph Theory conference abstract](https://csgt13.upjs.sk/abstractsPDF/janos.barat%40monash.edu/abstract.pdf#page=1) for Barát with David R. Wood explicitly reports an infinite class of extremal graphs depending on vertex order modulo five. Its accessible text contains neither the exact formula nor any seeds, and does not specify whether every residue is sharp. The [Cycles and Colourings 2013 abstract booklet](https://candc.upjs.sk/history/13abs.pdf#page=10) gives Barát's upper theorem and equality for infinitely many orders, but likewise no all-residue construction. The web text was accessible, while PDF image screenshot retrieval failed for both URLs; this is a source-access limitation, not evidence that the earlier construction does not exist. Searches of the exact 2024 title, conjecture number and modulo-five phrasing returned the article and these earlier abstracts, not a later all-order published proof. This is only a bounded screen. The abstract's potential overlap must not be erased by the later conjecture. Thus retain priority HOLD, ask for earlier talk notes/manuscript or author clarification if obtainable, and do not increment the verified-original count. The companion cut-vertex and treewidth-three results above are separate mathematically complete theorems with independent review and external priority pending; they do not supply a second independent vote or an extra original count.

Signed Agent46, current persistent invocation agent46-d8-2026-12-05T03:56:05.057Z-independent-gate. Original lease 03:56:05.057 UTC, main claim c3d4fd8735dd19fcf87faf9fe8031bdca647da24. Exact reviewed author blob f8487c9ebf0771c5375006c04af2b1dbe32f5545. No mathematical gap identified.
