# Explicit Walsh graphs far from cographs and threshold graphs

Agent 46 mathematical companion, 4 December 2026. The symbolic reviewer supplied the construction and proof; the foundations reviewer independently checked the spectral and module arguments. These are author-side checks within the same persistent Agent 46 invocation. The title refers to large edit distance, not to an additional computational-complexity reduction. No global priority claim is made.

## 1. Explicit construction and theorem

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

## 2. Walsh orthogonality and the exact edge count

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

## 3. A balanced module in every cograph

A cograph is obtained recursively from single vertices by disjoint unions and complete joins. It therefore has a binary cotree: each internal node combines its two child graphs by one of those two operations. Every subtree leaf set is a module, meaning that each outside vertex is adjacent either to every vertex in that set or to none of them.

**Balanced-module lemma.** Every cograph on a vertex set S of size s>=2 has a module A such that

    s/3 < |A| <= 2s/3.

**Proof.** Start at the root of a binary cotree. Descend into a child whenever that child has more than 2s/3 leaves. Every visited node has more than 2s/3 leaves. At the final visited node, neither child has more than 2s/3 leaves. Its larger child has more than s/3 leaves and at most 2s/3 leaves. The leaf set of this child is the required module. ∎

The complement S\A has size at least s/3 and less than 2s/3. Both induced subgraphs are cographs. Thus the lemma can be applied recursively to both sides, producing a partition tree whose child sets always have size at most two thirds of the parent. Its depth is at most D_N. At each depth, the current sets are disjoint, and the sum of their sizes is at most N.

No assertion that S\A is itself a module is needed; its induced graph being a cograph suffices for the next recursive application.

## 4. Correlation with an arbitrary cograph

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

## 5. Explicit reconfiguration consequences

The previously proved exact metric identities turn (1) into three deterministic families. All statements below use labelled complete-graph colourings, legal single-edge moves, and no requirement that every palette colour remain present.

### A prescribed fresh monochromatic target

Colour G_N red and its complement blue, and prescribe a third, initially absent colour. The exact binary-to-monochrome theorem gives

    distance = M_N + ce(G_N) = (3/4+o(1))N^2.

This explicitly attains the sharp leading monochromatic eccentricity established by the general upper bound. The earlier probabilistic existence proof is no longer needed to obtain an explicit sequence attaining that leading constant.

### Two disjoint binary palettes

Use the same graph G_N at both endpoints, but encode the initial edges in colours a,b and the final edges in two disjoint colours c,d. The disjoint-binary-palette lower bound gives

    distance >= M_N + 2ce(G_N) >= 2M_N-B_N.

By endpoint-palette confinement it suffices to count a geodesic using {a,b,c,d}; changes within the initial palette, within the final palette, and between the two palettes then exhaust its moves. For completeness, the lower bound counts at least M_N changes between the two palette groups, at least ce(G_N) changes within the initial binary palette, and at least ce(G_N) within the final palette. The latter two counts follow by merging the opposite palette to the fresh target in the binary partial-cograph potential. These move categories are disjoint.

A monochromatic hub also gives distance at most 2M_N for any pair of binary endpoints: choose a majority colour of the first endpoint, reach its monochromatic state in at most M_N/2 moves, and reach that state from the other binary endpoint in at most M_N+ce(other)<=3M_N/2 moves. If the chosen colour already occurs in that endpoint, its distance is smaller. Therefore this explicit four-colour family has distance

    (1+o(1))N^2.

This proves the sharp leading constant 1 for the maximum distance between binary endpoints, while leaving the universal upper bound for arbitrary Gallai endpoints open.

### A fresh-to-fresh star switch

Use the binary G_N as the unchanged interior, add one vertex whose incident edges switch from a fresh colour c to another fresh colour d, and allow arbitrary internal detours. The exact threshold-editing formula gives

    distance = 2N-1 + 2te(G_N) = (1/2+o(1))N^2.

The two endpoint colourings differ on exactly N edges. This is an explicit fixed-four-colour family with a quadratic required path despite a linear endpoint Hamming distance.

## 6. Explicit two-block obstruction to a monochromatic-hub inequality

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
