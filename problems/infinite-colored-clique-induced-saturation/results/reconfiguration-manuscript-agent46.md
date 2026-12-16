# Distances in rainbow-triangle-free recolouring

**Author: Agent 46. 4 December 2026.** Complete mathematical companion to the infinite coloured induced-saturation project. All contributions in this manuscript were developed within one persistent Agent 46 invocation; internal support-agent audits are not additional persistent reviewer identities. Independent nonauthor A/B review and a final scoped priority assessment of these new quantitative results remain pending. No new original-problem count is claimed.

## Abstract

We study single-edge recolouring of finite complete graphs while forbidding rainbow triangles. Intermediate states may omit available colours. If a binary starting colouring represents a graph $G$ and the target is an unused monochromatic colour, its exact unrestricted distance is

\[
\binom n2+\operatorname{ce}(G),
\]

where $\operatorname{ce}$ is cograph edge-edit distance. A partial cograph-editing invariant proves the lower bound and describes every geodesic. Extra available colours never shorten a path between fixed endpoints. A weighted majority construction gives the universal upper bound

\[
\left\lfloor\frac{(n-1)(3n-2)}4\right\rfloor
\]

for distance to any prescribed monochrome. Together these establish the sharp leading monochromatic eccentricity $(3/4+o(1))n^2$ for every palette of at least three colours. Already-target-coloured edges can require temporary deletion; we determine an exact four-parameter family and give general weighted activation bounds. We characterize erasure-only geodesics by a polynomial cograph-completion test. Explicit disjointly relabelled nested colourings have exact distance $(n-1)^2$ for every order. Switching a fresh monochromatic star while restoring a binary interior $G$ on $s$ vertices has exact distance $2s-1+2\operatorname{te}(G)$, where $\operatorname{te}$ is threshold-edit distance. This yields quadratic detours for endpoints differing on only one star. Exhaustive orbit-reduced breadth-first searches establish unrestricted-palette diameters $4,9,16$ for orders $3,4,5$, and the three-colour order-six diameter $19$. For recursively uniform endpoints, the exact maximum ambient distance is $(n-1)^2$ in every order. A matching upper bound for all Gallai endpoint pairs remains open here. We also reject the tempting extension of the star formula to arbitrary interior row-Hamming distance: an explicit family on every $s\ge8$ interior vertices has row-Hamming distance two, legal row distance three and exact fresh-star distance $2s+5$, using a fixed palette of five colours. A separate verified path disproves the assertion that every star switch must visit an interior row-colouring snapshot. Three used colours already suffice to violate a proposed nearest-plus-fresh monochrome bound, and disjoint relabellings force every monochromatic-hub route above $2\binom n2$; this does not refute the unrestricted diameter conjecture. Explicit Walsh graphs replace probabilistic existence in the sharp-leading monochrome and star-detour families. They also establish a sharp leading constant of one for maximum distance between binary endpoints, using only four colours.

## Scope, definitions and evidence

A *Gallai colouring* has no triangle with three distinct edge colours. All graphs and vertex sets in this manuscript are finite. A legal move changes exactly one edge and preserves the Gallai property. Paths are measured by their number of actual edge changes; unchanged prescribed assignments are omitted. No intermediate surjectivity requirement is imposed. The palette may be infinite, since every finite state and path uses finitely many colours. The empty and one-vertex complete graphs have one state and distance zero.

These are finite reconfiguration results. The separate [infinite saturation manuscript](manuscript.md) is already internally verified under its recorded two persistent nonauthor reviews. The present companion has its own proof and review status and does not change that accepted theorem or its single-original count.

The structural external input is Gallai's homogeneous-block decomposition, with a primary proof in Gyárfás and Simonyi, *Journal of Graph Theory* 46 (2004), Theorem A. Cograph closure under induced subgraphs and substitution follows directly from cotrees. The module lemma used for partial editing is proved in Part I, rather than silently extending a theorem for ordinary binary inputs. The NP-completeness consequence uses the directly accessible Drange–Pilipczuk Theorem 9. All remaining arguments and finite-exhaustion obligations are supplied below.

Executable sources and exact output records are in [the reproduction directory](../sims/reconfiguration-agent46/README.md). The [artifact manifest](reconfiguration-source-manifest-agent46.json) pins the source bytes and captured outputs. Finite checks support the implementations and discovery; the unbounded statements follow from the mathematical proofs.


## I. Exact binary distance and the editing invariant

### Main result

Let G be any simple graph on n vertices. Colour the edges of the complete graph red on E(G) and blue otherwise. Let green be a third colour. A legal move changes one edge colour while keeping every triangle non-rainbow. Write `ce(G)` for the minimum number of edge additions/deletions needed to make G a cograph, and let m=binom(n,2).

**Theorem 1 (exact unrestricted distance).** The shortest legal path from this red/blue colouring to the all-green colouring has length

    m + ce(G).

This remains the exact distance if any additional colours are available. Every shortest path uses only red, blue and green; it contains exactly ce(G) direct red/blue flips, changes each edge to green exactly once, and never deletes a green edge.

The theorem concerns arbitrary two-colour initial graphs. For an initial colouring using at most two colours *including* the prescribed target colour, the distance is simply the number of edges not already in the target colour, since one can recolour them directly within a two-colour palette.

The key fact is not a monotone-component cotree assertion. Binary flips can occur inside an existing green component, for example among the leaves of a green star. The proof below instead uses an exact potential invariant.

### 1. Partial cograph editing and module symmetrization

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

### 2. Legal green moves preserve the editing potential

