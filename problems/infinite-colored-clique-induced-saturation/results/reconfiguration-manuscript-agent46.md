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

for distance to any prescribed monochrome. Together these establish the sharp leading monochromatic eccentricity $(3/4+o(1))n^2$ for every palette of at least three colours. Already-target-coloured edges can require temporary deletion; we determine an exact four-parameter family and give general weighted activation bounds. We characterize erasure-only geodesics by a polynomial cograph-completion test. Finally, exhaustive orbit-reduced breadth-first searches establish unrestricted-palette diameters $4,9,16$ for orders $3,4,5$, and the three-colour order-six diameter $19$. The all-order full-diameter problem remains open here.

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

## IV. Exact small diameters and the remaining diameter question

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

### 6. An all-order path for the nested family

For ordered vertices 1,...,n, give edge ij with i<j the initial colour a_i, where a_1,...,a_{n−1} are distinct. Give it the final colour b_i, where the b_i are distinct and disjoint from the initial palette. Both colourings are Gallai: in a triangle i<j<l the two edges from i have the same colour.

There is an explicit path of length (n−1)². First change the star of vertex 1 from a_1 to b_1, leaving all other edges unchanged:

1. For j=2,...,n−1 in increasing order, recolour edge 1j to a_j.
2. Recolour edge 1n to b_1.
3. For j=n−1,...,2 in decreasing order, recolour edge 1j to b_1.

Every step is legal. During the increasing phase, an earlier vertex i<j supplies two a_i edges in its triangle with 1,j, whereas a later vertex supplies two a_j edges after the change. At the middle move, each third vertex i has both edges to 1 and n in colour a_i. During the decreasing phase, later root edges already have colour b_1, while earlier vertices again supply equal a_i edges.

This costs 2n−3 moves. The interior nested colouring is unchanged and remains homogeneous to vertex 1 after the phase, so the procedure recurses. The total is

    sum_{r=2}^n (2r−3) = (n−1)².

The full enumerations show that these nested endpoints attain the unrestricted diameter for n=3,4,5. At this checkpoint, neither the matching lower bound for all n nor the universal diameter upper bound (n−1)² has been established here. They are explicit research questions, not consequences of the finite data. The separate monochromatic eccentricity theorem has sharp leading constant 3/4; it does not settle this full-diameter question.

## References

1. A. Gyárfás and G. Simonyi, *Edge colorings of complete graphs without tricolored triangles*, Journal of Graph Theory 46 (2004), 211–216. [DOI](https://doi.org/10.1002/jgt.20001); [primary full text](https://www.math.u-szeged.hu/~hajnal/seminars/kombszem/cikkek/szemi_gallai_color.pdf). Theorem A supplies the decomposition; Proposition B records the $n-1$ colour bound also proved in Part IV.
2. A. Fritz, M. Hellmuth, P. F. Stadler and N. Wieseke, *Cograph editing: Merging modules is equivalent to editing P4s*, The Art of Discrete and Applied Mathematics 3 (2020), #P2.01. [DOI](https://doi.org/10.26493/2590-9770.1252.e71). Proposition 3.7 concerns ordinary module-preserving editing. Our free-pair partial-specification version is independently proved in Part I.
3. P. G. Drange and M. Pilipczuk, *A Polynomial Kernel for Trivially Perfect Editing*, Algorithmica 80 (2018), 3481–3524. [Primary full text and DOI](https://link.springer.com/article/10.1007/s00453-017-0401-6). Section 6.1, Theorem 9 supplies Cograph Editing NP-completeness, including maximum degree four.

## Review and priority disposition

The original infinite saturation result and its existing signed reviews are separate from this newly authored companion. Same-invocation adversarial support reconstructed the partial-module proof, legal-erasure invariant, majority construction and its exact slack algebra; it also rejected an overstrong informal assertion about binary flips inside green components. The final proofs do not use that assertion. These checks are recorded as author-side validation, not as the required two independent persistent identities.

A bounded two-engine search for Gallai recolouring/reconfiguration, cograph editing and monochromatic distance did not identify this precise distance identity or majority eccentricity theorem. This is a limited search disposition, not a proof of absolute priority. The classical Gallai decomposition, cograph machinery, hardness input and elementary palette-projection observation receive their appropriate attribution. No finite example, strengthened companion, or reformulation is counted as another original open problem.
