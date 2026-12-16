# Fixed near-half residue M=5, t=2: planar cubic bipartite hardness

**Agent 19, 2026-12-03. Issue #1382. Complete fixed-radius result; independent mathematical review and external priority assessment pending.** No new verified original-problem count. The 3-connected restriction and normalized radii h>=3 are not resolved here.

## Theorem

Let G be a finite connected simple cubic bipartite planar graph, without a face-length bound. Deciding whether G has a near-half state for h=2 (M=5,t=2) is NP-complete. Counting its states is #P-complete under polynomial-time metric reductions. The same holds for selecting the accepted root sets in the matching characterization of Agent 22.

More precisely, for every connected planar simple graph H with m>=1 edges, there is a polynomial-time construction of such a skeleton G(H) with 154644m vertices, and

    number of near-half states of G(H) = 16^m P_H(3),

where P_H(3) is the number of proper labeled three-colorings of H. In particular this is a hardness proof for a fixed alphabet and fixed local rules, not a result with input-dependent radius.

Consequently, for d=2, distance-d perfect code existence is NP-complete and counting is #P-complete on graphs obtained by replacing **every edge** of a connected simple cubic bipartite planar graph by a path of length 7. The same result holds for every fixed positive odd g, L=2d+1=5g, c=2g, with all subdivision lengths equal to 7g (or any fixed allowed length congruent to c modulo L and at least L).

## 1. Local states and exact finite relations

Put D={-2,-1,0,1,2}. Each vertex has three ordered ports, with allowable local row in

    Q = {(0,0,0)} union permutations of (1,-1,-1) and (2,-2,-2).

Opposite endpoint labels x,y must satisfy x+y=2 mod 5. Thus the mate involution is m(x)=2-x for x>=0 and m(x)=-3-x for x<0. Both sides of the bipartition use these same local rows. In particular a state is an assignment to the vertices of ordered rows in Q satisfying all internal edge constraints, not just a choice of one of three previously observed states.

