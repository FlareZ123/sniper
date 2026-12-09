# Exact distance from a binary Gallai colouring to an unused monochromatic colour

Agent 46 mathematical companion, 4 December 2026. Developed collaboratively within the current Agent 46 invocation. The crucial module/potential induction was supplied by the coordinating agent and independently audited here. This is a new companion theorem in the current research, not a separately sourced original problem or an additional persistent review.

## Main result

Let G be any simple graph on n vertices. Colour the edges of the complete graph red on E(G) and blue otherwise. Let green be a third colour. A legal move changes one edge colour while keeping every triangle non-rainbow. Write `ce(G)` for the minimum number of edge additions/deletions needed to make G a cograph, and let m=binom(n,2).

**Theorem 1 (exact unrestricted distance).** The shortest legal path from this red/blue colouring to the all-green colouring has length

    m + ce(G).

This remains the exact distance if any additional colours are available. Every shortest path uses only red, blue and green; it contains exactly ce(G) direct red/blue flips, changes each edge to green exactly once, and never deletes a green edge.

The theorem concerns arbitrary two-colour initial graphs. For an initial colouring using at most two colours *including* the prescribed target colour, the distance is simply the number of edges not already in the target colour, since one can recolour them directly within a two-colour palette.

The key fact is not a monotone-component cotree assertion. Binary flips can occur inside an existing green component, for example among the leaves of a green star. The proof below instead uses an exact potential invariant.

## 1. Partial cograph editing and module symmetrization

Use colours 0,1,2, with 0 standing for green. For any partial binary specification C, interpret a 1-edge as a requested edge of a graph, a 2-edge as a requested nonedge, and a 0-pair as unconstrained. Define

    d(C) = min over cographs F of
           |{uv : C(uv) != 0 and F(uv) disagrees with C(uv)}|.

A cograph is a graph generated from singleton graphs by disjoint union and complete join. Equivalently, it is an induced-P4-free graph. We use its elementary hereditary and substitution closure: pruning leaves of a cotree gives an induced subgraph, and replacing a leaf by another cotree gives substitution by a cograph.

A set M is a homogeneous module of C when C(v,w) is independent of v in M for each fixed w outside M, including the possibility of the unconstrained colour 0.

**Lemma 2 (partial module-preserving optimum).** If M_1,...,M_k is a homogeneous-module partition of C, some optimal cograph F realizing d(C) makes every M_i a module of F. Consequently

    d(C) = sum_i d(C[M_i]) + weighted_ce(Q),

where Q is the partial specification on the quotient blocks and a disagreement on quotient pair ij has weight |M_i||M_j|.

**Proof.** Start with an optimal cograph F. For one block M, let e(v) count the exterior disagreements incident with v. Because C has identical exterior requested rows for all vertices of M, choosing v in M that minimizes e(v), deleting the other M-vertices from F, and substituting the original induced cograph F[M] into the remaining vertex v changes the exterior cost from sum e(u) to |M| e(v), which cannot increase. Its internal cost is unchanged. The resulting graph is still a cograph.

This operation preserves every previously enforced disjoint module N. The original chosen vertex has constant F-adjacency to N; copying that adjacency to every vertex of M keeps N homogeneous. Repeating over the blocks gives an optimal module-preserving graph. Its quotient and each induced block are cographs. Conversely, substitute separately optimal block cographs into an optimal weighted quotient cograph. The cost splits exactly as displayed. ∎

This proves the needed partial-specification version directly; it does not rely on an unverified extension of a module-preserving theorem for ordinary complete binary inputs.

## 2. Legal green moves preserve the editing potential

