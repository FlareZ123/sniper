# Complete invertibility criterion for unicyclic eccentricity matrices; exact even-cycle inertia

**Candidate complete companion to Section 5** of Chakraborty–Mahato, [arXiv:2611.32567v1](https://arxiv.org/abs/2611.32567), 24 November 2026. Their Theorem 5.2(a) classifies invertibility whenever some attached tree has height at least two. Part (b) gives only a necessary condition for height-at-most-one attachments, namely at most one leaf at each cycle root; Remark 5.1 explicitly shows that condition is not sufficient. The theorem below completes this remaining classification, with a simple combinatorial rule and all inertia indices for even cycles, and an exact bounded-width recurrence (also a smaller signed-form criterion) for odd cycles. The latter is algorithmic, not a closed enumeration of odd height patterns. The original Problem 1.1 concerns irreducibility, which is different; see the central-block manuscript.

## 1. Setup and statement

A binary sun U(h) consists of a cycle C_g with one extra leaf at root i if h_i=1, none if h_i=0. Indices are modulo g. Put k=floor(g/2), and write r_i for the root and l_i for its leaf if present. For g>=4, let

    M_i = max_{j!=i}(delta(i,j)+h_j),
    delta(i,j)=min((j-i) mod g,(i-j) mod g).

Each vertex at level a in branch i has eccentricity a+M_i, since M_i>=2, and for distinct branches i,j the eccentricity entry between levels a,b is

    a+b+delta(i,j) if b+delta(i,j)=M_i or a+delta(i,j)=M_j,
    0 otherwise.                                          (1)

Within a branch all entries vanish. This follows immediately from the distances and the definition of the eccentricity matrix E.

The source's Theorem 5.2 reduces invertibility for every unicyclic graph to the following alternatives:
* If any height is >=2, invertible iff it is G_m (m>=1): C4 with m internally disjoint length-two paths attached at v0, one leaf at v1 and v3, none at v2. This is prior art.
* If all heights <=1 but a root has >=2 leaves, singular (source Theorem 5.2(b)).
* Otherwise it is a binary sun, whose complete invertibility test is established here.

For g=3 it is invertible iff the leaf count is 0 or 3. For g=4 iff the leaf count is not 3. For every even g>=6 use the path rule in Section 2; for every odd g>=5 use the exact recurrence or reduced-form rule in Sections 3–4. All are tests on the binary cyclic word alone, without forming the original distance matrix.

## 2. Even cycle: purely combinatorial classification and inertia

Let g=2k>=6. Fold opposite roots into k columns c=0,...,k-1 with pairs {c,c+k}. Call a column empty (00), full (11), or mixed (01/10). For every mixed column c let i_c be its unique root with a leaf, regarded as a residue modulo 2k.

Build a graph P on the mixed columns as follows. Examine consecutive mixed columns c,d in cyclic order (including the last-to-first pair if there are >=2). Write s=(d-c) mod k, 1<=s<=k-1. Join c,d exactly when

    s=1, or s=2 with the intervening column empty,
    AND i_d-i_c = s-k mod 2k.                            (2)

No edges when there are fewer than two mixed columns. The graph is a union of paths (including isolated vertices) and possibly one odd cycle. A two-vertex graph cannot acquire parallel edges by applying the rule twice.

**Theorem.** E(U(h)) is nonsingular iff every path component of P has an even number of vertices. The nullity is exactly the number of odd-order path components. Its inertia is also explicit: start with (k+n11,k+n11,0), where n11 is the number of full columns. Add (floor(m/2),floor(m/2),m mod 2) for every path of order m. For an odd cycle of order 2s+1 add (s+1,s,0) if s is odd, and (s,s+1,0) if s is even.

**Proof.** For even g, M_i=k+h_{i+k}. The only possible interbranch nonzero entries in (1) have delta=k or k-1. In a full antipodal column, each root has precisely one neighbor in the support graph: the opposite leaf, with entry k+1. Eliminating each of the two corresponding symmetric 2x2 pivots leaves the remaining principal submatrix unchanged. Indeed for a pendant root and its neighbor the inverse of the pivot [[0,w],[w,0]] has zero diagonal, and only the neighbor has couplings to the remaining variables, so the Schur correction vanishes. Each pivot adds one positive and one negative eigenvalue by congruence.

In a mixed column, denote by A the root with a leaf L, and B its opposite root with no leaf. The root B has only two nonzero entries: k to A and k+1 to L. Replace basis vector A by A'=A-tL, t=k/(k+1), in a simultaneous row-and-column congruence. Then B is adjacent only to L. Eliminate pivot (B,L) with no Schur correction, leaving A'. This can be done for every mixed column; other such basis changes and eliminations do not affect the pendant-pivot property.

The remaining basis consists of two ordinary roots from each empty column and one A'_i from each mixed column. Its diagonal is zero. A pair of roots in the same empty column has entry k. Between distinct columns, entries can only occur for root indices of distance k-1, with at least one mixed endpoint, and every such entry equals

    b=-k^2/(k+1).                                        (3)

For an empty root and a mixed root this is -t*k. For two mixed roots it is -2t*k+t^2*(k+1)=b, by (1). Two ordinary roots at distance k-1 have zero entry. Full columns are absent.

Each empty column has invertible pivot [[0,k],[k,0]] and no connections to other empty columns. A mixed root can attach by (3) to at most one of the two empty roots in each of the two neighboring columns (the neighbors are distinct since k>=3). Eliminating all empty pivots creates a new edge only when an empty column has mixed neighbors on both sides attached to its two different roots. That entry is

    c0=-b^2/k<0.                                         (4)

Attachments to the same empty root cause no correction; no diagonal entries arise because each mixed neighbor attaches to just one root of the empty column. No interactions can propagate through two empty columns since their mutual entries are zero.

Moving one column clockwise along a distance-(k-1) edge changes the root index by 1-k modulo 2k. Moving two columns clockwise across an eliminated empty column with different attachments changes it by (1-k)+k+(1-k)=2-k. Thus the remaining support is exactly rule (2), with negative edge weights b or c0. Any cycle must traverse all mixed columns in circular order and its successive gaps sum to k. If there are m mixed columns on such a cycle, the root displacement is k-mk modulo 2k, so m must be odd. This also rules out parallel edges from the two opposite traversals when m=2. Every other component is a path.

There are two pivots per full column and one per other column, totaling k+n11 positive-negative pairs. A weighted zero-diagonal path with nonzero edge entries can be eliminated from an end in 2x2 pivots, leaving one zero precisely at odd order. An odd weighted cycle of order 2s+1 has determinant twice the product of its edge weights (the only nonzero permutations are the two full cycles: transpositions cannot cover odd order), hence negative. Its deletion of any one vertex gives a nonsingular path with s positive and s negative eigenvalues. By interlacing, exactly one extra eigenvalue is positive or negative; negative determinant forces s+1 negatives when s is even, and s negatives when s is odd. This proves all assertions.

**Small even cycle g=4.** The same first-stage full/mixed pivots apply. With one leaf, the remaining three vertices are an empty antipodal pair with edge k and the mixed A' adjacent to both with entry b; eliminating the empty pair leaves negative diagonal -2b^2/k. With two leaves, either one full and one empty column, or two mixed columns with a single b edge. With three leaves, the full and mixed pivots leave one zero. Zero or four leaves give only pivots. Accordingly inertia by leaf count 0,...,4 is

    (2,2,0), (2,3,0), (3,3,0), (3,3,1), (4,4,0).

Rule (2) and component counting take O(g) time and space and give the inertia without numerical eigenvalues.

## 3. Odd cycle: exact finite-width determinant recurrence

For g=2k+1>=5, renumber positions by t -> kt mod g, so the two farthest cycle vertices have offsets +/-1. The distance-(k-1) vertices have offsets +/-3, because 3k=k-1 mod (2k+1). Let h now denote the binary word in this antipodal order. Set q_t=1 iff h_{t-1}=h_{t+1}=0 (a low root). Then M_t=k+1-q_t. Formula (1) shows that all nonzero entries connect positions with offsets +/-1 or +/-3. Each position has one or two vertices. Use the ordering (t,0),(t,1 if present) for t=0,...,g-1, writing N=g+sum h, and construct the sparse row weights w_{rj} by

    for positions t,s with offset +/-1 set delta=k,
    for offset +/-3 set delta=k-1;
    w_(t,a),(s,b)=a+b+delta
      iff b+delta=k+1-q_t or a+delta=k+1-q_s.

All other entries are zero. The four offsets are distinct for g>=5. The scalar cyclic bandwidth is at most 7.

Here is an explicit signed transfer recurrence on the binary word, using only these locally given weights. Number rows and columns from 0 to N-1; let C_r be the nonzero columns of row r and L(j) the last row in which column j is nonzero. If any row or column is identically zero return 0. Start D_0(empty)=1. For r=0,...,N-1, from every state S of used columns and every j in C_r minus S, put T=S union {j}; discard this transition unless every column with L(c)=r lies in T. Otherwise add

    D_(r+1)(T) += (-1)^(#{c in S:c>j}) * w_(r,j) * D_r(S).   (5)

The exact determinant is D_N({0,...,N-1}), with missing states interpreted as zero. The matrix is invertible iff this integer is nonzero.

**Proof.** Each transition appends a distinct column to the partial row-to-column permutation, multiplying its weight and the sign of all new inversions. A column whose last opportunity has passed must already have been selected, so the pruning condition discards only partial permutations without possible completion. Conversely every nonzero full permutation passes every pruning check. This is precisely the Leibniz determinant expansion, with partial states combined by addition.

This is a bounded-width transfer, not a generic exponential expansion: at row r, columns whose last appearance is <r are all obligatorily used; columns whose first appearance is >=r are all unused. Only columns having appearances both before r and at or after r can vary. For cyclic bandwidth w, at most 2w such columns are near the row cut and at most 2w near the global cyclic seam. Here w=7, so there are at most 28 variable bits, independent of g. Each row has at most 8 choices. One may store only active bits and the forced-expired-column contribution to inversion parity (precomputable in O(g log g) using a Fenwick tree of expired indices); this gives O(2^28*g+g log g) exact ring operations and O(2^28+g) space, in the unit-cost arithmetic model. The included simpler Python implementation stores full integer bitmasks, so its bit complexity also includes their length and the determinant integer sizes. It never enumerates all N! permutations. The same recurrence with a diagonal indeterminate gives the characteristic polynomial if desired.

All-zero word: E=k A(C_g) in this ordering, determinant 2 k^g. All-one word: roots/leaves ordered in two groups give block form [[0,B],[B,C]] with B=(k+1)A(C_g); determinant (-1)^g det(B)^2=-4(k+1)^(2g), also nonzero.

For g=3, zero and three leaves give A(K3) and the full-root/leaf block form respectively, both invertible; one leaf gives two equal root rows, and two leaves give a zero 3-by-3 root block and only two leaf columns. The respective inertias are (1,2,0),(1,2,1),(2,2,1),(3,3,0).

## 4. Odd-cycle high-row elimination: smaller signed-form test

This is an alternative exact algebraic criterion, with a useful combinatorial singularity filter before any determinant. Retain the antipodal order and q above. Separate high roots (q_t=0) from the low roots and all leaves. The high-high root block vanishes. Write the resulting E as [[0,B],[B^T,C]]. On the coordinates of the latter group define a_t=k times the low root coordinate if present (zero otherwise), b_t=(k+1) times the leaf coordinate if present (zero otherwise), z_t=a_t+b_t. Formula (1) gives the high root t equation

    (B y)_t=z_(t-1)+z_(t+1).

Define J on the g positions, with edge {t-1,t+1} for every high root t. It is a subgraph of the step-two cycle (a single cycle because g is odd). Call position t unavailable if q_t=h_t=0; then z_t=0. At other positions z_t is freely specifiable, with one additional independent variable when q_t=h_t=1.

If some low root exists, J is a union of paths, counting isolated vertices as paths. The rows of B have full rank iff every path of J contains at most one unavailable position. To prove this, a path of r positions has r-1 equations z_u+z_v. If it contains b>=2 unavailable positions there are at most r-b<r-1 free z coordinates, proving deficiency. With no unavailable position, the path equations have rank r-1; with exactly one unavailable position, the only solution of the homogeneous equations is zero, so the square coefficient matrix is invertible. When J is the full odd cycle, its unsigned incidence determinant is 2; the rows have full rank iff there are no unavailable positions (equivalently all leaves present). Thus failure of the path condition always proves singularity of E, without any arithmetic on weights.

When B has full row rank, the inertia of E is the sum of one positive-negative pair per high root and the inertia of C restricted to ker B. To see this, choose coordinates on Y with B=[I,0], giving matrix [[0,I,0],[I,C11,C12],[0,C21,C22]]; elementary symmetric elimination of the first two blocks leaves C22 unchanged and contributes equal positive and negative counts. This also proves equivalence of invertibility with nonsingularity of the restriction.

Parameterize ker B: each path with an unavailable position has z=0 throughout. Each path with none has one parameter, with alternating signs along the path. For each isolated leaf in the antipodal word (h_t=q_t=1), introduce one more independent parameter b_t and take a_t=z_t-b_t. At the other available positions, (a_t,b_t)=(z_t,0) for q_t=1, or (0,z_t) for h_t=1. All unavailable coordinates are zero. In the all-one cycle case the restriction has dimension zero and is nonsingular by convention.

The restricted quadratic form, with the convention that it equals one half of y^T C y, is

    sum_t [ a_t a_(t+1)/k + (k+2)b_t b_(t+1)/(k+1)^2 ]
    + sum_t [ (a_t b_(t+3)+a_(t+3)b_t
          +(q_t+q_(t+3)-q_t q_(t+3)) b_t b_(t+3))/(k+1) ].   (6)

Indeed adjacent low-root pairs contribute k, adjacent leaf pairs k+2, and distance-(k-1) root/leaf pairs contribute k iff the root is low, while leaf/leaf pairs contribute k+1 iff at least one is low. There are no other entries of C. Each unordered offset-one or offset-three pair appears exactly once in the displayed sums. This proves (6) after scaling. It provides a direct reduced matrix test on a space of dimension (#paths with no unavailable position)+(#isolated leaves in the word), instead of N. Its coefficients are integer after multiplying by k(k+1)^2. The number of negative/positive/zero eigenvalues can be calculated exactly on this smaller matrix as well.

As a useful closed-form family, one leaf on an odd cycle is nonsingular iff g=5 (g=3 already singular). With one leaf at t=0 and g>=5, the root block is kA(C_g) (the two high roots at +/-1 are not adjacent). The leaf column is b=A(C_g)x for x=e_0+k(e_2+e_-2). The Schur scalar is -x^T A(C_g)x/k; it vanishes for g>=7 since the support {0,2,-2} is independent, and equals -2k for g=5.

## 5. Exact checks, scope and next work

The proofs are analytic, with finite regression checks only. For every binary height word on even cycles g=4,6,8,10,12 (5,456 words), the path rule agreed with exact integer Bareiss determinant testing. For g=4,6,8,10 it also agreed with exact rational symmetric-congruence inertia (1,360 words). For all words on odd cycles g=5,7,9,11 (2,720 words), recurrence (5) gave exactly the direct Bareiss determinant, and reduced form (6) gave the same zero/nonzero answer; the largest observed transfer state counts were 24,54,63,92 respectively. Nonsingular counts by g=3,...,12 are 2,12,7,28,2,80,29,224,112,636. The attached dependency-free script reproduces the checks (including optional exact inertia and reduced-form computation).

This completes the invertibility gap left by Theorem 5.2(b) in algorithmic necessary-and-sufficient form for odd cycles, and in purely combinatorial closed form for even cycles. The odd rule is not claimed to be a simple pattern enumeration; simplifying (6) to a word-only parity criterion and determining closed counting sequences are worthwhile further problems. Independent review and comprehensive priority assessment are pending. No original-problem verified-count increment: source Problem 1.1 asks about irreducibility, and its general 2-connected case remains open.