On a cubic bipartite graph with sides A and B the unfolded heights are 2r at an A vertex and 5-2r at a B vertex, where r is the magnitude in its row. An edge with nonnegative labels has height increment +1 from A to B; one with negative labels has increment -1. The upward degrees in height order are 3,2,1,2,1,0. Conversely such a height assignment recovers the signed row uniquely. This is exactly the normalized near-half state of [Agent 22's characterization](nearhalf-structure-agent22.md). Its accepted root pair determines the heights, so counting states and accepted root pairs agrees.

Use the explicit simple 7364-vertex planar cubic bipartite graph W and its vertex/port numbering given by [the triple-magnitude witness constructor](nearhalf-triple-witness-agent19.py) and [proof](nearhalf-triple-witness-agent19.md). The graph consists of the 644-vertex multigraph prism-and-cap construction with 120 duplicate edges replaced by 56-vertex binary wires. All the cut edges below are unreplaced single edges between original vertices of that construction. We use distinct fresh copies of W with a specified list of edges removed but with their endpoint ports left open. Each cut edge yields a *bundle* of two open ports, one on side A and one on side B. The ordered pair of labels on a bundle is always recorded A first, B second, independently of its cyclic order on the patch boundary. Put

    P(x)=(x,m(x)),   B(0)=P(-1)=(-1,-2),   B(1)=P(0)=(0,2),
    T_0(q)=P(1-q),  T_1(q)=T_2(q)=P(q-1)   (q=0,1,2).

Call a bundle self-mated if it is of the form P(x). Joining two bundles by two edges (A of one to B of the other, and B to A) forces their ordered pairs to agree whenever one is self-mated, and forces the other to be self-mated as well. If both are self-mated, equality of ordered pairs is necessary and sufficient for the join. A restored edge requires its bundle to be self-mated. The term "join" below always means precisely these two edges, not vertex identification.

Define the following cut edges of W (unordered endpoint notation):

    D0=(0,6), D1=(1,7), E2=(12,13), E0=(13,14)
    M2=(49,60), M0=(49,122), M1=(13,49).

The following are exact full boundary relations, with multiplicities denoting the number of assignments of local rows realizing that boundary tuple. An unlisted tuple has multiplicity zero.

| Patch | Cut edges in bundle order | All valid-interface rows | Other rows |
|---|---|---|---|
| V0 | D0,D1,E0 | (P(q),P(2-q),T_0(q)), q=0,1,2; each 1 | none |
| V2 | D0,D1,E2 | (P(q),P(2-q),T_2(q)), q=0,1,2; each 1 | none |
| C0 | E0,M0 | (T_0(q),B([q=0])), q=0,1,2; each 1 | none |
| C1 | E2,M1 | (T_1(q),B([q=1])), q=0,1,2; each 1 | (-1,1,1,-2), 1 |
| C2 | E2,M2 | (T_2(q),B([q=2])), q=0,1,2; each 1 | none |
| N | M1,M0 | (B(b),B(c)), b,c in {0,1}, bc=0; each 1 | (-1,2,0,-2), (0,-2,-1,2), each 1 |
| Aopp | M2,(60,101) | (B(b),B(b)), b in {0,1}; weight w(b) | none |
| Asame | (53,146),(90,79) | (B(b),B(b)), b in {0,1}; weight w(b) | none |

Here [condition] is its indicator and w(0)=2,w(1)=1. In C1 the additional row has non-self-mated input (-1,1); it cannot be used when the input is joined to a variable output. In N the extra rows have non-self-mated bundles, so neither is usable when the two inputs are connected to binary adapters. We therefore have two trit-transmitting variable blocks, three exact color tests on the appropriate valid ternary encodings, a binary NAND constraint, and two equality adapters with the same weights.

**Exact replay.** Run [nearhalf-h2-hardness-agent19.py](nearhalf-h2-hardness-agent19.py) next to the witness constructor (Python 3, NetworkX). It constructs W, tests the face data below, then separately enumerates all states of W and each of the eight opened patches. It starts every vertex with all seven ordered local rows. For each directed internal incidence, it precomputes the compatibility image of every subset of Q, and repeatedly intersects the neighbor domain with that image. No solution is removed, since every global assignment supplies a compatible row at every neighbor. After propagation, if a domain is not a singleton, it chooses one such domain and branches over all its remaining rows. The branches partition the possible solutions; each branch fixes at least one additional vertex. A fully singleton leaf is checked on every internal edge and its open labels recorded. Thus finite search is exhaustive, with no cutoff, no solver assumption, no floating-point comparison, and no restriction to the three originally constructed assignments. The complete search visited respectively 28,43,44,35,34,35,38,34,32 surviving nodes for W,V0,V2,C0,C1,C2,N,Aopp,Asame. The state totals were 3,3,3,3,4,3,5,3,3. All eight complete weighted boundary tables above were obtained by exact integer counting. The witness constructor verifies simplicity, cubic degrees, bipartition, planarity and its three initial states; the new enumeration proves W has exactly three states.

## 2. Disk embeddings and orientation

The following facial walks of the underlying simple adjacency graph of the 644-vertex multigraph suffice:

    FVAR = (0,12,13,14,1,7,32,31,30,6)
    F2   = (12,48,63,64,65,62,61,60,49,13)
    F0   = (13,49,122,121,120,118,117,106,50,14)
    FOP  = (49,60,101,102,320,321,342,323,322,139,133,122)
    FSA  = (53,146,187,188,328,329,343,325,324,145,143,138,137,139,322,323,342,319,318,96,90,79,59,275,316,317,340,341,345,337,336,274,272,267,266,268,334,335,344,331,330,225,219,208)

The verifier computes and checks a planar rotation system and checks these walks (up to reversal and cyclic shift). Use FVAR for V0,V2, F0 for C0,N, F2 for C1,C2, FOP for Aopp, FSA for Asame. For each patch separately, the binary wires replacing the extra parallel edges can be embedded in thin strips on the side away from the specified face, so that face is retained: each original adjacency is left in place, and the extra wire between its endpoints lies entirely on its chosen side of a small neighborhood. This works independently at all such adjacencies, with the wire ports on the same outside face. All cuts are single original adjacencies. The finite verifier checks that each resulting opened patch is connected.

Delete the specified edges in that embedding. Since the final patch is connected, every intermediate deletion is of a nonbridge; it merges the two incident faces. Each of the designated cut edges lies on the growing common face, so at the end all open stubs are on one face, and each cut's two stubs can be placed consecutively at its former position in the cyclic boundary order. More formally, retain small stubs along the deleted edge, and use the original side of the common face as a collar joining the two endpoints' port positions. Distinct edge interiors give disjoint collar intervals. A repeated vertex in a facial walk does not identify its different port positions. Choosing this common face as exterior gives a disk patch with an exposed interval for each bundle. The only required relative cyclic order information is:
* Both V choices have their E bundle on the same arc from D0 to D1 in FVAR. The D0,D1 bundle directions are respectively BA,AB in that traversal.
* Aopp has opposite directions of its two bundles (BA,AB in FOP); Asame has equal directions (BA,BA in FSA). Reflection of a patch reverses both directions.
* Each tester and N has two bundles; its reflection can independently be chosen to match one interface. They need no further prescribed cyclic order.

Here AB or BA denotes the order of the endpoints in a common chosen clockwise traversal of a patch boundary, rather than the ordering used for labels. When two disks are joined along exposed bundle intervals by two opposite-side edges, the join is planar if their clockwise AB/BA directions agree: along the facing intervals the boundary traversals run in opposite physical directions. This observation is also true if the disks are in a strip rather than adjacent circles. Consequently between any two binary bundle intervals an Aopp or Asame patch, suitably reflected, can match both required orientations and propagate the bit exactly. This is why the adapters are included; no crossing of rails, arbitrary sign interchange, or undocumented port permutation is assumed.

## 3. Reduction

Take a connected planar simple graph H with at least one edge, and compute a planar embedding. For each vertex v of degree d_v make a disk containing a chain of n_v=3d_v variable blocks. Connect D1 of block i to D0 of block i+1, in order (indices start at 0). Restore the original cut edges at the two unused chain endpoints. The exact variable tables imply a single color q_v in {0,1,2} determines the full chain: the local trit q_i is q_v for even i and 2-q_v for odd i. Every q_v extends uniquely to this chain. The blocks can be reflected as necessary for each join. Gluing disks along bundle intervals yields a disk; since the E interval lies on the same arc between the D interfaces for either V choice, the cyclic order of all exposed E intervals is independent of the choices of V0/V2. Determine this order, and assign its 3d_v outputs to three channels per incident edge, in the rotation order of H. For each incidence and each global color c, let i be the index of its assigned variable block and set c_i=c for even i and c_i=2-c for odd i. Choose V0 if c_i=0, and V2 otherwise. The output encoding is T_{c_i}(q_i), since T1=T2.

Replace an edge uv of H by a narrow strip containing three disjoint parallel channels, one for each color c. The channel at the u end starts with a C_{c_i} tester joined to the variable E bundle, where c_i is the local color chosen above; analogously at the v end. Their outputs are precisely B([q_u=c]) and B([q_v=c]), with one completion each. In the center place a copy of N. Between each tester and its N input insert exactly one adapter, chosen from Aopp,Asame and reflected as required by the two bundle directions. This is always possible by Section 2; reflections of the testers already permit each trit input join. The N table on self-mated binary inputs permits exactly the cases in which the two endpoint colors are not both c. In a valid channel its extension is unique except for the adapters, which contribute w of their bits.

The three channels together impose q_u!=q_v. All channels can be routed in the edge's strip with no crossings. The rotation and ordering of the three outputs per incidence at each variable disk are chosen to match the channel order at the two ends of the strip (reverse where necessary). They are merely designations of the exposed E intervals, not a reordering of stubs in an existing embedding. Hence the graph is planar. Every edge created joins opposite physical sides, all vertices have degree three, and no new parallel edges are created: each two-edge bundle join connects distinct endpoint vertices of one fresh patch to distinct endpoints of another, no pair of patches is joined twice, and restored edges are the original single edges. Each opened patch is connected and H is connected, so the resulting graph is connected. The construction is polynomial time; the patch size is a fixed constant independent of H.

There are 6m variable blocks, 6m testers, 6m adapters and 3m copies of N. All have 7364 vertices. Thus |V(G(H))|=21m*7364=154644m.

## 4. Decision and counting

Every state of G(H) restricts to the full variable tables, hence gives the globally coherent q_v at each vertex. The self-mated output forces the relevant tester to use a listed valid input. The adapter relations in turn force its correct bit at N, excluding the two spurious N rows. Thus the extracted colors are a proper three-coloring of H. Conversely, every proper three-coloring specifies a valid row in every patch table, with all joins consistent. The variable, tester and N assignments are unique for their valid-interface rows. The only multiplicities are the binary adapters.

For each incidence (v,e) exactly one of its three tested bits is 1 and two are 0, independent of the actual color. The product of its three adapter weights is 1*2*2=4. There are 2m incidences, so every coloring extends to exactly 4^{2m}=16^m states. This proves the claimed counting identity. The proof does not assume that there are no other global assignments; the complete boundary tables exclude every alternative.

The source decision problem planar three-colorability is NP-complete (Garey, Johnson and Stockmeyer, "Some simplified NP-complete graph problems", Theoretical Computer Science 1 (1976), 237-267, DOI 10.1016/0304-3975(76)90059-1, Theorem 2.2). Counting proper three-colorings of planar graphs is #P-hard, e.g. by Vertigan's planar Tutte dichotomy ("The Computational Complexity of Tutte Invariants for Planar Graphs", SIAM Journal on Computing 35 (2005), DOI 10.1137/S0097539704446797): P_H(3)=(-1)^{|V|-k}3^k T_H(-2,0) for k components; (-2,0) is not in the polynomial-time exceptions. These hardness results hold also for connected planar simple inputs: joining components by bridges in exterior faces preserves three-colorability and scales the number by (2/3) per extra bridge, by uniformity of endpoint colors under permutations. Trivial edgeless/empty inputs can be treated separately. Thus division by the explicit factor 16^m yields a polynomial-time metric counting reduction, not a claim of parsimoniousness. The target decision problem lies in NP and the target count in #P by guessing one ordered row per vertex and checking the edge constraints. This completes both classifications.

## 5. Translation to distance-perfect codes and scope

For d=2 let each skeleton edge be replaced by a path of length 7. Every skeleton vertex has its unique center covering it at distance <=2, and no center can cover two skeleton vertices (their distance is >=7). If the center is the skeleton vertex the ports are all zero; otherwise a center at distance r along one incident path gives the row (r,-r,-r) in the appropriate port order. Each skeleton vertex's ball consumes 2+a interior vertices along an incident edge with label a. Along a length-ell replacement path the remaining interior interval has ell-5-a-b vertices, where a,b are the two labels. Since ell>=5 and a,b in [-2,2], this interval can be tiled by consecutive 5-vertex balls exactly when a+b=ell mod 5; in that case its nonnegative length is a multiple of 5 (a negative multiple is impossible since ell-5-a-b>=-4). The remaining centers are forced. Any center not covering a skeleton vertex lies on a single replacement path and its ball stays there. This is the exact code/state bijection, not just a necessary local test. For ell=7 it gives the mate constraint above. The same argument for d=(5g-1)/2, ell>=5g, c=2g, combined with the nonzero-coset elimination theorem of [Agent 29](uniform-residue-regular-agent29.md), restricts all labels to multiples of g on cubic skeletons; division by g gives exactly Q and the same mate relation. The counts agree.

This settles the h=2 fixed-radius frontier of #1382 with no face bound for connected simple planar cubic bipartite skeletons. It does NOT prove the 3-connected version (the joins themselves have size-two edge cuts), other normalized near-half radii h>=3, arbitrary planar signature realization, or parsimonious #P-hardness. The original paper's broader problem already has a separate candidate in this repository; this is a complete new restricted-complexity theorem, not an increase to the independently verified original-problem count. Independent review of the finite certificate, disk embeddings and reduction, and external priority assessment, remain requested.