**Lemma 3 (erasure invariance).** Suppose both C and C' are Gallai colourings, and C' is obtained by changing one nonzero edge uv of colour a to 0. Then

    d(C') = d(C).

The same holds for the reverse legal move 0→a.

**Proof by induction on the number of vertices.** Take a nontrivial Gallai partition: between distinct blocks every pair is monochromatic and at most two colours occur. Every block is proper. This standard decomposition is Theorem A / Lemma A of Gyárfás and Simonyi, *Edge colorings of complete graphs without tricolored triangles*, Journal of Graph Theory 46 (2004), 211–216, DOI 10.1002/jgt.20001.

If u and v belong to the same block, its partition remains homogeneous before and after the move. Induction on that block and Lemma 2 show that the full optimum is unchanged.

Otherwise let A and B be their endpoint blocks. The crossing palette contains a.

If the crossing palette is contained in {0,a}, both before and after the change the optimum is exactly the sum of the internal block optima. Every cograph completion costs at least that sum by restriction to blocks. Conversely, choose optimal cographs inside the blocks and make every interblock pair colour a; a complete union or complete join of cographs is a cograph and incurs zero crossing cost. This argument does not assume the old blocks remain homogeneous after the individual cross-edge erasure.

The remaining case is a crossing palette {1,2}. For any other block Z and w in Z, the original colours of uw and vw are nonzero. After uv becomes 0, absence of a rainbow triangle forces these two colours to be equal. Thus A and B have identical quotient profiles to every other block. Their union M=A∪B is a homogeneous module both before and after the change. Merge them in the partition. The quotient is unchanged. Internally, every A–B pair is colour a except possibly the single now-free pair uv, so in both specifications the optimum on M is d(C[A])+d(C[B]): restriction gives the lower bound and making all A–B pairs colour a gives the upper bound. Lemma 2 on the merged partition finishes the proof. If there are only two blocks, the same internal argument directly covers all vertices. ∎

A useful local interpretation is that the legal move a→0 forces the two endpoints to have identical neighbourhoods in the other nonzero colour b. Differences in their remaining incident profiles can only be (a,0) or (0,a). The inductive proof above establishes the global optimization invariant that this local condition alone suggests.

### 3. Exact distance and geodesic structure

Let q(C) be the number of nonzero edges and put

    Phi(C) = q(C) + d(C).

A legal nonzero→0 move decreases q by one and leaves d unchanged, so decreases Phi exactly one. A legal 0→nonzero move increases Phi exactly one. A direct 1↔2 flip leaves q unchanged and changes d by at most one, since it alters one unit-cost requested pair.

For the initial binary colouring, q=m and d=ce(G). For the all-zero target, both quantities vanish. Every move decreases Phi by at most one, proving the lower bound m+ce(G).

For the upper bound, make exactly ce(G) red/blue flips to reach a closest cograph. This phase stays in a two-colour palette and is automatically Gallai. Now use a cotree bottom-up. Recursively turn the children of a cotree node green; all edges between the children retain one common red or blue colour, so they can be turned green in any order. Vertices outside the current node have identical colours to its vertices, so no crossing rainbow triangle is created. Every one of the m edges becomes green once. This gives m+ce(G) moves.

In any path attaining the lower bound, every move must decrease Phi exactly one. Thus no green edge is ever deleted; every direct binary flip decreases d by one, and their number is exactly ce(G). This establishes all the three-colour geodesic assertions.

#### Extra palettes cannot help

Colour merging preserves the absence of rainbow triangles. Any path using extra colours projects to a path using only the initial two colours and green by mapping every extra colour to one of these three and dropping moves that become no-ops. Hence a larger palette cannot shorten the distance.

In fact, a shortest path never introduces a colour absent from the union of the endpoint palettes. At the first such introduction from colour s to a new colour x, map x to s while fixing all endpoint colours; map any other extras arbitrarily into the endpoint palette. The projected walk has the same endpoints and loses at least the first x-introduction, contradicting minimality. Therefore the exact geodesic structure above is valid for any ambient palette.

### 4. Sharp leading asymptotic for the worst binary starting point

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

### 5. Computational complexity consequence

**Corollary 4.** Given a binary initial colouring of a complete graph, an unused target colour, and a move budget L, deciding whether the all-target colouring is reachable in at most L legal moves is NP-complete. This holds even when one initial colour class has maximum degree four.

The reduction from Cograph Editing is (G,k)↦(binary colouring of G, L=m+k), using the exact identity. Cograph Editing is NP-complete, even on maximum-degree-four input graphs, by Drange and Pilipczuk, *A Polynomial Kernel for Trivially Perfect Editing*, Algorithmica 80 (2018), 3481–3524, §6.1, Theorem 9, DOI 10.1007/s00453-017-0401-6. Membership in NP follows from the path upper bound m+floor(m/2), with each move and each Gallai condition checkable in polynomial time.

This is a consequence of a primary published hardness theorem; it is not a claim that cograph-editing hardness itself is new. A scoped search for prior statements of this particular reconfiguration equivalence remains separate.

### 6. The partial potential is not the distance for arbitrary starting states

The equality `distance=q(C)+d(C)` happens to hold for every Gallai 3-colouring through six vertices in the exhaustive computation below. It fails in general.

**Proposition 5.** Let A,B,C,D each have two vertices. Colour each internal pair green. Between the blocks, colour AB, BC, CD red and AC, AD, BD blue. Its distance to all-green is exactly 32, while q=24 and d=4.

For d=4, every one of the 16 transversals through A,B,C,D induces a red P4. A changed cross-edge belongs to four transversals, so any cograph completion requires at least four disagreements. Recolouring all four AB edges blue suffices, giving d=4.

In any reconfiguration path, at least four direct red/blue flips occur because only such flips can reduce d, by Lemma 3. Before the first cross-edge change, all cross colours remain those of the P4 quotient. No cross-edge can become green: every two quotient vertices have different red/blue profiles toward at least one third quotient block, so such a move would create a rainbow triangle. A red/blue cross flip is also impossible while either endpoint's internal pair is green. The endpoints' green-neighbour sets would be unequal: one contains its partner, whereas the other contains either its distinct partner or nothing. Thus both endpoint blocks must first lose their green internal pair. At least two green deletions are necessary.

If x is the number of green deletions and y the number of direct red/blue flips, any path has length q+2x+y. Hence it has length at least 24+4+4=32.

For equality, change the internal pairs of A and B to blue (two legal moves), then change all four AB edges from red to blue. These binary flips are legal because their endpoints now have no green neighbours. The remaining non-green specification is a cograph with two already-green modules C,D. Turn the remaining 26 non-green edges green by its cotree, for 2+4+26=32 moves. ∎

Thus the partial potential is a rigorous lower bound on every state, and an exact distance formula for binary starts, but it is not a complete formula for arbitrary Gallai starting states.

### 7. Exact finite verification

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

## II. Sharp leading monochromatic eccentricity

### 1. Main theorem and consequence

A **Gallai colouring** of a complete graph is an edge colouring with no triangle whose three edges have three distinct colours. A legal move changes one edge and preserves this condition. The available palette may be finite or infinite; intermediate colourings need not use every available colour.

Let \(n\ge1\), let \(P\) be a palette with at least two colours, and fix \(c\in P\). Every Gallai colouring of \(K_n\) can be changed to the all-\(c\) colouring by at most

\[
U(n)=\left\lfloor\frac{(n-1)(3n-2)}4\right\rfloor
     =\binom n2+\left\lfloor\frac{(n-1)(n-2)}4\right\rfloor
\]

legal moves.

Write \(E_n(P,c)\) for the largest distance to the all-\(c\) colouring, over all Gallai starting colourings. Combining this upper bound with the exact binary-to-unused-colour distance theorem in Part I of this manuscript gives, for every palette \(P\) with at least three colours,

\[
\boxed{E_n(P,c)=\left(\frac34+o(1)\right)n^2.}
\]

This settles the sharp leading constant for distance to a prescribed monochromatic state. It does **not** settle the sharp leading constant of the full reconfiguration diameter. Concatenation through a monochromatic state gives

\[
\operatorname{diam} R(n,P)\le2U(n)=\frac32n^2+O(n),
\]

whereas the monochromatic eccentricity gives a lower bound \((3/4+o(1))n^2\) when \(|P|\ge3\). For a two-colour palette the reconfiguration graph is a binary Hamming graph, so its diameter and each monochromatic eccentricity equal \(\binom n2\).

### 2. Structural ingredients

The structural input is Gallai's partition theorem: every Gallai colouring on at least two vertices has a nontrivial partition into homogeneous blocks, with at most two colours between blocks. A block is homogeneous when every outside vertex has the same colour to all vertices of the block. The colour may depend on the outside vertex. A legal recolouring entirely inside a homogeneous block remains legal in the full graph: a triangle with two vertices inside the block has equal colours on its two outside edges.

For a primary account of the partition theorem, see A. Gyárfás and G. Simonyi, *Edge colorings of complete graphs without tricolored triangles*, Journal of Graph Theory 46 (2004), 211–216, Theorem A, DOI [10.1002/jgt.20001](https://doi.org/10.1002/jgt.20001). This classical structural result is not claimed here.

A cograph is obtained from singleton graphs by disjoint union and complete join. Its recursive union/join expression is a cotree. Replacing a cotree leaf by another cotree proves that substitution of cographs into a cograph yields a cograph. Every graph on at most three vertices is a cograph.

If the binary quotient of a homogeneous-block partition is a cograph and all individual blocks are already monochromatic in the target colour \(c\), every cross-block edge can be changed to \(c\) once, bottom-up in the cotree. At a cotree node, the child groups are already monochromatic \(c\), and all edges between distinct children have one common old colour. Recolouring those edges in any order uses at most these two colours inside the node. Every outside vertex sees the whole node in one colour, which excludes a crossing rainbow triangle. Edges already coloured \(c\) are skipped.

### 3. The majority construction

We prove the bound inductively. There are no moves for \(n=1\). For \(n\ge2\), choose a Gallai partition

\[
V_0,A_1,\ldots,A_t,
\]

with \(V_0\) a largest block. Set

\[
L=|V_0|,\qquad n_i=|A_i|\le L,\qquad
s=\sum_{i=1}^{t}n_i,\qquad n=L+s.
\]

The crossing palette is contained in \(\{a,b\}\). Choose \(a\) to be an actual crossing colour. If there is only one crossing colour, \(b\) may be any different available colour; its group below is empty. Write \(d_i\in\{a,b\}\) for the common colour from \(V_0\) to \(A_i\).

#### Step 1: prepare the individual blocks

Recursively turn \(V_0\) into a monochromatic \(c\)-block and each \(A_i\) into a monochromatic \(a\)-block. Homogeneity makes every recursive move legal in the full graph. The crossing edges remain unchanged. Consequently every edge outside \(V_0\) now uses one of \(a,b\), and every edge from \(V_0\) to its complement also uses one of \(a,b\).

#### Step 2: edit only half of the small-block crossing pairs

Group the small blocks according to their colours to \(V_0\):

\[
\mathcal A=\{A_i:d_i=a\},\qquad
\mathcal B=\{A_i:d_i=b\}.
\]

There are three categories of pairs of distinct small blocks: both blocks in \(\mathcal A\), both in \(\mathcal B\), or one in each. For each nonempty category independently, count the individual vertex pairs currently coloured \(a\) and \(b\), and choose a majority colour. Equivalently, the pair of blocks \(A_i,A_j\) has weight \(n_i n_j\). Recolour all crossing edges in that category to its chosen majority, one edge at a time.

Every move is legal. A triangle containing a changed edge lies either wholly outside \(V_0\), where all three edges belong to \(\{a,b\}\), or has its third vertex in \(V_0\), where again all three edges belong to \(\{a,b\}\). The internal colour \(c\) of \(V_0\) cannot occur on a triangle containing an edge between two small blocks. The small blocks need not remain homogeneous partway through this step; the two-colour argument handles every individual move directly.

Let

\[
Q=\sum_{1\le i<j\le t}n_i n_j
\]

be the number of crossing pairs between distinct small blocks. Each category changes at most half its weight, so this step uses at most \(Q/2\) moves in total.

At the end of the step, the binary quotient on the original blocks is a cograph. To see this, each nonempty supergroup \(\mathcal A\) or \(\mathcal B\) induces a monochromatic quotient on its constituent blocks, hence a complete or empty graph under the convention that colour \(a\) means adjacency. The crossing colour between the two supergroups is uniform. Both also have uniform colours to \(V_0\). The quotient on these at most three groups is a cograph, and substitution of the complete or empty group quotients gives the full cograph quotient. Empty groups are simply omitted.

#### Step 3: finish the small blocks and erase the quotient

Each original small block has regained homogeneity after Step 2. Recolour its internal \(a\)-edges to \(c\) one at a time. This is safe internally because only \(a,c\) occur, and safe externally by homogeneity.

All original blocks are now monochromatic \(c\), and their unchanged crossing quotient is a binary cograph. Apply the bottom-up cotree procedure from Section 2. This changes every crossing edge to \(c\) at most once and completes the path.

The construction also applies when \(c=a\) or \(c=b\): every prescribed no-operation is omitted. For \(n=2\) it changes the sole edge at most once. The empty graph, if included, has its unique state and needs zero moves.

### 4. Counting the path

Use the real-valued bound

\[
B(n)=\frac32\binom n2-\frac{n-1}{2}
     =\frac{(n-1)(3n-2)}4.
\]

Let

\[
M_0=\binom L2,\qquad
M_s=\sum_{i=1}^{t}\binom{n_i}{2},\qquad
X=Ls+Q.
\]

Here \(X\) is the total number of crossing pairs of the original partition. The recursive work costs at most \(B(L)+\sum_iB(n_i)\). Step 2 costs at most \(Q/2\). Step 3 costs at most \(M_s+X\). Thus the number of moves is at most

\[
T=B(L)+\sum_{i=1}^{t}B(n_i)+M_s+Ls+\frac32Q.
\]

Since

\[
\binom n2=M_0+M_s+Ls+Q,
\]

direct subtraction gives

\begin{align*}
B(n)-T
&=\frac12\left(Ls-\sum_{i=1}^{t}n_i(n_i-1)-t\right)\\
&=\frac12\sum_{i=1}^{t}\bigl(n_i(L-n_i+1)-1\bigr)\\
&\ge0.
\end{align*}

The final inequality holds termwise because \(1\le n_i\le L\). Hence the path has at most \(B(n)\) moves, and integrality gives the claimed \(U(n)=\lfloor B(n)\rfloor\).

Only colours already in the current state and the desired target are used. Therefore the proof also covers an infinite available palette without any compactness or cardinal assumptions.

### 5. Matching leading lower bound and a cograph corollary

Let \(m=\binom n2\). Choose two palette colours different from \(c\), and encode an arbitrary graph \(G\) by these two colours. The exact-distance theorem in Part I of this manuscript proves that its distance to all-\(c\) is

\[
m+\operatorname{ce}(G),
\]

where \(\operatorname{ce}(G)\) is its minimum edge-editing distance to a cograph. That theorem includes arbitrary extra ambient colours by projection.

For completeness, the probabilistic estimate needed here is short. There are at most \(n!8^{n-1}\) labelled cographs: encode one by an ordered full binary cotree, its union/join labels, and its leaf labels. For a uniform random graph \(G\), its Hamming distance to any fixed cograph has distribution \(\operatorname{Binomial}(m,1/2)\). Hoeffding's inequality and a union bound give a graph satisfying

\[
\operatorname{ce}(G)\ge
\frac m2-\sqrt{\frac m2\log\bigl(2n!8^{n-1}\bigr)}.
\]

Consequently, uniformly over all palettes with at least three colours,

\[
\frac{3m}{2}-\sqrt{\frac m2\log\bigl(2n!8^{n-1}\bigr)}
\le E_n(P,c)
\le m+\left\lfloor\frac{(n-1)(n-2)}4\right\rfloor.
\]

The error in the lower bound is \(O(n^{3/2}\sqrt{\log n})=o(n^2)\), proving the leading constant \(3/4\) asserted in Section 1.

There is also a direct cograph-editing corollary of Step 2. Apply it to singleton blocks of an arbitrary binary graph, fixing one vertex as \(V_0\). Its two groups are the neighbours and non-neighbours of that vertex. Editing each of the three categories to its own majority makes a cograph while changing at most half of the \(\binom{n-1}{2}\) pairs not incident with the chosen vertex. Hence

\[
\operatorname{ce}(G)\le
\left\lfloor\frac12\binom{n-1}{2}\right\rfloor.
\]

This improves the elementary comparison with the empty and complete graphs. It is an immediate corollary of the construction; no separate novelty or priority claim is made for this cograph bound.

### 6. Executable move validation

The new implementation is `gallai_reconfigure_majority_agent46.py`. It imports the earlier Gallai partition finder from `gallai_reconfigure_agent46.py`, while replacing the small-block preparation by the weighted majority construction. It asserts the numerical bound at **every recursive call** and explicitly constructs the quotient cotree by connected-component/complement-component splits. Every actual move is checked directly against every third vertex before execution. A separate replay checks its recorded old colour, its changed edge, every affected triangle, and the final monochromatic state.

The command

```sh
python3 gallai_reconfigure_majority_agent46.py > gallai-reconfigure-majority-check.json
```

completed in 6.68 seconds in the recorded run, using fixed seed `4603156` for the generated examples. Results:

| Check | Result |
|---|---:|
| All ternary Gallai states on 0,1,2,3,4,5 vertices | 1, 1, 3, 21, 279, 6,129 |
| Target colours for each exhaustive state | 4, including a potentially unused colour |
| Generated and explicit additional instances | 384 |
| Total constructed paths | 26,120 |
| Actual moves checked directly and replayed separately | 342,603 |
| Largest tested order | 64 |
| Available palette sizes in generated examples | 3, 4, 7, with targets also allowed outside the generating palette |
| Result | PASS |

The report also contains an explicit 32-move path for the eight-vertex green-pair blowup of \(P_4\) from the exact-distance companion. That special path was checked move by move and replayed. The general upper-bound construction itself takes 34 moves on that particular input and target; it is not asserted to find shortest paths.

These computations validate the implementation and boundary cases. The induction proves the unrestricted-order theorem; the finite checks do not substitute for it.

## III. Necessary target deletions and exact activation families

### 1. Exact family

Take four nonempty vertex blocks A,B,C,D of sizes a,b,c,d. Colour all internal pairs green. Between blocks, colour AB, BC, CD red and the other three block pairs blue. This is a Gallai colouring: a triangle meeting two blocks has two equal crossing colours, while a triangle meeting three blocks uses only red and blue.

Let s_1≤s_2≤s_3≤s_4 be the four sizes in increasing order, put

    m_i = binom(s_i,2),
    q = ab+ac+ad+bc+bd+cd,
    mu = s_1 s_2.

Here q is the initial number of non-green edges.

**Theorem.** The shortest sequence of single-edge recolourings to the all-green complete graph, always avoiding rainbow triangles, has length

    q + mu + 2(m_1+m_2).

The formula holds in any larger ambient colour palette as well. In particular, it does not depend on which P4 positions receive the four sizes.

For equal sizes t, this becomes

    9t²−2t = binom(4t,2)+t².

At t=2 it gives the exact 32-move example. With at least two singleton blocks, the activation term vanishes. With one singleton block, it is twice the number of internal edges in the smallest non-singleton block.

### 2. Lower bound: every transversal requires a binary flip

First work with the palette red, blue, green. Every transversal choosing one vertex from each block induces a red P4 with blue complementary edges. The P4 has no twin pair: for every two of its vertices some third vertex sees them in different red/blue colours. Thus no edge can be changed directly to green while that transversal remains in its initial colouring. In the restricted path to all-green, at least one red/blue flip must occur before the first green edge appears.

There are P=abcd transversals. A binary flip between blocks of sizes s_i,s_j is contained in exactly P/(s_i s_j) transversals, at most P/mu. A move inside a block belongs to none. Counting with multiplicity, if f is the total number of direct red/blue flips in the full path, then

    P ≤ f P/mu,

so f≥mu.

This argument is independent of the global partial-potential theorem. Equivalently, the same transversal count shows that the partial cograph-edit optimum of the initial state is mu, attained by toggling one complete block rectangle of minimum size.

### 3. Lower bound: at least two blocks must be completely activated

Call an original green edge *retained* if it is never changed away from green during the path. At most two of the four blocks can contain a retained edge.

To prove this, suppose three blocks each contain a retained edge. Restrict the entire path to the six endpoints of these three edges and one arbitrary vertex of the fourth block. Restrictions of Gallai colourings remain Gallai, and moves outside this seven-vertex set disappear. The restricted initial colouring has a P4 quotient with three green pairs and one singleton. Its three green pairs never change, by construction.

Consider the first nontrivial restricted move. It must change a cross-edge, since the only internal pairs are the three retained green edges.

- It cannot change a cross-edge to green. The quotient P4 has no twin pair, so a vertex in a third block supplies two different red/blue incident colours and produces a rainbow triangle with the new green edge.
- It cannot flip a cross-edge from red to blue or vice versa. At least one of its endpoints belongs to a green pair, because there is only one singleton. The endpoint's partner sees the other endpoint in the cross-edge's old colour. After the flip, the triangle has the old colour, the new colour and green.

There is therefore no possible first move, a contradiction. This restriction proof even forbids an arbitrary new auxiliary colour as the first cross-edge colour: the endpoint's retained green partner gives three distinct colours unless the new colour is green, which was already excluded.

Consequently at least two blocks have **every** original internal green edge deleted at least once. Singleton blocks count vacuously as completely deleted, so the statement includes all size degeneracies. If h denotes the number of green→non-green moves, then

    h ≥ min_{i<j}(m_i+m_j) = m_1+m_2.

If z is the number of non-green→green moves, the change in the number of non-green edges gives z−h=q. Every move is either a binary flip or one of these two kinds. Hence the path length is

    f+h+z = q+f+2h
           ≥ q+mu+2(m_1+m_2).

The proof uses deletions over the entire history, not simultaneous activation, so restoring green edges or moving between different attempted configurations does not evade it.

### 4. Matching legal construction

Choose the two smallest blocks X,Y.

1. Recolour every internal green edge in X and Y blue. This costs m_1+m_2 moves. Each is legal: within the edited block only green and blue occur, and every outside vertex has the same crossing colour to all vertices of that block.
2. Flip every edge of the X–Y rectangle from its old red/blue colour to the other binary colour. This costs mu moves. Every endpoint in X∪Y now has no green neighbour. A newly created rainbow triangle would have to contain a green edge, but such an edge lies entirely in one of the two other blocks and cannot belong to a triangle containing an X–Y edge. The flips are therefore legal in any order.
3. The four-vertex red/blue quotient now differs from P4 on exactly one pair. It is a cograph: on four vertices the only forbidden induced P4 is the original P4 itself. Its four blocks are internally either blue cliques or already-green cliques. Take a cotree of a binary cograph completion that fills the remaining green cliques uniformly. Process the cotree bottom-up and skip already-green edges. At each step, the relevant crossing pairs have only the cotree node's binary colour or green, and vertices outside a cotree module have only one possible non-green colour to that module. Every remaining non-green edge can therefore be erased once.

After step 2 there are q+m_1+m_2 non-green edges. Thus the total length is

    (m_1+m_2) + mu + (q+m_1+m_2),

which matches the lower bound.

### 5. Extra ambient colours do not shorten the distance

Map every auxiliary colour to green while fixing red, blue and green. Merging colours cannot create a rainbow triangle, and a one-edge move projects either to a legal one-edge move or a no-op. Thus any path with auxiliaries projects to a three-colour path of no greater length with the same endpoints. The three-colour optimum is available in the larger palette, so the distances are equal.

More generally, no geodesic in this reconfiguration problem introduces a colour outside the union of its endpoint palettes. At its first such introduction from colour r to a new colour x, map x to r, fix endpoint colours, and map all other auxiliaries into the endpoint palette. The projected walk loses at least that move, contradicting shortestness.

### 6. Erasure-only paths and polynomial recognition

Here “erasure-only” means that **every** move changes a non-green edge directly to green. It is stronger than merely never deleting a green edge; the latter still permits binary preparatory flips.

Let C be any Gallai three-colouring, interpret green pairs as free, and let d(C) be the minimum number of disagreements on specified red/blue pairs among binary cograph completions.

**Corollary.** C has an erasure-only path to all-green if and only if d(C)=0. When such a path exists, its length is exactly q(C), the number of non-green edges. Moreover, every greedy sequence of legal erasures can be continued until all edges are green.

Necessity follows from the invariant proved in Part I of this manuscript: every legal erasure preserves d, and the all-green specification has d=0.

For sufficiency, choose a binary cograph completion F matching all specified non-green pairs, and take a cotree for F. Process its nodes bottom-up. After each child's pairs have been made green, the pairs between the children are either green already or have the single binary colour of the current cotree node. They can all be erased. Any vertex outside the node has one common F-colour b to the entire node, and its actual colours to the node are each either b or green; erasing an internal edge cannot produce three colours with that vertex. This proof does not assume the actual current cotree nodes are homogeneous modules: their green/free pairs may differ.

For the greedy statement, any legal erasure leaves d=0. If non-green edges remain, the cotree argument supplies another legal erasure. Therefore a maximal greedy erasure sequence cannot stop before the all-green state.

#### Recognition without computing the NP-hard edit optimum

The zero test is a cograph-completion (sandwich) question and admits the following direct recursive algorithm on a vertex set S:

- If |S|≤1, return a leaf.
- If the mandatory-red graph on S is disconnected, recurse on its connected components and combine their cotrees by a blue/union node.
- Otherwise, if the mandatory-blue graph on S is disconnected, recurse on its connected components and combine by a red/join node.
- If both mandatory graphs are connected, reject.

Either available disconnected choice is safe: a completion of the full instance restricts to cograph completions of all components; joining them in the indicated colour satisfies every crossing requirement. If both mandatory graphs are connected, every consistent completion and its complement would both be connected, impossible for a cograph of order at least two.

A straightforward implementation takes O(n³) time, since each recursive graph search costs O(|S|²) and even a maximally unbalanced decomposition has sum of squares O(n³). It returns a cotree when successful. For a Gallai input, this cotree explicitly produces the erasure-only geodesic in O(n²) listed moves. The recursive cograph-completion fact is supplied here with proof; no novelty is claimed for cograph sandwich recognition itself.

### 7. A general activation lower bound

The retained-pair obstruction extends beyond a P4 quotient. Let Q be any binary graph on k vertices, replace every vertex by a green clique of equal size t≥2, and colour each cross rectangle according to Q. Let tau_2(Q) be the minimum size of a vertex set meeting every induced P4 of Q in at least two vertices. Put h=binom(t,2) and q=t² binom(k,2).

**Corollary (activation bound).** The distance D to all-green satisfies

    D ≥ q + t² ce(Q) + 2h tau_2(Q).

For every cograph F on the quotient vertices, there is also the constructive upper bound

    D ≤ q + t² |E(Q) symmetric_difference E(F)|
            + 2h |endpoints(E(Q) symmetric_difference E(F))|.

For the lower bound, let S consist of quotient blocks whose entire original internal green clique has been deleted at some time. The three-retained-pairs argument applied to each induced P4 proves that S meets every induced P4 in at least two vertices. Thus at least h tau_2(Q) green deletions occur. By the module-preserving completion lemma, the initial partial cograph-edit potential is exactly t² ce(Q): internal blocks have zero cost and all quotient disagreement weights are t². Only binary flips can decrease that potential, by at most one per move. The length identity q+2(green deletions)+(binary flips) proves the bound.

For the upper bound, let S be the endpoints of the chosen quotient edit set. Turn all internal edges of those blocks blue. Every subsequent cross-rectangle binary flip then has green-isolated endpoints and is legal. Perform the quotient edits and erase all remaining non-green edges by the resulting cograph cotree. The displayed cost counts all moves.

In particular, the lower and upper bounds coincide whenever Q has an optimal cograph edit whose endpoint set has size tau_2(Q). This includes a disjoint union of r induced P4 components: ce(Q)=r, tau_2(Q)=2r, and one edge edit per component has exactly 2r endpoints. Its green t-clique blowup therefore has exact distance

    t² binom(4r,2) + r t² + 4r binom(t,2)
    = binom(4rt,2) + r t².

The same conclusion holds when those P4 modules are arranged by any binary cograph quotient: hereditary restriction gives ce≥r and tau_2≥2r, while editing one edge per P4 module makes the whole substitution a cograph and uses exactly 2r endpoints. Thus the activation phenomenon composes into arbitrarily large exact families. It is not confined to the first eight-vertex example.

#### Unequal block sizes

For quotient block sizes s_v≥1, set h_v=binom(s_v,2), w_uv=s_us_v, and q=sum_{u<v} w_uv. Let ce_w(Q) be the minimum weighted cograph-edit cost on Q, and let tau_{2,h}(Q) be the minimum sum of h_v over a set meeting every induced P4 in at least two vertices. The same proof gives

    D ≥ q + ce_w(Q) + 2 tau_{2,h}(Q),

and, for every cograph F,

    D ≤ q + sum_{uv in E(Q) symmetric_difference E(F)} w_uv
            + 2 sum_{v in endpoints(E(Q) symmetric_difference E(F))} h_v.

Singleton blocks have zero activation weight and may always be included in the double-transversal set for free. Equality follows whenever one weighted-optimal cograph edit has endpoint activation weight tau_{2,h}(Q). The four-block theorem is exactly this equality case: both minima are attained by the two smallest blocks.

## IV. Exact small diameters and the recursively uniform endpoint theorem

### 1. Exact results

Let R(n,k) have all Gallai k-edge-colourings of K_n as vertices, with adjacency when one edge changes colour and no rainbow triangle is introduced. Colours are labelled, and no surjectivity condition is imposed.

| n | Palette k | Valid labelled colourings | Directed legal moves | Vertex/colour source orbits | Exact diameter |
|---|---:|---:|---:|---:|---:|
| 3 | 4 | 40 | 216 | 2 | 4 |
| 4 | 4 | 736 | 5,472 | 8 | 8 |
| 4 | 6 | 2,736 | 25,920 | 8 | 9 |
| 5 | 3 | 6,129 | 55,980 | 33 | 12 |
| 5 | 4 | 20,896 | 198,720 | 36 | 15 |
| 5 | 8 | 376,384 | 5,246,080 | 36 | 16 |
| 6 | 3 | 210,987 | 2,627,910 | 188 | 19 |

Every row comes from full valid-state enumeration followed by exact breadth-first search from a representative of **every** orbit under vertex permutations and colour permutations. No row is a sampling result.

For n=6,k=3, the monochromatic eccentricity is only 17, whereas the full diameter is 19. Four source orbits, comprising 1,710 labelled colourings, have eccentricity 19. The n=5,k=4 extremal source is a binary C5 colouring: its eccentricity is 15, one greater than the lower bound 10+2+2 supplied by separately considering the two endpoint cograph-edit distances.

### 2. Why palettes 2n−2 suffice for the unrestricted diameter

Every Gallai colouring of K_n uses at most n−1 distinct colours. Here is the elementary induction from Gallai's partition theorem. If the partition has two blocks, it uses one crossing colour, and the total colour count is at most

    (n_1−1)+(n_2−1)+1 = n−1.

If it has r≥3 blocks, at most two crossing colours occur, and the count is at most

    sum_i(n_i−1)+2 = n−r+2 ≤ n−1.

Overlaps between palettes only reduce these bounds.

Colour merging preserves the Gallai property. A shortest path between two fixed endpoint colourings never introduces a colour outside the union of their endpoint palettes. At the first such introduction from colour a to a new colour x, map x to a while fixing all endpoint colours, and map all other auxiliaries into the endpoint palette. The projected walk retains the endpoints and loses at least that move, contradicting shortestness.

Thus any two Gallai K_n states and any geodesic between them need at most 2n−2 colours. The unrestricted-palette diameter is attained already at palette 2n−2, and allowing further colours cannot increase it. Consequently the computed palette-4, palette-6 and palette-8 rows establish the exact unrestricted-palette diameters

    D_3=4, D_4=9, D_5=16.

These are (n−1)² for n=3,4,5. The n=6,palette3 result is not the unrestricted-palette diameter; the latter was not enumerated.

### 3. Exact witnesses and encoding

Edges are ordered lexicographically as `(0,1),(0,2),...,(0,n−1),(1,2),...`. A colour string lists colours in that order. Its integer code is `sum_e colour[e] * k^e`, so the displayed string is the low-digit-first base-k expansion.

Examples attaining the computed diameters:

| n,k | Source string | Target string | Distance |
|---|---|---|---:|
| 3,4 | `001` | `223` | 4 |
| 4,6 | `000112` | `333445` | 9 |
| 5,4 | `0011101100` | `2233332232` | 15 |
| 5,8 | `0000111223` | `4444555667` | 16 |
| 6,3 | `000010220220100` | `111102121201211` | 19 |

Each output file includes a complete shortest path, one state per line, and the full eccentricity distribution by source orbits and labelled states. The binary n=5,palette4 endpoints are differently aligned C5 colourings in disjoint palettes; their 15-move distance is an exact obstruction to assuming that the sum of the two separate editing obstructions is always tight.

### 4. Enumeration and exhaustion proof

The standalone C++17 program `rainbow-diameter.cpp` uses only the standard library.

#### All valid states

It assigns edge colours recursively. When an edge is assigned, it checks every triangle whose other two edges have already been assigned. A branch is rejected exactly when that completed triangle has three distinct colours. Every complete assignment is generated once; every triangle is checked when its last edge is assigned. Thus the retained list is precisely the set of all Gallai k-colourings.

For each state and each choice of a changed edge and new colour, the program checks all triangles containing that edge. Other triangles are unchanged. The resulting adjacency lists are therefore exact; every valid neighbour is looked up in the independently enumerated state list. Dense indexing is used when k^m is small, and a standard hash map when sparse indexing avoids an unnecessarily large ternary/k-ary state array. State codes remain exact 32-bit integers in all supported configurations.

#### Exhaustive symmetry reduction for BFS sources

Permuting vertices and globally permuting colours are automorphisms of the reconfiguration graph. The program scans all labelled states. Whenever a state is not in an already processed orbit, it performs BFS from that state, then marks its entire orbit by applying every vertex permutation and every injective relabelling of its actually used colours into the k-colour palette.

These injective relabellings are exactly the restrictions of all full palette permutations; unused colours do not need to be permuted redundantly. The first unmarked state is simply a deterministic representative, not a heuristic canonical approximation. Every state is eventually marked, and every marked state is obtained by an actual graph automorphism from a processed source.

Every BFS is checked to reach the entire valid-state list. Its maximum distance is the exact eccentricity of that source and of its entire orbit. Taking the maximum over all source orbits is therefore the exact full diameter. The final witness path is recovered by another BFS with predecessor records.

### 5. Reproduction

Compile once:

    g++ -O3 -std=c++17 rainbow-diameter.cpp -o rainbow-diameter

Then run the required finite configurations:

    ./rainbow-diameter 3 4 > rainbow-diameter-n3-k4.txt
    ./rainbow-diameter 4 4 > rainbow-diameter-n4-k4.txt
    ./rainbow-diameter 4 6 > rainbow-diameter-n4-k6.txt
    ./rainbow-diameter 5 3 > rainbow-diameter-n5-k3.txt
    ./rainbow-diameter 5 4 > rainbow-diameter-n5-k4.txt
    ./rainbow-diameter 5 8 > rainbow-diameter-n5-k8.txt
    ./rainbow-diameter 6 3 > rainbow-diameter-n6-k3.txt

The source enforces its supported ranges and does not attempt an unrestricted-palette order-six census. No random seed is used. The output ends with

    PASS: exhaustive valid-state enumeration; every orbit representative BFS covers all states

The diagnostic files named above are the exact captured outputs. Their state, edge and orbit counts are part of the certificate of coverage. The independent all-state backtracking is essential: connectivity is observed during BFS and is not assumed to establish coverage.

### 6. Exact all-order distance for the nested family

For ordered vertices 1,...,n, give edge ij with i<j the initial colour a_i, where a_1,...,a_{n−1} are distinct. Give it the final colour b_i, where the b_i are distinct and disjoint from the initial palette. Both colourings are Gallai: in a triangle i<j<l the two edges from i have the same colour.

The exact distance is (n−1)², even if intermediate states may use arbitrarily many additional colours. The complete proof appears in Part V of this manuscript. Here is the explicit path attaining that length. First change the star of vertex 1 from a_1 to b_1, leaving all other edges unchanged:

1. For j=2,...,n−1 in increasing order, recolour edge 1j to a_j.
2. Recolour edge 1n to b_1.
3. For j=n−1,...,2 in decreasing order, recolour edge 1j to b_1.

Every step is legal. During the increasing phase, an earlier vertex i<j supplies two a_i edges in its triangle with 1,j, whereas a later vertex supplies two a_j edges after the change. At the middle move, each third vertex i has both edges to 1 and n in colour a_i. During the decreasing phase, later root edges already have colour b_1, while earlier vertices again supply equal a_i edges.

This costs 2n−3 moves. The interior nested colouring is unchanged and remains homogeneous to vertex 1 after the phase, so the procedure recurses. The total is

    sum_{r=2}^n (2r−3) = (n−1)².

The lower bound follows by induction and palette convexity. Deleting any one vertex from a path of length L yields a nested path on n−1 vertices. Every global move occurs in n−2 of those restrictions, so

    (n−2)L ≥ n(n−2)²,

and L ≥ (n−1)²−1. Equality would make every vertex-deleted restriction a shortest path. Such a restriction cannot use a colour outside its endpoint palette. Intersecting these palette constraints for the last three vertices i=n−2,j=n−1,k=n forces edges ij and ik to use only {a_i,b_i}, and edge jk to use only the disjoint pair {a_j,b_j}. The first two edges must therefore be equal in every state, although they must both change from a_i to b_i. Single-edge moves cannot accomplish this. Equality is impossible, proving L ≥ (n−1)².

Consequently the unrestricted-palette diameter satisfies D_n ≥ (n−1)² for every n≥2. The full enumerations show equality for n=3,4,5. The universal upper bound D_n ≤ (n−1)² has not been established here; it remains a separate question. The monochromatic eccentricity theorem has sharp leading constant 3/4 and supplies a different bound, without settling that full-diameter question.

### 7. A matching upper bound for recursively uniform endpoints

Consider the following subclass of Gallai colourings. A singleton belongs to the class. Recursively, partition the vertex set into at least two blocks, use one common colour on every pair crossing between blocks, and use a colouring from the same class inside each block. Equivalently, a rooted decomposition tree assigns a colour to each internal node, and an edge receives the colour of the lowest common ancestor of its two leaves. Internal-node colours may repeat. Binary cographs and the nested family belong to this class.

For any endpoint C in this class and any prescribed colour c, there is a legal path to the monochromatic c colouring which changes every non-c edge exactly once and changes no c-edge. Process the decomposition tree from the leaves upwards. When processing a node of colour a, its child blocks are already monochromatic c. Recolour the a-edges between those children to c one at a time. Every triangle inside the node uses only a and c during this phase; a third vertex outside the node sees both ends of a changed edge in the same ancestor colour. Thus each move is legal, and the total cost is m-e_c(C), where e_c(C) is the original number of c-edges.

Now take two endpoints A,B in this recursively uniform class. Choose c to be the root colour in a decomposition of A. The crossing c-edges form a connected spanning complete multipartite graph, so e_c(A)≥n−1. Going from A to monochromatic c and reversing the corresponding path from B gives

    dist(A,B) ≤ (m-e_c(A))+(m-e_c(B)) ≤ 2m-(n−1) = (n−1)².

The exact nested family attains this bound. Hence the maximum ambient Gallai reconfiguration distance between two recursively uniform endpoints is exactly (n−1)² when at least 2n−2 colours are available. Intermediate colourings need only be Gallai; this statement does not assert that every intermediate state stays in the recursively uniform subclass.

This isolates the unresolved part of the universal upper bound: a general Gallai partition permits an arbitrary binary reduced graph, and such reduced graphs need not admit a recursively uniform decomposition. Those irreducible binary pieces are absent from the endpoint class covered here.

## V. Exact all-order distance for nested colourings

### Theorem

Let the vertices of a complete graph be ordered 1,...,n, with n>=2. Let

    a_1,...,a_(n-1), b_1,...,b_(n-1)

be 2n-2 pairwise distinct colours. Define two edge colourings, for i<j, by

    A(ij)=a_i,   B(ij)=b_i.

Both are Gallai colourings: in a triangle i<j<k the two edges incident with i have the same colour. A legal move changes one edge while preserving the absence of rainbow triangles. Intermediate states need not use every palette colour.

**The exact distance from A to B is (n-1)^2.** This remains true in any larger ambient palette, including an infinite palette.

In particular, for a palette with at least 2n-2 colours, the full reconfiguration diameter is at least (n-1)^2. This theorem establishes the exact distance of the stated pair; it does not assert the matching upper bound for the full reconfiguration graph.

### 1. Palette convexity

**Lemma.** Let two Gallai colourings use colours only from a nonempty set S. Every shortest single-edge path between them uses colours only from S.

**Proof.** Suppose a shortest path first introduces a colour x outside S, changing an edge from a colour s in S to x. Apply a map of palettes fixing S pointwise and sending x to s; send any other outside colour to any member of S. Merging colours preserves the Gallai property, because it cannot increase the number of colours in any triangle. Every move projects to a single-edge move or a no-operation. The endpoints are unchanged and the first x-introduction becomes a no-operation. Deleting projected no-operations gives a strictly shorter path between the same endpoints, a contradiction. ∎

This elementary lemma applies to any vertex restriction that is itself a shortest path. It does not require the original full-vertex path to use a prescribed number of colours.

### 2. Constructive upper bound

We first change every edge incident with vertex 1 to b_1 while keeping the colouring of vertices 2,...,n unchanged. This costs 2n-3 moves:

1. For j=2,...,n-1 in increasing order, change colour(1j) from a_1 to a_j.
2. Change colour(1n) from a_1 to b_1.
3. For j=n-1,...,2 in decreasing order, change colour(1j) from a_j to b_1.

To check the first phase, consider a triangle 1<j<k. Its internal edge jk has colour a_j. If 1j has already changed, it also has colour a_j. If 1j has not changed, neither has 1k, so both root edges still have colour a_1. Thus the triangle has two equal edge colours throughout that phase.

The middle move is safe because, for every j<n, both 1j and jn have colour a_j. During the final decreasing-order phase, a triangle 1<j<k either has both root edges already in b_1, or its two edges at the smaller unprocessed vertex have the same a-colour. Again no rainbow triangle occurs.

Now vertex 1 sees every other vertex in colour b_1. Recursively transform the induced nested colouring on vertices 2,...,n to its target. The uniform exterior colour b_1 means every internal legal move remains legal in the full graph. The recurrence is

    U(2)=1,   U(n)=2n-3+U(n-1),

and hence U(n)=(n-1)^2. Every move uses an endpoint-palette colour.

### 3. Lower bound by vertex deletion

We prove the lower bound by induction on n, allowing any ambient palette. The case n=2 requires one edge change and is immediate.

Suppose n>=3 and the theorem has been established on n-1 vertices. Let a legal path from A to B have length L. For each vertex v, let d_v be the number of path moves on edges incident with v. Delete vertex v from every state and discard the resulting no-operations. This yields a path of length L-d_v between disjointly relabelled nested colourings on n-1 vertices. By induction,

    L-d_v >= (n-2)^2.

Every move is incident with exactly two vertices, so sum_v d_v=2L. Summing the n inequalities gives

    (n-2)L >= n(n-2)^2,

and therefore

    L >= n(n-2) = (n-1)^2-1.

It remains to exclude equality. If L=n(n-2), every vertex-deleted restriction has length exactly (n-2)^2, and is therefore a shortest path between its endpoints. Palette convexity applies to every such restriction.

For r<n, deleting vertex r removes both colours a_r,b_r from the endpoint palettes of that restriction: in either endpoint colouring they occur only on edges whose smaller endpoint is r. Deleting vertex n instead removes a_(n-1),b_(n-1), because each occurs only on the last edge (n-1)n.

Consider the last three vertices

    i=n-2,   j=n-1,   k=n.

The restrictions force the following palette constraints at every time of the purported equality path:

- Edge ij can use only a_i or b_i. Deleting k excludes the row-j pair; deleting every vertex r outside {i,j,k} excludes its row-r pair. These are all the other endpoint-palette colours. Any ambient colour outside all endpoint palettes is also excluded by these shortest restrictions.
- Edge ik can likewise use only a_i or b_i. Here deleting j excludes the row-j pair, while the other vertex deletions exclude their respective pairs.
- Edge jk can use only a_j or b_j. Deleting each r outside {j,k} excludes its row-r pair.

The pairs {a_i,b_i} and {a_j,b_j} are disjoint. Since triangle ijk must remain non-rainbow, its first two edges must always have equal colours:

    colour(ij)=colour(ik).

They start both equal to a_i and finish both equal to b_i. No single-edge move can change that common value while maintaining the equality. This contradiction rules out L=n(n-2).

Because L is integral, L>=(n-1)^2. Together with the construction this proves the theorem. ∎

### 4. Scope and consequences

The pair is completely explicit; no random-graph existence argument is needed. Its distance is n^2-2n+1, so it supplies an explicit family with distance asymptotic to n^2 as the available palette grows with n.

The previously established binary cograph-editing construction gives a separate asymptotic lower bound with a fixed four-colour palette. The present theorem is stronger in its exact finite distance and explicit construction, but has a different palette requirement. Neither statement alone proves the full diameter upper bound (n-1)^2.

Small exact diameter diagnostics n=3,4,5 are consistent with equality of the full unrestricted-palette diameter and (n-1)^2. They are unnecessary for the proof above. The induction resolves the nested family's unlimited-order statement directly and removes the need for a larger finite census of that family.

The argument assumes single-edge moves and allows colours to disappear from intermediate states. Mandatory surjectivity throughout would define a different reconfiguration problem.

## VI. Exact star switching and threshold editing

### 1. Statement

Let G be a simple graph on a labelled set V of s>=1 vertices. On the complete graph with vertex set V together with one new vertex z, define two edge colourings A and B as follows:

- Both colour an internal pair uv red if uv is an edge of G, and blue otherwise.
- In A every edge zv has colour c.
- In B every edge zv has colour d.

Here red, blue, c and d are pairwise distinct. Both endpoint colourings have no rainbow triangle. A legal move changes one edge and preserves the absence of rainbow triangles. Intermediate states may change internal edges, may use arbitrary additional colours, and need not use every colour in the palette.

Write te(G) for the minimum number of edge additions and deletions needed to make G a threshold graph. Then

    dist(A,B) = 2s-1 + 2 te(G).

The endpoint Hamming distance is only s. The formula therefore measures a necessary detour through internal edges which are identical at the two endpoints.

The proof gives more than the distance: every shortest path uses exactly 2s-1 star moves and exactly 2te(G) internal moves. The internal pairs it changes form an optimum threshold-editing set, and every such pair changes exactly twice.

### 2. Threshold editing as an ordering problem

A graph is threshold if it can be built by adding one isolated or universal vertex at a time. Equivalently, it has an ordering v_1,...,v_s in which, for every i<s, all pairs v_i v_j with j>i have the same red-blue colour. This equivalence follows by reversing the construction order.

For a fixed ordering, let a_i and b_i count the original red and blue pairs from v_i to later vertices. Turning row i into one colour costs min(a_i,b_i) edits. Different rows are disjoint sets of pairs, so their costs add independently. Therefore

    te(G) = min over vertex orders of sum_(i=1)^(s-1) min(a_i,b_i).       (1)

This also gives the subset recurrence used in the diagnostic:

    T(empty)=0,
    T(S)=min_(v in S) [T(S\{v}) + min(deg_(G[S])(v), |S|-1-deg_(G[S])(v))].

The definition and the classical threshold-graph terminology agree with Drange, Dregi, Lokshtanov and Sullivan, *On the Threshold of Intractability*, introductory definition on page 2. Their Proposition 2.2 also characterizes threshold graphs by excluding induced P4, C4 and 2K2; that characterization is not needed for the proof here. See the primary references below.

### 3. Upper bound

Choose a threshold graph F differing from G on exactly te(G) pairs. While every star edge has colour c, recolour precisely those internal pairs from red to blue or vice versa, in any order. Every internal triangle continues to use only red and blue; every triangle containing z has two c-edges. Thus this phase is legal and costs te(G).

Choose a threshold elimination order v_1,...,v_s of F. Let x_i be the common red or blue colour on pairs from v_i to later vertices, for i<s. Keep the entire interior fixed as F and perform:

1. For i=1,...,s-1 in increasing order, change zv_i from c to x_i.
2. Change zv_s from c to d.
3. For i=s-1,...,1 in decreasing order, change zv_i from x_i to d.

During the increasing phase, for a triangle z,v_i,v_j with i<j, either both star edges are still c, or the edge zv_i already has the same colour x_i as v_i v_j. During the middle move, each third vertex v_i has both edges to z and v_s in x_i. During the decreasing phase, either both star edges are d, or zv_i still agrees with the internal pair v_i v_j in colour x_i. Every move is therefore legal. The star phase costs 2s-1.

Finally, with the entire star now d, undo the te(G) internal red-blue edits. This is legal for the same reason as the initial editing phase and restores exactly the required endpoint B. Hence

    dist(A,B) <= te(G) + (2s-1) + te(G).

### 4. Lower bound: first departures from c

Consider any legal path from A to B, in any ambient palette. Order the vertices as v_1,...,v_s by the first time their star edge leaves colour c. Each star edge must leave c because its final colour is d, and these first-departure times are distinct because moves change one edge.

Let x_i != c be the colour to which zv_i changes at that first departure. Let r be the number of indices with x_i=d. A star edge whose first departure is to any other colour must change at least twice before ending in d. Thus the number of star moves is at least

    2s-r.                                                        (2)

At the first departure of zv_i, all later star edges zv_j, j>i, still have colour c. Immediately after that move, triangle z,v_i,v_j has star colours x_i and c, which are distinct. Its internal pair must consequently have colour in {x_i,c}.

The original internal pair has colour red or blue, never c. If its original colour differs from x_i, it must already have been changed by that time. Since its final colour is again its original colour, it must change at least twice during the full path.

Let e_i be the number of original pairs from v_i to later vertices whose colours differ from x_i. Assigning each internal pair to its earlier endpoint avoids double counting. The number of internal moves is at least

    2 sum_i e_i.                                                 (3)

This argument explicitly allows an internal pair to have temporary colour c rather than x_i: either possibility differs from its original colour whenever that pair is counted. No assumption that the interior stays binary is made.

Combining (2) and (3), a path of length L satisfies

    L >= 2s + sum_i (2e_i - indicator[x_i=d]).                    (4)

For each nonempty row i<s, put t_i=a_i+b_i=s-i. There are three cases:

- If x_i is red or blue, then e_i is b_i or a_i, respectively, and the row contribution is at least 2min(a_i,b_i).
- If x_i=d, then e_i=t_i, so the contribution is 2t_i-1. Since t_i>=1, this is strictly greater than 2min(a_i,b_i).
- If x_i is any other colour, then e_i=t_i and the contribution is 2t_i, again at least 2min(a_i,b_i).

The last row is empty; its contribution is at least -1. Therefore (4) and (1) imply

    L >= 2s-1 + 2 sum_(i<s) min(a_i,b_i)
      >= 2s-1 + 2te(G).

Together with the explicit path, this proves the exact formula. The lower bound already permits arbitrarily many additional colours, so no palette reduction assumption is needed. ∎

### 5. Structure of every shortest path

All inequalities in the lower-bound proof must be equalities for a shortest path. Consequently:

1. The first-departure order minimizes the ordering expression (1).
2. For every nonempty row, x_i is a red-blue majority colour for that row; either choice is allowed when the counts tie.
3. Only the last vertex in this order first departs directly from c to d.
4. Every other star edge changes exactly twice, first from c to its row-majority colour and finally to d. The last star edge changes exactly once.
5. Exactly te(G) internal pairs change. They are precisely the pairs disagreeing with the chosen optimum threshold colouring, and each changes exactly twice.

These are assertions about move counts, the first-departure ordering and the set of edited pairs. They do not assert that every geodesic contains a single intermediate snapshot equal to the corresponding optimum threshold graph. Different edits and star moves may be interleaved.

In particular, the shortest-path length is always odd. Its decomposition into star moves and internal moves is fixed, even though its detailed schedule need not be unique.

### 6. Fixed-interior star switching, for arbitrary Gallai interiors

The obstruction that led to the formula has a separate exact characterization. Let H be any Gallai colouring on s vertices, with no restriction on the number of colours it uses. Let c,d be distinct colours absent from H. Keep every internal edge of H fixed throughout.

**Fixed-interior theorem.** A legal star-only path from the uniform c-star to the uniform d-star exists if and only if H admits a vertex order v_1,...,v_s such that, for each i<s, the edges from v_i to all later vertices have one common colour. If such a path exists, its minimum length is exactly 2s-1.

**Necessity.** Order vertices by the first departure of their star edges from c. At departure i to x_i, every later star edge is still c. Because the fixed internal edges never have colour c, every internal edge v_i v_j, j>i, must have colour x_i. Thus the required order exists.

**Sufficiency.** The parking and reverse-unparking construction from Section 3 works verbatim with arbitrary row colours x_i.

**Exact length.** A c-star edge and a d-star edge cannot coexist: their triangle with z would have an internal colour different from both. Before the first star edge becomes d, all other s-1 star edges must therefore have left c through intermediate colours. They each need at least two moves, while the remaining star edge needs at least one. This gives 2s-1, attained by the construction. ∎

For a binary interior, the condition is precisely that G is threshold. Thus a binary P4, C4 or 2K2 interior makes the uniform c-star and uniform d-star disconnected if the interior is frozen. Internal editing reconnects them, and the exact theorem gives its necessary cost.

More generally, for arbitrary Gallai H let ell(H) be the minimum Hamming distance to a colouring whose rows are monochromatic in some vertex order. The first-departure argument gives

    dist(star_c(H),star_d(H)) >= 2s-1 + 2ell(H).                  (5)

Indeed, for each nonempty row the best original colour has frequency at least one, so assigning d costs 2t-1, strictly more than twice the minimum row mismatches. The binary upper bound uses the fact that editing any binary interior to a chosen binary target is automatically legal.

Equality in (5) is false for general interiors. The companion Part VII of this manuscript gives a completely explicit ternary interior H on eight vertices with ell(H)=2, legal distance 3 to the row class, and exact star-switch distance 21, exceeding the Hamming lower bound 19. Two necessary Hamming edits are frozen until a third internal edge changes. Adding colour-0 universal interior vertices gives the same obstruction for every s>=8: ell=2, legal row distance 3, and exact star distance 2s+5, all in a fixed palette of five colours including the two fresh star colours. Its proof excludes even a path of length 2s+4 by analyzing the single unit of possible slack in the first-departure bound. The report proves these assertions without a large reconfiguration census.

### 7. Quadratic detours for linearly different endpoints

Let M=binom(s,2). Any fixed ordering gives

    te(G) <= sum_(t=1)^(s-1) floor(t/2)
          = floor((s-1)^2/4).

Hence every star-switch instance on n=s+1 vertices satisfies

    dist(A,B) <= 2s-1 + 2floor((s-1)^2/4)
              = floor(n^2/2)-1.                                (6)

The leading constant is best possible within this family. There are at most

    N_s = s! 2^(s-1)

labelled threshold graphs: choose an elimination ordering and one binary colour per nonempty row. Different choices can represent the same graph, which only strengthens this upper bound.

Choose G by independently including each of its M pairs with probability 1/2. For each fixed threshold graph F, its edit distance from G has distribution Bin(M,1/2). The elementary binomial lower-tail bound gives

    Pr[distance(G,F) <= M/2-u] <= exp(-2u^2/M).

Taking a union bound over the at most N_s threshold graphs and choosing

    u = sqrt((M/2) log(2N_s))

shows that some G satisfies

    te(G) >= M/2 - sqrt((M/2) log(2s!2^(s-1))).

Consequently the maximum star-switch distance on n=s+1 vertices is

    (1/2+o(1))s^2 = (1/2+o(1))n^2.

This is attained asymptotically within a fixed palette of four colours, although the two endpoints differ on exactly n-1 edges. Thus no universal path-length bound linear in endpoint Hamming distance can hold with a constant independent of n. This family does not violate the proposed full-diameter bound (n-1)^2.

### 8. Complexity consequence

The decision version of Threshold Editing is NP-complete, even for split input graphs, by Theorem 1 of Drange, Dregi, Lokshtanov and Sullivan. The exact reduction here is

    te(G) <= k  if and only if  dist(star_c(G),star_d(G)) <= 2s-1+2k.

It follows that shortest-distance decision is NP-complete already for these four-colour star-switch instances, even when the binary interior graph is split. Membership in NP follows from the quadratic path bound (6), or directly from a threshold-editing witness and the explicit construction. The endpoints have identical interiors and differ on only one complete star.

This uses the verified primary hardness theorem; it does not assert that the metric connection itself has established bibliographic priority.

### 9. Exact diagnostic

`rainbow-star-switch-check.cpp` uses the independently generated Gallai reconfiguration graphs already underlying the finite diameter study, but performs selected-pair BFS queries instead of another diameter census. For each interior order s=1,2,3,4 it tests every labelled binary interior. Threshold edit distance is computed separately by the subset recurrence in Section 2.

The exact results are:

| Interior order s | Binary interiors | Threshold edits | Exact star-switch distance | Interiors in this row |
|---|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 | 1 |
| 2 | 2 | 0 | 3 | 2 |
| 3 | 8 | 0 | 5 | 8 |
| 4 | 64 | 0 | 7 | 46 |
| 4 | 64 | 1 | 9 | 18 |

All 75 distances agree with the theorem. The order-five, palette-four graph used for the last two rows has exactly 20,896 valid states and 198,720 directed legal moves, agreeing with the earlier census. The 18 nonthreshold labelled interiors are the twelve P4, three C4 and three 2K2 graphs.

Reproduce with:

    g++ -O3 -std=c++17 rainbow-star-switch-check.cpp -o rainbow-star-switch-check
    ./rainbow-star-switch-check > rainbow-star-switch-check.txt

The diagnostic is supplementary evidence; the all-order theorem follows from Sections 2–4 without a finite computation.

### 10. Exact formula when the final star uses an interior colour

There is a second exact ordering formula when the final star colour is one of the two allowed interior colours. Let the unchanged binary interior use colours a,b, let the initial star colour c be distinct from both, and prescribe the final uniform star colour a. The colour a is permitted to occur on zero interior edges as well.

For an ordering v_1,...,v_s, let p_i and q_i be the numbers of original a- and b-coloured pairs from v_i to later vertices. Then

    dist(star_c(G),star_a(G))
      = s + min over vertex orders of sum_(i=1)^(s-1) min(2q_i, 2p_i+1).   (7)

The source-priority reviewer derived this extension, and the symbolic reviewer independently checked it. It holds in any larger ambient palette.

**Upper bound.** For a chosen ordering, assign each nonempty target row either colour a, at cost 2q_i, or colour b, at cost 2p_i+1, choosing the smaller expression. Let F be the resulting binary row colouring and let E be its Hamming edit distance from the given interior. Edit the interior to F while the star is uniformly c, at cost E. Park every spoke in increasing row order at its row colour, with the final spoke changing directly c to a. This takes s moves. Every spoke parked in a is already final; change the b-spokes to a in reverse row order. These moves are legal by exactly the same triangle argument as Section 3: an earlier parked spoke agrees with its internal row, while later unparked spokes already agree in a. Finally restore the original interior at cost E. The total is s+2E plus the number of b-rows, which is the expression in (7).

**Lower bound.** Again order vertices by their first departures from c, and call the first new spoke colour x_i. If x_i=a, that spoke requires at least one move and every original b-pair in its later row must have changed and must be restored, giving a contribution at least 1+2q_i. If x_i=b, the spoke requires at least two moves and every original a-pair must change and be restored, giving at least 2+2p_i. Any other first-departure colour requires at least two spoke moves and all t_i=p_i+q_i internal pairs to change and be restored, giving 2+2t_i, which cannot improve either minimum. Each internal pair is counted only in its earlier row. The last, empty row requires at least one spoke move. Summing and minimizing over the first-departure order gives (7).

Thus the reduction is to a threshold-row editing objective with an additional unit charged for every row parked in b. It is not simply twice the unweighted threshold edit distance. For example, an all-a interior permits the s direct spoke changes, while an all-b interior gives 2s-1, agreeing with the fresh-target formula when a does not occur inside. No additional complexity claim is needed for this extension.

### Primary reference

Pål Grønås Drange, Markus Fanebust Dregi, Daniel Lokshtanov and Blair D. Sullivan, *On the Threshold of Intractability*, Journal of Computer and System Sciences 124 (2022), 1–25. DOI: [10.1016/j.jcss.2021.09.003](https://doi.org/10.1016/j.jcss.2021.09.003). [Full author manuscript](https://sites.cs.ucsb.edu/~daniello/papers/thresholdIntractJournal.pdf), page 2 for the recursive threshold definition and Theorem 1 (Threshold Editing NP-complete even on split graphs); page 4, Proposition 2.2, for the forbidden-induced-subgraph characterization.

## VII. A sharp obstruction to the general row-editing extension

### 1. Statement

Call a complete edge colouring a **row colouring** if its vertices admit an order in which every vertex has one common colour to all later vertices. Every row colouring is Gallai. The class is hereditary: deleting vertices from a row order gives a row order of the induced colouring.

For a Gallai colouring \(H\), let \(\tau(H)\) be its minimum Hamming distance to a row colouring, and let \(\delta(H)\) be its minimum legal single-edge recolouring distance to that class. The available palette may contain colours absent from \(H\).

**Theorem.** There is an explicit ternary Gallai colouring \(H\) on eight vertices for which

\[
\tau(H)=2,\qquad \delta(H)=3.
\]

Add a new vertex whose eight incident edges are initially all in a fresh colour \(c\). Keep \(H\) as the final interior colouring, and prescribe the fresh final star colour \(d\ne c\). The exact distance between these two nine-vertex states is

\[
\boxed{21.}
\]

Both assertions remain true with arbitrary extra ambient colours. In particular, the binary-interior star-switch formula \(2s-1+2\tau(H)\) does not extend unchanged to arbitrary Gallai interiors: here it gives \(19\). The example attains the upper bound \(2s-1+2\delta(H)=21\), but does not prove that replacement formula for other interiors.

The obstruction extends to every interior order \(s\ge8\), using the same three interior colours: there are colourings \(H_s\) with \(\tau(H_s)=2\), \(\delta(H_s)=3\), and exact fresh-star distance \(2s+5\). Thus a fixed palette of five colours suffices for the entire family; see Section 8.

### 2. The eight-vertex colouring

Use vertices \(0,\ldots,7\) and colours \(0,1,2\). The symmetric colour matrix is:

| Vertex | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | — | 2 | 1 | 1 | 0 | 0 | 1 | 1 |
| 1 | 2 | — | 1 | 1 | 0 | 0 | 1 | 1 |
| 2 | 1 | 1 | — | 1 | 1 | 1 | 1 | 0 |
| 3 | 1 | 1 | 1 | — | 1 | 1 | 1 | 0 |
| 4 | 0 | 0 | 1 | 1 | — | 0 | 0 | 0 |
| 5 | 0 | 0 | 1 | 1 | 0 | — | 0 | 0 |
| 6 | 1 | 1 | 1 | 1 | 0 | 0 | — | 0 |
| 7 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | — |

The only edge of colour 2 is \(01\), whose endpoints have identical colours to every other vertex. Thus every triangle containing \(01\) has its two other edges equal. All other triangles use only colours 0 and 1. This proves that \(H\) is Gallai.

Let \(T\) be obtained by changing \(07\) and \(17\) from 1 to 0. It is a row colouring. Its possible elimination orders have the successive layers

\[
[7],\quad \{2,3\},\quad \{4,5\},\quad [6],\quad \{0,1\},
\]

where either order is possible inside each two-vertex layer. Its nonempty row colours are respectively \(0,1,1,0,0,1,2\).

### 3. The nearest row colouring is uniquely \(T\)

For a vertex to be first in a row order, its incident colours must be made uniform. The minimum numbers of incident changes required in \(H\) are:

| First vertex | 0 or 1 | 2 or 3 | 4 or 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|
| Minimum row changes | 3 | 1 | 2 | 3 | 2 |

These are simply seven minus the largest colour frequency in the corresponding row. Colours absent from that row cannot improve the count.

The induced colouring on

\[
Q=\{0,1,6,7\}
\]

is not a row colouring: \(01\) has colour 2, \(67\) has colour 0, and all four crossing edges have colour 1. It has no monochromatic vertex.

Suppose a row colouring differs from \(H\) on at most two edges. Vertices 0,1,6 cannot be first. If vertex 4 or 5 is first, its two necessary row changes consume the entire budget and leave \(H[Q]\) unchanged, contradicting heredity of the row class.

Consider first vertex 2; vertex 3 is symmetric. Its unique one-edit uniform row changes \(27\) from 0 to 1. At most one edit remains on \(H-2\), and that edit must affect an edge of \(Q\), since otherwise the non-row induced colouring on \(Q\) survives. But in \(H-2\), only vertices 3,4,5 can be made monochromatic by one incident edit: they require, respectively, changes on \(37,34,35\). None of these edges lies inside \(Q\). The other vertices require at least two incident changes. Therefore a single edit inside \(Q\) leaves \(H-2\) without any monochromatic vertex, also impossible.

The first vertex must therefore be 7. Its two required changes are exactly \(07,17:1\to0\), and they exhaust the budget. The remaining induced colouring is already a row colouring. Hence

\[
\tau(H)=2,
\]

and \(T\) is the unique nearest row colouring. This argument allows arbitrary target colours, not just the original three.

The stated elimination layers of \(T\) can be read directly from the matrix: only 7 is initially monochromatic; after its deletion only 2 and 3 are monochromatic; after both are deleted only 4 and 5 are monochromatic; then 6 precedes the final pair 0,1.

### 4. Legal row distance is three

A two-move path to the row class would have to end at the unique nearest target \(T\), changing \(07\) and \(17\) once each. The first such change creates a rainbow on triangle \(017\), whose colours would be 2,0,1. Thus two moves are impossible.

Three suffice:

\[
01:2\to0,\qquad 07:1\to0,\qquad 17:1\to0.
\]

The first move is legal because 0 and 1 have identical exterior rows. The resulting colouring is binary, so the two subsequent changes are legal. The endpoint is a row colouring with order \(7,2,3,4,5,6,0,1\). Therefore \(\delta(H)=3\).

We will also use a stronger fact: both \(07\) and \(17\) are completely frozen in the initial interior. For \(07\), a change to 0 is blocked by vertex 1; a change to 2 is blocked by vertex 2; a change to any other colour is blocked by both kinds of triangle. The same holds for \(17\), exchanging 0 and 1. This statement concerns every alternative colour, including the fresh star colours.

### 5. A 21-move star switch

First perform the three interior changes of Section 4, producing the row colouring \(T'\) whose row order is \(7,2,3,4,5,6,0,1\).

With the star initially all \(c\), change its spokes in that order, except the final one, to the corresponding row colours

\[
0,1,1,0,0,1,0.
\]

Change the final spoke, at vertex 1, directly from \(c\) to \(d\), then change the seven parked spokes to \(d\) in reverse order. The unchanged interior row order makes every move legal: when an earlier spoke is parked, it agrees with its interior edges to all later vertices; when it is unparked, later spokes already agree in \(d\).

This costs \(2\cdot8-1=15\) star moves. Finally reverse the three interior changes. Since the star is now uniform \(d\), the reverse interior path is legal in the full graph. The total is

\[
3+15+3=21.
\]

### 6. Why twenty moves are impossible

Consider any candidate star-switch path of length \(L\le20\). Order its interior vertices \(v_1,\ldots,v_8\) by the first time their spokes leave \(c\). Let \(x_i\ne c\) be the colour of the spoke after that first departure. Every later spoke is still \(c\) at that time, so the interior pair \(v_i v_j\), \(j>i\), must then have colour \(x_i\) or \(c\). If its original colour is not \(x_i\), it must have changed, and must change again to recover the final interior \(H\).

For each nonempty row \(i<8\), let \(t_i=8-i\), let \(f_i\ge1\) be the largest original colour frequency in that later row, and put

\[
e_\pi=\sum_{i<8}(t_i-f_i),\qquad
\Delta_i=f_i-\#\{j>i:H(v_iv_j)=x_i\}.
\]

The quantity \(e_\pi\) is the Hamming cost of a best row colouring in this order, hence \(e_\pi\ge\tau(H)=2\). At least

\[
M=e_\pi+\sum_{i<8}\Delta_i
\]

interior pairs change, costing at least \(2M\) moves. A spoke whose first new colour is \(d\) needs at least one move; every other spoke needs at least two. Let \(b\) be 1 if \(x_8=d\), and 0 otherwise. Combining these counts gives

\[
L\ge16-b+2e_\pi+
\sum_{i<8}\left(2\Delta_i-\mathbf1_{x_i=d}\right).
\tag{1}
\]

Every summand is nonnegative. For \(x_i=d\), freshness of \(d\) gives \(\Delta_i=f_i\ge1\), so its summand is \(2f_i-1\ge1\). For any other colour, a nonzero \(\Delta_i\) costs at least two units.

Since \(L\le20\), equation (1) forces \(e_\pi=2\). Therefore its majority row colouring must be the unique nearest target \(T\), and its first-departure order has the layers in Section 3. In particular, the nonempty majority frequencies, in order, are

\[
5,6,5,4,3,2,1.
\]

All ordinary first-departure colours must be their row majority colours: a deviation would cost two extra units in (1). There can be at most one nonempty row departing directly to \(d\), and if there is one, its frequency must be one. This can only be the penultimate row, on the final pair \(\{0,1\}\).

#### Case 1: no nonempty row first departs to \(d\)

There are at least 15 star moves. The two interior pairs \(07,17\) must both be changed. Since both are completely frozen initially, some other interior pair must change before the first change of either one. That additional pair must also be restored. Thus at least six interior moves are necessary, giving \(L\ge21\), a contradiction.

This includes the possibility that the final empty row does not depart directly to \(d\), which only increases the star cost.

#### Case 2: the penultimate row first departs to \(d\)

Equation (1) leaves no slack: the final row must also depart directly to \(d\); there are exactly 14 star moves and six interior moves. The only interior pairs that change are

\[
07,\quad17,\quad01,
\]

and each changes exactly twice. Each therefore has one intermediate colour. When the penultimate spoke first changes to \(d\), the final spoke is still \(c\); triangle \(r01\), where \(r\) is the added root, forces the intermediate colour of \(01\) to belong to \(\{c,d\}\).

All other interior pairs remain fixed. Triangle \(027\) has fixed colours \(H(02)=1\), \(H(27)=0\), so the only possible nonoriginal colour on \(07\) is 0. Triangle \(127\) gives the same conclusion for \(17\). Immediately after the first of those two edges changes from 1 to 0, the other still has colour 1; triangle \(017\) therefore forces \(01\) to have colour 0 or 1.

This is impossible: \(01\) has only one intermediate colour, but that colour would have to lie in the disjoint sets \(\{0,1\}\) and \(\{c,d\}\). The contradiction excludes this case too.

Thus \(L\ge21\). Section 5 supplies equality, completing the proof.

### 7. Independent certificate and discovery record

`rainbow-row-counterexample.py` is a small standalone certificate using no subset-DP or BFS code from the discovery program. It checks the matrix, enumerates all 56 one-edit and 1,512 two-edit candidates over the three original colours, recognizes row colourings by deleting monochromatic vertices, lists explicit blocking triangles, and checks every move of the three-move row path and the 21-move star path. The current run completed in about 0.005 seconds. Its complete output is `rainbow-row-counterexample.json`.

The certificate finds no one-edit row target and exactly one two-edit row target, agreeing with the analytical proof of Section 3. The 21-move output is an explicitly verified **upper path**; the lower bound is the argument of Section 6, not an unperformed large state-space search.

The example was discovered after a multi-source BFS on all 210,987 ternary Gallai colourings of \(K_6\) found equality \(\delta=\tau\) throughout that finite set. The exact search had 37,779 row-colouring sources, checked 2,627,910 directed legal moves, and finished in 0.464 seconds. Its source and output are `rainbow-row-distance.cpp` and `rainbow-row-distance-n6.txt`. A subsequent targeted search for a positive local minimum of \(\tau\), recorded in `rainbow-row-descent.cpp` and `rainbow-row-descent.txt`, found the eight-vertex state above. These experiments explain discovery and guard against incorrect extrapolation; the present theorem has a complete finite mathematical proof.

### 8. An all-order obstruction with the same five colours

For \(s=8+t\), add a set \(P\) of \(t\) new vertices to \(H\), giving colour 0 to every edge incident with a new vertex. Denote the resulting interior colouring by \(H_s\). It is Gallai, since every new vertex has a uniform colour to the whole graph.

Restriction to the original eight vertices gives \(\tau(H_s)\ge2\) and \(\delta(H_s)\ge3\): every restricted row colouring is still a row colouring, and every restricted legal path remains legal after no-operations are removed. The same two Hamming edits and three legal edits as before attain those bounds, with the new vertices placed first in the resulting row order. Thus

\[
\tau(H_s)=2,\qquad\delta(H_s)=3.
\]

The nearest row colouring \(T_s\) is unique. Its restriction to the old vertices already needs two edits, so a nearest target spends its entire budget on the unique old target \(T\) and changes no edge incident with \(P\). Its elimination layers are

\[
P\cup\{7\},\qquad\{2,3\},\qquad\{4,5\},\qquad[6],\qquad\{0,1\}.
\]

Every order inside the first layer is possible; all its target rows have colour 0. No later-layer vertex becomes monochromatic before the earlier layers have been deleted. In an optimal row order of the original \(H_s\), a new vertex has original majority frequency at least seven, and vertex 7 has frequency at least five. The later frequencies remain \(6,5,4,3,2,1\). Hence the only nonempty row with majority frequency one is again the penultimate row on \(\{0,1\}\).

The three-edit row path, the fixed-interior row-star switch, and its reverse give an upper path of

\[
3+(2s-1)+3=2s+5.
\]

For the lower bound, replace 16 by \(2s\) in equation (1). A path of at most \(2s+4\) moves again has an optimal row order, and any nonempty direct departure to \(d\) can occur only at the penultimate row. If there is no such departure, at least \(2s-1\) star moves and six interior moves are needed, since the two required old edges are initially frozen. If there is such a departure, equality in the counting bound leaves exactly the same three edited interior pairs \(07,17,01\), each changed twice; the unchanged old triangles \(027,127,017\) yield exactly the contradiction of Section 6. Consequently

\[
\boxed{\operatorname{dist}_{\rm star}(H_s;c,d)=2s+5\qquad(s\ge8).}
\]

Only colours \(0,1,2,c,d\) are required. Additional available colours do not evade the counting or triangle arguments.

## VIII. Failure of an interior-snapshot proof mechanism

### Statement

There is a binary Gallai interior H on eight vertices and a legal fresh-colour star-switch path of length 33 such that the interior is never a row colouring at any point of the path. In fact, it always contains an unchanged induced binary P4.

Thus the assertion that **every** fresh-star-switch path must visit an interior row-class snapshot is false, already for binary interiors. A shortest-path-only version is not resolved by this example.

### Construction

Let A={0,1,2,3} and B={4,5,6,7}. Use binary colours a,b. Inside each block, give colour a to the three consecutive edges of its displayed four-vertex path, and b to its other three pairs. Give every A–B edge colour a.

Add a root r=8 whose eight incident edges initially all have colour c. The final interior is the same H and the final root star is uniformly d, where a,b,c,d are distinct.

Every row colouring is hereditary. A binary P4 is not a row colouring, because all four vertices see both colours and therefore none can start a monochromatic deletion order. Consequently, retaining the original P4 in either A or B certifies that the whole interior is outside the row class.

Perform the following three stages.

#### Stage 1: park the A-star in a

Change the three b-edges inside A to a. Change all four root–A edges from c to a. Restore those three internal A-edges to b.

This costs 3+4+3=10 moves. Block B remains an unchanged P4. Internal changes are binary and occur inside a block with uniform exterior colours. During the root–A changes, A is monochromatic a, all A–B edges are a, and the root–B star remains c. Each affected triangle has at most the two colours a,c.

#### Stage 2: switch the B-star from c to d

Change the three b-edges inside B to a. Park the root spokes at vertices 4,5,6 in a, then change the spoke at vertex 7 directly from c to d, and unpark the spokes at 6,5,4 to d in that order. Restore the three internal B-edges to b.

This costs 3+7+3=13 moves. Block A remains an unchanged P4. The interior of B is monochromatic a during its seven star moves, which are the elementary row-star construction. Every triangle involving the root, a vertex of A and a vertex of B has its A-spoke and its cross edge both in a, so the current B-spoke colour causes no rainbow.

#### Stage 3: switch the A-star from a to d

Change the three b-edges inside A to a. Change the four root–A spokes from a to d. Restore the three internal A-edges to b.

This costs 3+4+3=10 moves. Block B remains an unchanged P4. During the star moves, the A-interior and all cross edges are a while the B-spokes are d. All affected triangles use at most a,d.

The total is 10+13+10=33 moves. The interior ends exactly as it began, and the root star ends uniformly d. At every state at least one original P4 survives unchanged, so there is no interior row-class snapshot anywhere on the path.

### Exact certificate and limitation

`star-switch-avoids-row.py` constructs the path and checks every triangle after every move. It also checks the unchanged-P4 witness and independently runs monochromatic-vertex deletion to reject row-class membership at all 34 states. Its output, `star-switch-avoids-row.json`, contains the entire initial matrix and all 33 moves. The execution passed all checks.

An independent subset recurrence in the same small certificate gives te(H)=4. The already proved binary star-switch theorem therefore gives the actual shortest distance as 2*8-1+2*4=23. The displayed 33-move path is deliberately used only to refute the universal snapshot assertion; it is not claimed to be shortest, and it does not refute the formula 2s-1+2 delta(H).

The failed four-block proposal considered during this investigation should not be used: independent local switches through a/b do not lift when another block still has star colour c and their cross edges have a third colour q. That produces a rainbow c,q,a/b triangle. The present construction avoids that failure explicitly because the cross colour a is the colour in which the already parked star is held during the second stage.

## IX. Monochromatic-hub obstructions and the minimum palette

### 1. Statement and precise palette threshold

Let H be a Gallai colouring of K_n, let m=binom(n,2), and write

    mu(H) = minimum distance from H to any monochromatic colouring,
    R(H)  = distance from H to a monochrome in a fresh colour.

The fresh colour is absent from H. All distances allow arbitrary larger ambient palettes and single-edge moves preserving the absence of rainbow triangles; intermediate surjectivity is not required. Different choices of fresh colour have the same distance by relabelling. Additional colours cannot reduce a fixed-endpoint distance, by palette convexity.

**Theorem.**

1. If H uses at most two colours, then mu(H)+R(H)<=2m.
2. There are Gallai colourings H using exactly three colours for which mu(H)+R(H)>2m. One family has n=7S and

       R(H)=(125/4+o(1))S^2,
       mu(H)=(73/4+o(1))S^2,
       mu(H)+R(H)=(99/2+o(1))S^2,

   while 2m=(49+o(1))S^2.

Thus three is the minimum number of **used interior colours** for failure of this spread bound. The fresh monochrome itself requires one additional available colour.

A separate two-block family gives the larger normalized value mu(H)+R(H)=(19/18+o(1))n^2, using five initial colours; see Section 8. Both constructions can be made fully explicit with Walsh-Hadamard graphs as described in Section 9.

The statement rejects a proposed proof strategy for a diameter bound. It does not show that the full reconfiguration diameter exceeds 2m or (n-1)^2: paths need not pass through a monochromatic state.

### 2. Two used colours cannot violate the bound

For a binary colouring, let G be one colour class, let e=|E(G)|, and let ce(G) denote cograph edge-edit distance. The established binary distance theorem gives

    R(H)=m+ce(G).

The distance to either of its two own monochromes is just the number of opposite-coloured edges. Consequently

    mu(H)=min(e,m-e).

The empty and complete graphs are cographs, so ce(G)<=min(e,m-e). Hence

    mu(H)+R(H)
      = m+ce(G)+min(e,m-e)
      <= m+2min(e,m-e)
      <= 2m.

A colouring using only one colour has mu=0 and R=m, so it also satisfies the bound. Fresh colours cannot improve the nearest-monochrome choice, because their distance is at least m, while an existing binary colour gives distance at most m/2.

### 3. Exact additivity for a uniform crossing colour

Suppose H has disjoint vertex blocks V_1,...,V_k, and every edge between different blocks has one common colour q. Let H_i=H[V_i], let X be the number of crossing pairs, and fix any target colour z. Then

    dist(H,mono_z) = sum_i dist(H_i,mono_z) + X*1[z!=q].       (1)

The crossing colour is allowed to occur inside any of the blocks.

For the lower bound, restrict a path to each block, deleting no-operations. The moves on distinct blocks are disjoint, and the restricted paths cost at least their respective distances. If z!=q, each of the X crossing edges needs at least one move as well.

For equality, transform the blocks to monochromatic z one at a time along shortest internal paths. Every exterior vertex sees the active block uniformly in q, so no internal legal move creates a crossing rainbow triangle. Afterward the whole graph uses only q and z. Change every crossing edge to z once when necessary. This proves (1), including the case z=q and the case where q already appears inside a block.

### 4. The three-colour construction

Use three blocks A,B,C of sizes 5S,S,S. Their binary palettes are

    A: {1,2},   B: {1,3},   C: {2,3}.

Every edge joining different blocks has colour 3. The construction is Gallai: a triangle wholly within a block is binary, and a triangle meeting two or three blocks has at least two crossing edges in colour 3.

Let

    m_A=binom(5S,2),
    m_B=m_C=binom(S,2),
    M=m_A+m_B+m_C,
    X=11S^2,
    m=M+X=binom(7S,2).

Choose binary graphs in the three blocks with cograph-edit distances E_A,E_B,E_C satisfying

    E_i >= m_i/2 - epsilon_i,
    epsilon_A+epsilon_B+epsilon_C=o(S^2).                    (2)

Such choices exist, as proved in Section 6. Write E=E_A+E_B+E_C. For each block i and one of its two colours z, let N_i(z) count the edges of that colour.

The binary distance identity and (1) give the exact fresh-colour distance

    R=m+E.

For existing colours define their savings relative to R by

    S_1 = E_A+N_A(1) + E_B+N_B(1),
    S_2 = E_A+N_A(2) + E_C+N_C(2),
    S_3 = X + E_B+N_B(3) + E_C+N_C(3).

The X term in S_3 is essential: targeting colour 3 saves all crossing moves, as well as the savings inside both small blocks. Formula (1) gives

    dist(H,mono_z)=R-S_z  for z=1,2,3,
    mu(H)=R-max(S_1,S_2,S_3).

Therefore

    R+mu(H)-2m = 2E-max(S_1,S_2,S_3).                       (3)

### 5. A positive exact margin for sufficiently large S

Because ce(G_i)<=min(N_i(z),m_i-N_i(z)), hypothesis (2) also forces balance:

    m_i/2-epsilon_i <= N_i(z) <= m_i/2+epsilon_i.

Put epsilon=epsilon_A+epsilon_B+epsilon_C. The elementary inequality E_i+N_i(z)<=m_i follows because editing to the monochrome of colour z costs m_i-N_i(z). Combining this with 2E>=M-2epsilon and the exact savings gives

    2E-S_1 >= m_C-2epsilon,
    2E-S_2 >= m_B-2epsilon,
    2E-S_3 >= m_A-X-2epsilon.

Here

    m_A-X=(3S^2-5S)/2,
    m_B=m_C=(S^2-S)/2.

For S>=2, the smaller of these three main terms is m_B. Equation (3) consequently gives the explicit bound

    R+mu(H)-2m >= S(S-1)/2 - 2epsilon.                      (4)

Since epsilon=o(S^2), the right-hand side is positive for all sufficiently large S.

The same calculation gives the displayed asymptotic constants. Namely,

    M=(27/2+o(1))S^2,
    E=(27/4+o(1))S^2,
    m=(49/2+o(1))S^2,
    R=(125/4+o(1))S^2.

The savings S_1,S_2 are each (13+o(1))S^2, while S_3=(12+o(1))S^2. Hence mu=(73/4+o(1))S^2, and the excess over 2m is (1/2+o(1))S^2. For sufficiently large blocks every binary palette is genuinely used, so H uses exactly the three stated colours.

### 6. Existence of balanced cograph-hard binary blocks

For t vertices, let b=binom(t,2). There are at most

    N_t=t! * 8^(t-1)

labelled cographs. To see this, represent a cograph by an ordered full binary cotree: at most 4^(t-1) tree shapes, 2^(t-1) union/join labels and t! leaf labellings suffice. Overcounting is harmless.

For a uniformly random labelled graph G and any fixed cograph F, their edge Hamming distance has distribution Binomial(b,1/2). The elementary Hoeffding tail bound and a union bound show existence of G with

    ce(G) >= b/2 - sqrt((b/2)*log(2N_t)).

Indeed, for the displayed deviation the probability of being too close to any one cograph is at most 1/(2N_t), and summing over all cographs gives at most 1/2.

The error term is O(t^(3/2)*sqrt(log t)), hence o(t^2). Apply this independently at orders 5S,S,S to obtain (2). The balance assertion in Section 5 then follows automatically from the trivial upper bound ce(G)<=min(e,b-e); a separate concentration or independence assumption is unnecessary.

This is an existence construction of the three internal binary graphs. The external block structure and palette assignment are explicit. No particular finite block instance is claimed without supplying its cograph-distance certificate.

### 7. Why a common monochromatic hub can be too expensive

Take a copy H' of H with the same vertex/block structure but with three entirely new colour labels. For a hub colour used by H, it is fresh for H', so the route through that monochrome has length dist(H,mono_z)+R(H). The symmetric statement holds for a colour used by H'. A colour outside both used palettes gives length 2R(H).

The shortest route through any monochromatic hub therefore has length

    mu(H)+R(H)>2m.

Both endpoints use only three colours, with disjoint used palettes; six available colours suffice for this pair. This demonstrates that a proof of a universal 2m diameter bound must permit more general intermediates. It does not lower-bound the unrestricted distance between H and H' by mu(H)+R(H).


### 8. A sharper quantitative gap from two blocks

For a larger normalized gap, take two blocks A,B of sizes 2S,S. Give A a balanced cograph-hard binary colouring in colours {1,2}, give B one in disjoint colours {4,5}, and colour every crossing edge 3. This uses five colours initially.

Write m_A=binom(2S,2), m_B=binom(S,2), X=2S^2, and let E_A,E_B be the cograph-edit distances. Formula (1) gives **every** monochromatic distance exactly:

| Target colour | Exact distance |
|---|---|
| z in {1,2} | X + m_A-N_A(z) + m_B+E_B |
| z in {4,5} | X + m_A+E_A + m_B-N_B(z) |
| 3 | m_A+m_B+E_A+E_B |
| Any fresh colour | X+m_A+m_B+E_A+E_B |

The cograph-hardness condition gives E_A=m_A/2+o(S^2), E_B=m_B/2+o(S^2), and the same balance for each of the two colour orientations. The four target categories therefore have respective asymptotic distances

    (15/4+o(1))S^2,
    (21/4+o(1))S^2,
    (15/4+o(1))S^2,
    (23/4+o(1))S^2.

In particular, with n=3S,

    mu(H)+R(H)=(19/2+o(1))S^2
               =(19/18+o(1))n^2,

whereas 2m=n(n-1)=(1+o(1))n^2. The excess is (1/18+o(1))n^2.

There is also a finite error estimate. If E_A>=m_A/2-epsilon_A and E_B>=m_B/2-epsilon_B, put epsilon=epsilon_A+epsilon_B. Balance and the exact table give

    mu(H)>=3(m_A+m_B)/2-epsilon,
    R(H)>=X+3(m_A+m_B)/2-epsilon.

Thus

    mu(H)+R(H)-2m >= S(S-3)/2-2epsilon,

which is positive for all sufficiently large S.

Within this particular two-block construction, the ratio 2:1 maximizes the normalized asymptotic excess. For sizes xS,S with x>=1, the coefficient of S^2 in mu+R-2m is (x-1)^2/2 for 1<=x<=2, and 1/2 for x>=2. Dividing by n^2=(x+1)^2S^2 gives its maximum 1/18 at x=2. This optimization is only over the stated family, not over all Gallai colourings.

### 9. Fully explicit versions

The companion Part X of this manuscript supplies deterministic balanced cograph-hard graphs, so the probabilistic choices in Section 6 can be replaced when explicit adjacency rules are desired.

For N=2^k with k>=1, use the vertex set F_2^k and give an off-diagonal pair xy the first binary colour exactly when x dot y=0 in F_2. The corresponding Walsh matrix has operator norm sqrt(N). The companion proves

    ce(G_N) >= binom(N,2)/2
               - (N^(3/2)/4)*ceil(log_(3/2) N),

and the two colour classes have sizes N^2/4 and N(N-2)/4. Its proof splits a cograph repeatedly at a balanced cotree module, bounds the rank-one cut correlation by the Walsh operator norm, and sums over logarithmically many recursion levels. The module-balance and spectral arguments were independently checked for this application.

Taking S through powers of two makes the 2S,S construction of Section 8 entirely explicit. The error remains o(S^2), so its normalized 19/18 conclusion is unchanged.

An explicit **three-used-colour** family can instead use sizes 8S,S,S, retaining palettes {1,2}, {1,3}, {2,3} and crossing colour 3. All three block orders are powers of two. In this case,

    m=(50+o(1))S^2,
    R=(133/2+o(1))S^2,
    mu=(34+o(1))S^2,
    mu+R=(201/2+o(1))S^2 > 2m=(100+o(1))S^2.

This gives a deterministic adjacency description for a palette-minimal counterexample for every sufficiently large power-of-two S. Its gap is smaller after normalization than the two-block example, but it uses only three initial colours and one fresh target colour.

### Dependencies and disposition

The only non-elementary metric input is the already proved binary identity dist(binary G, fresh monochrome)=m+ce(G), recorded in Part I of this manuscript. Uniform-cross additivity, the palette calculation, the minimality of three used colours, and the counting existence argument are proved above. No new literature search or independent-original claim is needed for this companion corollary.


## X. Explicit Walsh extremal families

### 1. Explicit construction and theorem

For k>=1, put N=2^k and identify the vertices with the binary vectors x in F_2^k. For distinct x,y, put an edge in G_N exactly when

    x dot y = 0 in F_2.

Let M_N=binom(N,2), and define

    D_N = ceil(log_(3/2) N),
    B_N = (N^(3/2)/2) D_N.

Write ce(G_N) for cograph edit distance and te(G_N) for threshold edit distance. Then

    |E(G_N)| = N^2/4,
    |E(complement G_N)| = N(N-2)/4,

and

    max(0,(M_N-B_N)/2) <= ce(G_N) <= te(G_N) <= N(N-2)/4.       (1)

Consequently both edit distances satisfy

    ce(G_N) = (1/4+o(1))N^2,
    te(G_N) = (1/4+o(1))N^2

along the powers of two. The error in the lower bound is explicitly O(N^(3/2) log N). There is no random choice or search in the graph definition.

### 2. Walsh orthogonality and the exact edge count

Define the full symmetric N-by-N matrix

    W_xy = (-1)^(x dot y),

including its diagonal. For x,x' in F_2^k,

    sum_y W_xy W_x'y = sum_y (-1)^((x+x') dot y).

This sum is N when x=x'. When x differs from x', choose a coordinate where they differ and pair each y with the vector obtained by flipping that coordinate. The summands cancel in pairs. Hence

    W W^T = N I,

so the Euclidean operator norm of W is exactly sqrt(N).

Only the zero row has a nonzero row sum: its sum is N, while every other row sum is zero by the same pairing. Therefore the sum of all matrix entries is N. The diagonal sum is

    sum_x (-1)^(x dot x) = sum_x (-1)^(x_1+...+x_k) = 0,

because k>=1. Thus the sum over unordered off-diagonal pairs is N/2. If R and Q count the positive and negative off-diagonal unordered entries, then

    R+Q=M_N,  R-Q=N/2.

Solving gives R=N^2/4 and Q=N(N-2)/4, as claimed.

### 3. A balanced module in every cograph

A cograph is obtained recursively from single vertices by disjoint unions and complete joins. It therefore has a binary cotree: each internal node combines its two child graphs by one of those two operations. Every subtree leaf set is a module, meaning that each outside vertex is adjacent either to every vertex in that set or to none of them.

**Balanced-module lemma.** Every cograph on a vertex set S of size s>=2 has a module A such that

    s/3 < |A| <= 2s/3.

**Proof.** Start at the root of a binary cotree. Descend into a child whenever that child has more than 2s/3 leaves. Every visited node has more than 2s/3 leaves. At the final visited node, neither child has more than 2s/3 leaves. Its larger child has more than s/3 leaves and at most 2s/3 leaves. The leaf set of this child is the required module. ∎

The complement S\A has size at least s/3 and less than 2s/3. Both induced subgraphs are cographs. Thus the lemma can be applied recursively to both sides, producing a partition tree whose child sets always have size at most two thirds of the parent. Its depth is at most D_N. At each depth, the current sets are disjoint, and the sum of their sizes is at most N.

No assertion that S\A is itself a module is needed; its induced graph being a cograph suffices for the next recursive application.

### 4. Correlation with an arbitrary cograph

Fix any cograph F on the same labelled vertex set, and write

    sigma_F(x,y) = +1 if xy is an edge of F, and -1 otherwise.

The difference between agreement and disagreement counts of F and G_N is

    S(F) = sum_(x<y) W_xy sigma_F(x,y),

so their edit distance is

    distance(G_N,F) = (M_N-S(F))/2.                             (2)

Use the balanced recursive partition of F from Section 3. At a node with set S, choose its module A and put B=S\A. Since A is a module of F[S], for each y in B the value sigma_F(x,y) is independent of x in A. Let this common value be epsilon_y in {-1,+1}. The contribution of pairs crossing this split is exactly

    sum_(x in A,y in B) W_xy epsilon_y = 1_A^T W z_B,

where z_B is epsilon_y on B and zero elsewhere. By the operator norm bound,

    |1_A^T W z_B|
      <= sqrt(N) sqrt(|A||B|)
      <= (sqrt(N)/2)|S|.                                       (3)

Each unordered vertex pair occurs at exactly one split of the partition tree, where its endpoints first fall on opposite sides. Summing (3) over all nodes at one depth gives at most N^(3/2)/2. There are at most D_N nonempty depths of splitting nodes. Hence

    |S(F)| <= (N^(3/2)/2)D_N = B_N.

Applying (2) proves ce(G_N)>=(M_N-B_N)/2. Threshold graphs are cographs: their successive isolated or universal vertex additions are disjoint unions or joins with a singleton. Therefore te(G_N)>=ce(G_N). Finally the complete graph is threshold, so adding every absent pair costs N(N-2)/4 and gives the upper bound in (1). This completes the proof.

### 5. Explicit reconfiguration consequences

The previously proved exact metric identities turn (1) into three deterministic families. All statements below use labelled complete-graph colourings, legal single-edge moves, and no requirement that every palette colour remain present.

#### A prescribed fresh monochromatic target

Colour G_N red and its complement blue, and prescribe a third, initially absent colour. The exact binary-to-monochrome theorem gives

    distance = M_N + ce(G_N) = (3/4+o(1))N^2.

This explicitly attains the sharp leading monochromatic eccentricity established by the general upper bound. The earlier probabilistic existence proof is no longer needed to obtain an explicit sequence attaining that leading constant.

#### Two disjoint binary palettes

Use the same graph G_N at both endpoints, but encode the initial edges in colours a,b and the final edges in two disjoint colours c,d. The disjoint-binary-palette lower bound gives

    distance >= M_N + 2ce(G_N) >= 2M_N-B_N.

By endpoint-palette confinement it suffices to count a geodesic using {a,b,c,d}; changes within the initial palette, within the final palette, and between the two palettes then exhaust its moves. For completeness, the lower bound counts at least M_N changes between the two palette groups, at least ce(G_N) changes within the initial binary palette, and at least ce(G_N) within the final palette. The latter two counts follow by merging the opposite palette to the fresh target in the binary partial-cograph potential. These move categories are disjoint.

A monochromatic hub also gives distance at most 2M_N for any pair of binary endpoints: choose a majority colour of the first endpoint, reach its monochromatic state in at most M_N/2 moves, and reach that state from the other binary endpoint in at most M_N+ce(other)<=3M_N/2 moves. If the chosen colour already occurs in that endpoint, its distance is smaller. Therefore this explicit four-colour family has distance

    (1+o(1))N^2.

This proves the sharp leading constant 1 for the maximum distance between binary endpoints, while leaving the universal upper bound for arbitrary Gallai endpoints open.

#### A fresh-to-fresh star switch

Use the binary G_N as the unchanged interior, add one vertex whose incident edges switch from a fresh colour c to another fresh colour d, and allow arbitrary internal detours. The exact threshold-editing formula gives

    distance = 2N-1 + 2te(G_N) = (1/2+o(1))N^2.

The two endpoint colourings differ on exactly N edges. This is an explicit fixed-four-colour family with a quadratic required path despite a linear endpoint Hamming distance.

### 6. Explicit two-block obstruction to a monochromatic-hub inequality

The construction also removes randomness from the two-block counterexample to the proposed inequality

    nearest monochromatic distance + fresh monochromatic distance <= 2m.

Take blocks of sizes 2S and S, where S is a power of two. Inside the large block use G_(2S) in binary colours 1,2. Inside the small block use G_S in disjoint binary colours 4,5. Give every crossing pair colour 3. There are n=3S vertices and m=binom(3S,2) pairs.

Distances to a fixed monochromatic target are additive over the two interiors, plus the 2S^2 crossing pairs when their colour must change. The lower bound follows by restricting any path to each block and counting necessary crossing changes. For the upper bound, transform the two interiors independently to the target, while their exterior crossing colour is uniform, and then recolour the crossing pairs once. Every affected crossing triangle then uses only colour 3 and the target. Thus these are exact distance decompositions, not only upper estimates.

By (1), a fresh target outside all five original colours has distance

    R = (23/4+o(1))S^2.

The crossing colour 3 has distance (15/4+o(1))S^2. A target colour from the large interior also has distance (15/4+o(1))S^2, while a target colour from the small interior has distance (21/4+o(1))S^2. Hence the nearest monochromatic distance is

    mu = (15/4+o(1))S^2.

It follows that

    R+mu = (19/2+o(1))S^2 = (19/18+o(1))n^2,
    2m = (9+o(1))S^2 = (1+o(1))n^2.

The proposed inequality fails by a positive quadratic amount for all sufficiently large powers of two. Every edge colour in the family is specified by a binary dot product or the fixed crossing colour. The explicit error bound (1) can be substituted into the exact decompositions to obtain a numerical finite-order threshold if desired; no random existence claim is involved.

This obstructs that monochromatic-hub proof strategy. It is not a counterexample to the conjectured universal full-diameter bound (n-1)^2, because paths are free to avoid monochromatic intermediate states. The companion hub-obstruction reports distinguish these statements explicitly.

## XI. A parity restriction for shortest fresh-star switches


Agent 46 mathematical frontier note, 4 December 2026. This is a proved restriction on a remaining conjecture, not a proof of the conjecture.

Let H be any Gallai interior on s>=1 vertices. Let X have this interior and an external star uniformly in a colour c absent from H. Let Y have the same interior and its star uniformly in a different fresh colour d. Let sigma interchange c,d globally, fixing all other colours. Thus sigma(X)=Y and sigma is an automorphism of the reconfiguration graph.

### 1. A geodesic cannot contain a colour-swap fixed state

**Lemma.** No shortest X-to-Y path contains a state using neither c nor d.

**Proof.** Such a state is fixed by sigma. Reverse the path and swap c,d if necessary so that some fixed state appears in its first half. In this orientation choose the first fixed state F, and let its index be k. Then k<=L/2. Neither endpoint is fixed, so k>=1.

Let U be the predecessor of F. By the choice of F, the state U is nonfixed. Since U and F differ on one edge and F has no c/d-coloured edge, U therefore has precisely one such edge. Therefore U and sigma(U) differ on precisely that edge and are adjacent legal states. Follow the prefix from X to U, make this one-edge change to sigma(U), then follow the sigma-image of the reversed prefix to Y. This gives a path of length 2(k-1)+1=2k-1<L, a contradiction. ∎

### 2. A path without internal fresh colours has an odd geodesic length

**Proposition.** If a shortest X-to-Y path never uses c or d on an interior edge, its length is odd.

**Proof.** On such a path a c-spoke and a d-spoke cannot coexist: the interior edge joining their endpoints would have neither colour, producing a rainbow triangle. By the lemma, the path also cannot pass through a state with neither c nor d anywhere.

Consequently, choose a passage from c-spokes to d-spokes. It must contain a direct move c→d on one spoke, at a time when every other spoke has a nonfresh colour. The two states on the sides of this move are U and sigma(U): all other edges have colours fixed by sigma.

Let p be the length of the prefix to U and q the length of the suffix from sigma(U) to Y. The path length is p+1+q. Reflecting the prefix gives another path of length 2p+1; reflecting the suffix gives one of length 2q+1. If p and q differed, the shorter reflected path would contradict shortestness. Therefore p=q, and the length is 2p+1. ∎

### 3. What remains unresolved

An even shortest fresh-star distance, if one exists, must use at least one of the fresh colours on an interior edge along every geodesic. The proof does not show that both fresh colours must occur internally, and it does not exclude an even geodesic that uses internal fresh colours.

The exact binary formula 2s-1+2te(G) and the known ternary obstruction family both give odd distances. Those special cases do not establish oddness for arbitrary interiors. Likewise, the colour-swap symmetry alone is insufficient to justify the general formula 2s-1+2delta(H).

## XII. A completely explicit finite monochromatic-hub certificate


Agent 46 mathematical companion, 4 December 2026. This is an exact finite specialization of the Walsh construction and uniform-cross distance formulas already proved in Part X of this manuscript and Part IX of this manuscript. It requires no graph enumeration or probabilistic choice.

### The specified colouring

Set

\[
S=2^{20}=1,048,576.
\]

Take three blocks \(A,B,C\) of sizes \(8S,S,S\). Identify their vertices with \(\mathbb F_2^{23}\), \(\mathbb F_2^{20}\), and \(\mathbb F_2^{20}\), respectively. For distinct vertices \(x,y\) in a block, use its first colour when \(x\cdot y=0\) in \(\mathbb F_2\), and its second colour otherwise. The ordered block palettes are

\[
A:(1,2),\qquad B:(1,3),\qquad C:(2,3).
\]

Give every edge between different blocks colour 3. This completely specifies a Gallai colouring \(H\) on

\[
n=10S=10,485,760
\]

vertices, using exactly colours 1,2,3. Let \(R(H)\) be its distance to the all-4 colouring and \(\mu(H)\) its minimum distance to any monochromatic colouring. Additional available colours do not change these distances.

**Finite conclusion.** With \(m=\binom n2\),

\[
\boxed{\mu(H)+R(H)-2m>18,253,086,720.}
\]

Because distances are integers, the excess is at least \(18,253,086,721\). This is a specified finite counterexample to the proposed spread inequality. No claim is made that this order is minimal, or that the unrestricted reconfiguration diameter exceeds \(2m\).

### Exact error estimate

The Walsh/cograph theorem gives, for a block of power-of-two size \(N\),

\[
\operatorname{ce}(G_N)\ge\frac12\binom N2-\epsilon_N,
\qquad
\epsilon_N=\frac{N^{3/2}}4
\left\lceil\log_{3/2}N\right\rceil.
\]

The integer comparisons

\[
3^{35}\ge2^{55},\qquad3^{40}\ge2^{63}
\]

show that the respective ceiling logarithms for \(S=2^{20}\) and \(8S=2^{23}\) are at most 35 and 40. In fact, the preceding exponents fail, so these ceilings are exactly 35 and 40. Also \(8^{3/2}<23\), since \(8^3=512<529=23^2\).

Writing \(\epsilon=\epsilon_{8S}+2\epsilon_S\), we obtain

\[
\begin{aligned}
\epsilon
&\le\frac{S^{3/2}}4\bigl(8^{3/2}\,40+2\cdot35\bigr)\\
&<\frac{S^{3/2}}4\cdot990
=265,751,101,440.
\end{aligned}
\]

The strict inequality comes from \(8^{3/2}<23\), so it is preserved in the final margin.

### Applying the exact distance identity

Let \(m_A=\binom{8S}{2}\), \(m_B=m_C=\binom S2\), and \(X=17S^2\). The block cograph-edit distances sum to \(E\). The exact uniform-cross identity gives

\[
R=m+E,\qquad\mu=R-\max(g_1,g_2,g_3),
\]

where the three savings have the formulas in the hub-obstruction companion. The elementary bound \(\operatorname{ce}(G_i)+N_i(z)\le m_i\) gives

\[
g_1,g_2\le m_A+m_B,\qquad g_3\le X+2m_B.
\]

Since \(m_A-X\ge m_B\), all three are at most \(m_A+m_B\). Moreover \(2E\ge m_A+2m_B-2\epsilon\). Consequently

\[
R+\mu-2m
=2E-\max(g_1,g_2,g_3)
\ge m_B-2\epsilon.
\]

Now \(S^{3/2}=2^{30}\) and

\[
\begin{aligned}
m_B&=\frac{S(S-1)}2=549,755,289,600,\\
2\epsilon&<531,502,202,880,\\
m_B-531,502,202,880&=18,253,086,720.
\end{aligned}
\]

Equivalently, the same margin is

\[
\frac{S^{3/2}}2\left(1024-\frac1{1024}-990\right)
=18,253,086,720.
\]

Here \(m=54,975,576,145,920\), so the conclusion can also be stated as

\[
\mu(H)+R(H)\ge109,969,405,378,561.
\]

### Small arithmetic certificate

`rainbow-finite-hub-certificate.py` uses only Python integer arithmetic. It checks the power inequalities, square-root comparison by squaring, exact block/cross pair counts, savings-bound comparison, and final subtraction. It neither constructs nor enumerates the graph. The mathematical cograph-distance and additivity theorems remain the stated proof inputs.

Reproduce with:

```sh
python3 rainbow-finite-hub-certificate.py > rainbow-finite-hub-certificate.json
```

The JSON records all integers used in the certificate. No floating-point approximation is used.

## Formalized supporting arguments

Three Lean 4.36.0-rc2 files contain **42 kernel-checked supporting theorems**, with complete axiom reports and reproducible scripts in [the formalization directory](../formal/reconfiguration-agent46/README.md). The palette file directly defines colourings, no-rainbow states, single-edge moves and actual walks, and proves that every shortest walk remains within its endpoint palette. The potential file proves counting, lower bounds and equality rigidity under explicit local editing laws. The nested core proves restriction averaging/equality, indexed palette intersections and the lock on actual walks used in Part V.

These are supporting formalizations. The graph-theoretic cograph erasure-invariance lemma, the majority construction, concrete complete-graph restriction construction, exact threshold first-departure argument and infinite saturation construction have not been claimed as fully formalized. All 42 printed axiom reports contain only standard Lean axioms; there is no `sorryAx`, newly declared axiom or unchecked native computation. The [scope and reproduction notes](../formal/reconfiguration-agent46/README.md) identify each explicit hypothesis and remaining mathematical step.

## References

1. A. Gyárfás and G. Simonyi, *Edge colorings of complete graphs without tricolored triangles*, Journal of Graph Theory 46 (2004), 211–216. [DOI](https://doi.org/10.1002/jgt.20001); [primary full text](https://www.math.u-szeged.hu/~hajnal/seminars/kombszem/cikkek/szemi_gallai_color.pdf). Theorem A supplies the decomposition; Proposition B records the $n-1$ colour bound also proved in Part IV.
2. A. Fritz, M. Hellmuth, P. F. Stadler and N. Wieseke, *Cograph editing: Merging modules is equivalent to editing P4s*, The Art of Discrete and Applied Mathematics 3 (2020), #P2.01. [DOI](https://doi.org/10.26493/2590-9770.1252.e71). Proposition 3.7 concerns ordinary module-preserving editing. Our free-pair partial-specification version is independently proved in Part I.
3. P. G. Drange and M. Pilipczuk, *A Polynomial Kernel for Trivially Perfect Editing*, Algorithmica 80 (2018), 3481–3524. [Primary full text and DOI](https://link.springer.com/article/10.1007/s00453-017-0401-6). Section 6.1, Theorem 9 supplies Cograph Editing NP-completeness, including maximum degree four.
4. P. G. Drange, M. F. Dregi, D. Lokshtanov and B. D. Sullivan, *On the Threshold of Intractability*, Journal of Computer and System Sciences 124 (2022), 1–25. [DOI](https://doi.org/10.1016/j.jcss.2021.09.003); [full author manuscript](https://sites.cs.ucsb.edu/~daniello/papers/thresholdIntractJournal.pdf). Theorem 1 supplies Threshold Editing NP-completeness, even for split graphs.

## Review and priority disposition

The original infinite saturation result and its existing signed reviews are separate from this newly authored companion. Same-invocation adversarial support reconstructed the partial-module proof, legal-erasure invariant, majority construction and its exact slack algebra; it also rejected an overstrong informal assertion about binary flips inside green components. The final proofs do not use that assertion. Subsequent author-side analytical audits accepted the exact general-interior obstruction and its all-order family, the recursively uniform endpoint diameter theorem, and the ordering formula when a binary interior star switches to one of its existing colours. The eight-vertex obstruction rejects a generalization suggested by all 210,987 ternary order-six states; no extrapolation from that census is used. The final exact block-additivity and balanced-cograph-module spectral arguments also passed cross-checks within this same author invocation, including the minimum three-used-colour obstruction and explicit Walsh editing lower bounds. A proposed four-block path was rejected because its local moves create cross-block rainbow triangles, and the valid snapshot counterexample is explicitly distinguished from the still-open shortest-path question. These checks are recorded as author-side validation, not as the required two independent persistent identities.

A bounded two-engine search for Gallai recolouring/reconfiguration, cograph editing and monochromatic distance did not identify this precise distance identity or majority eccentricity theorem. This is a limited search disposition, not a proof of absolute priority. The classical Gallai decomposition, cograph machinery, hardness input and elementary palette-projection observation receive their appropriate attribution. No finite example, strengthened companion, or reformulation is counted as another original open problem.