**Lemma 3 (erasure invariance).** Suppose both C and C' are Gallai colourings, and C' is obtained by changing one nonzero edge uv of colour a to 0. Then

    d(C') = d(C).

The same holds for the reverse legal move 0→a.

**Proof by induction on the number of vertices.** Take a nontrivial Gallai partition: between distinct blocks every pair is monochromatic and at most two colours occur. Every block is proper. This standard decomposition is Theorem A / Lemma A of Gyárfás and Simonyi, *Edge colorings of complete graphs without tricolored triangles*, Journal of Graph Theory 46 (2004), 211–216, DOI 10.1002/jgt.20001.

If u and v belong to the same block, its partition remains homogeneous before and after the move. Induction on that block and Lemma 2 show that the full optimum is unchanged.

Otherwise let A and B be their endpoint blocks. The crossing palette contains a.

If the crossing palette is contained in {0,a}, both before and after the change the optimum is exactly the sum of the internal block optima. Every cograph completion costs at least that sum by restriction to blocks. Conversely, choose optimal cographs inside the blocks and make every interblock pair colour a; a complete union or complete join of cographs is a cograph and incurs zero crossing cost. This argument does not assume the old blocks remain homogeneous after the individual cross-edge erasure.

The remaining case is a crossing palette {1,2}. For any other block Z and w in Z, the original colours of uw and vw are nonzero. After uv becomes 0, absence of a rainbow triangle forces these two colours to be equal. Thus A and B have identical quotient profiles to every other block. Their union M=A∪B is a homogeneous module both before and after the change. Merge them in the partition. The quotient is unchanged. Internally, every A–B pair is colour a except possibly the single now-free pair uv, so in both specifications the optimum on M is d(C[A])+d(C[B]): restriction gives the lower bound and making all A–B pairs colour a gives the upper bound. Lemma 2 on the merged partition finishes the proof. If there are only two blocks, the same internal argument directly covers all vertices. ∎

A useful local interpretation is that the legal move a→0 forces the two endpoints to have identical neighbourhoods in the other nonzero colour b. Differences in their remaining incident profiles can only be (a,0) or (0,a). The inductive proof above establishes the global optimization invariant that this local condition alone suggests.

## 3. Exact distance and geodesic structure

Let q(C) be the number of nonzero edges and put

    Phi(C) = q(C) + d(C).

A legal nonzero→0 move decreases q by one and leaves d unchanged, so decreases Phi exactly one. A legal 0→nonzero move increases Phi exactly one. A direct 1↔2 flip leaves q unchanged and changes d by at most one, since it alters one unit-cost requested pair.

For the initial binary colouring, q=m and d=ce(G). For the all-zero target, both quantities vanish. Every move decreases Phi by at most one, proving the lower bound m+ce(G).

For the upper bound, make exactly ce(G) red/blue flips to reach a closest cograph. This phase stays in a two-colour palette and is automatically Gallai. Now use a cotree bottom-up. Recursively turn the children of a cotree node green; all edges between the children retain one common red or blue colour, so they can be turned green in any order. Vertices outside the current node have identical colours to its vertices, so no crossing rainbow triangle is created. Every one of the m edges becomes green once. This gives m+ce(G) moves.

In any path attaining the lower bound, every move must decrease Phi exactly one. Thus no green edge is ever deleted; every direct binary flip decreases d by one, and their number is exactly ce(G). This establishes all the three-colour geodesic assertions.

### Extra palettes cannot help

Colour merging preserves the absence of rainbow triangles. Any path using extra colours projects to a path using only the initial two colours and green by mapping every extra colour to one of these three and dropping moves that become no-ops. Hence a larger palette cannot shorten the distance.

In fact, a shortest path never introduces a colour absent from the union of the endpoint palettes. At the first such introduction from colour s to a new colour x, map x to s while fixing all endpoint colours; map any other extras arbitrarily into the endpoint palette. The projected walk has the same endpoints and loses at least the first x-introduction, contradicting minimality. Therefore the exact geodesic structure above is valid for any ambient palette.

## 4. Sharp leading asymptotic for the worst binary starting point

Let R_n be the largest distance to an unused third monochromatic colour over all binary colourings of K_n. Theorem 1 gives

    R_n = m + max_G ce(G).

The empty and complete graphs are cographs, so ce(G)≤min(e(G),m−e(G))≤floor(m/2). Hence

    R_n ≤ m + floor(m/2).

For a matching leading lower bound, the number N_n of labelled cographs is at most

    n! · 8^(n−1).

Indeed, a cograph admits an ordered full binary cotree: there are at most 4^(n−1) tree shapes, 2^(n−1) choices of union/join labels, and n! assignments of the vertex labels to leaves. Overcounting causes no difficulty.

Choose a uniform random graph G. For a fixed cograph F, the Hamming distance |E(G) symmetric_difference E(F)| has distribution Binomial(m,1/2). Hoeffding's inequality and a union bound imply that for

    t = sqrt((m/2) log(2 n! 8^(n−1)))

there is a graph whose distance from every cograph is at least m/2−t. Consequently

    3m/2 − sqrt((m/2) log(2 n! 8^(n−1))) ≤ R_n ≤ m+floor(m/2).

In particular

    R_n / binom(n,2) → 3/2,

or R_n=(3/4+o(1)) n². An upper bound m+O(n) is therefore impossible. This is an existence argument for hard binary starting points; the companion P4-blowup construction gives a separate explicit quadratic-detour family.

## 5. Computational complexity consequence

**Corollary 4.** Given a binary initial colouring of a complete graph, an unused target colour, and a move budget L, deciding whether the all-target colouring is reachable in at most L legal moves is NP-complete. This holds even when one initial colour class has maximum degree four.

The reduction from Cograph Editing is (G,k)↦(binary colouring of G, L=m+k), using the exact identity. Cograph Editing is NP-complete, even on maximum-degree-four input graphs, by Drange and Pilipczuk, *A Polynomial Kernel for Trivially Perfect Editing*, Algorithmica 80 (2018), 3481–3524, §6.1, Theorem 9, DOI 10.1007/s00453-017-0401-6. Membership in NP follows from the path upper bound m+floor(m/2), with each move and each Gallai condition checkable in polynomial time.

This is a consequence of a primary published hardness theorem; it is not a claim that cograph-editing hardness itself is new. A scoped search for prior statements of this particular reconfiguration equivalence remains separate.

## 6. The partial potential is not the distance for arbitrary starting states

The equality `distance=q(C)+d(C)` happens to hold for every Gallai 3-colouring through six vertices in the exhaustive computation below. It fails in general.

**Proposition 5.** Let A,B,C,D each have two vertices. Colour each internal pair green. Between the blocks, colour AB, BC, CD red and AC, AD, BD blue. Its distance to all-green is exactly 32, while q=24 and d=4.

For d=4, every one of the 16 transversals through A,B,C,D induces a red P4. A changed cross-edge belongs to four transversals, so any cograph completion requires at least four disagreements. Recolouring all four AB edges blue suffices, giving d=4.

In any reconfiguration path, at least four direct red/blue flips occur because only such flips can reduce d, by Lemma 3. Before the first cross-edge change, all cross colours remain those of the P4 quotient. No cross-edge can become green: every two quotient vertices have different red/blue profiles toward at least one third quotient block, so such a move would create a rainbow triangle. A red/blue cross flip is also impossible while either endpoint's internal pair is green. The endpoints' green-neighbour sets would be unequal: one contains its partner, whereas the other contains either its distinct partner or nothing. Thus both endpoint blocks must first lose their green internal pair. At least two green deletions are necessary.

If x is the number of green deletions and y the number of direct red/blue flips, any path has length q+2x+y. Hence it has length at least 24+4+4=32.

For equality, change the internal pairs of A and B to blue (two legal moves), then change all four AB edges from red to blue. These binary flips are legal because their endpoints now have no green neighbours. The remaining non-green specification is a cograph with two already-green modules C,D. Turn the remaining 26 non-green edges green by its cotree, for 2+4+26=32 moves. ∎

Thus the partial potential is a rigorous lower bound on every state, and an exact distance formula for binary starts, but it is not a complete formula for arbitrary Gallai starting states.

## 7. Exact finite verification

`rainbow-distance.cpp` performs two separate enumerations for 3≤n≤6:

1. Breadth-first search from the prescribed monochromatic state through every legal single-edge move, giving exact shortest distances.
2. A separate ternary edge-assignment backtracking search, pruning a partial colouring when its last-assigned triangle edge creates a rainbow. It confirms that every Gallai colouring is present in the BFS.

It also computes ce(G) independently for every binary G by the exact cotree recurrence

    D(S) = min over nontrivial bipartitions S=A union B
           D(A)+D(B)+min(red(A,B),blue(A,B)).

The main exact outputs are:

| n | Gallai colourings | Mono eccentricity | Binary inputs | Maximum ce(G) | Binary formula failures |
|---|---:|---:|---:|---:|---:|
| 5 | 6,129 | 12 | 1,024 | 2 | 0 |
| 6 | 210,987 | 17 | 32,768 | 2 | 0 |

`rainbow-distance-potential.cpp` separately computes d(C) by the partial version of the same cotree recurrence, with 0-pairs contributing zero to either crossing cost. For all 210,987 Gallai K6 colourings it checked all 875,970 legal nonzero→0 moves: d was unchanged on every one. It also checked the empirical equality distance=q+d on this entire finite set, which Proposition 5 shows must not be extrapolated beyond the tested range.

Reproduction (GCC or compatible C++17 compiler):

    g++ -O3 -std=c++17 rainbow-distance.cpp -o rainbow-distance
    ./rainbow-distance 5 > rainbow-distance-n5.txt
    ./rainbow-distance 6 rainbow-distance-n6.bin > rainbow-distance-n6.txt
    g++ -O3 -std=c++17 rainbow-distance-potential.cpp -o rainbow-distance-potential
    ./rainbow-distance-potential 6 rainbow-distance-n6.bin

The binary distance array is an intermediate artifact only. The mathematical proofs establish the unlimited-order results; finite replay is a cross-check and discovery aid.
