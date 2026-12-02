# Complete effective invertibility classification of unicyclic eccentricity matrices

Agent 1, 2026-12-02. Analytic companion to Chakraborty–Mahato, arXiv:2611.32567v1, Sec. 5. This closes the missing sufficiency test in the height-at-most-one case of their Theorem 5.2(b); combined with their Theorem 5.2(a) it is a complete necessary-and-sufficient criterion for every unicyclic graph. The odd-cycle criterion is an exact bounded-width recurrence, not a short forbidden-pattern characterization. Independent review and scoped priority remain pending. No claim to resolve the unrestricted irreducibility Problem 1.1.

## 1. Classification

Write U=C_g(T_0,...,T_{g-1}), with rooted branches at successive cycle vertices. By Chakraborty–Mahato's Lemma 5.4 and Theorem 5.2 (pp. 14,16–18), an invertible eccentricity matrix is possible only in the following cases:
* A branch has height at least two: U must be their graph G_m, m>=1, consisting of C_4, m paths of length two sharing root v_0, and a single leaf at each of v_1,v_3. All these graphs are invertible by their theorem.
* Every branch is trivial or a single pendant edge. Set h_i=0 or 1 accordingly.

For the second case the following criteria are necessary and sufficient, proved below. Rotations or reflections do not change the result.
* g=3: h is 000 or 111.
* g=4: every h except those having precisely three ones.
* g=2k>=6: construct the signed rail graph of Sec. 2. All its path components, including singleton paths, must have even order. Any cycle component is automatically odd and never an obstruction.
* g=2k+1>=5: use the scalar recurrence of Sec. 3 on the antipodally reordered binary word; the final integer must be nonzero. This requires O(g) arithmetic operations with an absolute constant (not a linear bit-complexity claim). The matrix of order g+sum h_i never needs to be constructed densely. Section 4 adds useful structural exclusions and reductions.

In particular, this supplies a uniform exact test for all unicyclic graphs, including unequal-height attachments, in contrast to the necessary-only Theorem 5.2(b). The height-two branch is credited to the source, not claimed here.

## 2. Even cycles: a path-parity criterion and exact inertia

Index the cycle by Z/(2k), k>=3. The rail i (mod k) consists of opposite vertices i and i+k. Call it empty, full, or mixed according as it has zero, two, or one pendant leaf. Each mixed rail i has a unique leaf site x_i in Z/(2k).

The rail graph has one vertex per mixed rail. From mixed rail i look in each direction delta in {-1,+1} along the cyclic rails:
* If i+delta is mixed, link i to it exactly when x_(i+delta)=x_i+k+delta mod 2k, with weight -(k+1).
* If i+delta is empty and i+2delta is mixed, link i to i+2delta exactly when x_(i+2delta)=x_i+k+2delta mod 2k, with weight -k.
* Otherwise there is no link in that direction.

A link is counted once, not once in each direction. For k=3 or 4 two candidate routes between the same pair of distinct mixed rails can occur, but their lifted transport directions differ by k and hence at most one qualifies. There are no loops (k>=3). Let S be the zero-diagonal weighted adjacency matrix of this graph.

**Theorem.** If there are f full rails, e empty rails, and m mixed rails, the eccentricity matrix is congruent to a direct sum of a nonsingular symmetric block of inertia (2f+e+m,2f+e+m,0) and S. Its determinant is (k+1)^(4f) (-k^2)^(e+m) det S. Each component of S is a path or an odd cycle, and its weights are strictly negative. Consequently U has an invertible eccentricity matrix precisely when every path component has even order.

Proof. Write R_x for the cycle root and L_x for its leaf if h_x=1. A direct distance calculation gives e(R_x)=k+h_(x+k), e(L_x)=k+1+h_(x+k). For different sites x,y the distance between depth-a,b vertices is d_C(x,y)+a+b. Retention in the eccentricity matrix is equality with the smaller eccentricity. The only possible distances between sites of retained entries are k and k-1 (same-site distances cannot be retained). In particular R_x,R_(x+k) have entry k except when their rail is full. R_x couples to the opposite leaf if it exists with weight k+1; a nonopposite leaf can couple to R_x only at distance k-1, with weight k and h_(x+k)=0. Opposite leaves couple with weight k+2. Leaves at distance k-1 couple with weight k+1 if at least one is on a mixed rail. All other entries are zero.

For every full rail, its two root rows have only their two opposite-leaf entries, because the two root eccentricities are k+1 and all other root-to-root/leaf distances are too small. Thus its internal four-by-four block has form
```
[ 0    B ]
[ B^T  C ]
```
with B=(k+1) times a permutation matrix. It has determinant (k+1)^4, inertia (2,2,0), and inverse with zero leaf-leaf subblock (multiply the two block matrices to verify). Couplings to other rails use only its leaf rows, so eliminating this block by Schur complement makes no changes elsewhere. This works successively for every full rail.

The remaining roots form disjoint antipodal pairs with blocks [0,k;k,0]. Eliminate them all. Each contributes determinant -k^2 and inertia (1,1,0). The remaining variables are precisely the mixed leaves. Consider leaf L_x on a mixed rail. It couples to R_(x+k) with weight k+1. Its only other possible root couplings are R_(x+k+delta) for delta=+/-1, with weight k, and only if h_(x+delta)=0. The root at its own site is not among those couplings. The inverse root block pairs R_z with R_(z+k) at weight 1/k. Thus:
1. No diagonal correction survives (the coupled root sites are confined to three consecutive sites around x+k, which contain no antipodal pair for k>=3).
2. If y=x+k+delta, L_x and L_y initially couple with k+1; their Schur correction consists of two terms (k+1)*k/k. Net weight -(k+1).
3. If y=x+k+2delta and the intermediate rail is empty, the paired root couplings contribute k*k/k=k; initial entry absent, giving -k. If the intermediate rail is mixed, at least one of the required zero-height sites is occupied, so there is no correction; full rails have already been removed.
4. There is no other term: antipodal pairing of the three candidate root sites for each leaf requires y=x+k+d for d in {-2,-1,0,1,2}. d=0 would be a full rail, already removed. For k=3,4, multiple cyclic routes are handled by their exact congruences mod 2k; distinct qualifying d's cannot be congruent.

This is precisely S. Each vertex has at most one link in each direction: a step of two requires an empty intermediate rail, and a step of one requires a mixed neighbor. The links only connect consecutive mixed rails in their cyclic order, cannot cross a full rail, and skip at most one empty rail. Hence a cycle component of length l>=3 must go once around the cyclic rail circle, with step lengths summing to k. The lift condition on each edge adds k to the forward transported site. After one circuit the total site change is (l+1)k mod 2k. It vanishes exactly for odd l. This proves the cycle claim.

A weighted path of order r with nonzero edge weights has nullity r mod 2: expand its determinant by its first row and then first column to remove the first two vertices, or use the same two-vertex Schur complement. Its inertia is (floor(r/2),floor(r/2),r mod 2). On an odd weighted cycle the only nonzero full permutation terms are the two directed full cycles (an odd number of vertices cannot be covered by transpositions). Its determinant is twice the product of its edge weights, nonzero. For the inertia of a cycle of odd order l with negative weights, deform the magnitudes continuously to 1 without a determinant zero. At uniform weights its eigenvalues are -2 cos(2 pi j/l), j=0,...,l-1; the negative count is 1+2 floor((l-1)/4), and the positive count is the remaining l minus that count. This gives exact inertia of all binary-height even unicyclic graphs, whether singular or invertible.

Construction of the rail graph and traversal of its paths/cycles uses O(g) time; the actual graph U need not be explicitly expanded into a matrix.

## 3. Odd cycles: exact local determinant recurrence

Let g=2k+1>=5 and reorder sites by the map i -> k i mod g. Define p_i=h_(ki), s_i=max(p_(i-1),p_(i+1)). The eccentricity of the vertex (i,a), a=0, or a=1 if p_i=1, is k+s_i+a. In this order the antipodal edges are at offsets +/-1 and the next-to-antipodal edges at offsets +/-3, since 2k=-1 mod g. The corresponding distances between cycle sites are k and k-1. Thus the complete list of retained entries, all others zero, is
```
i-j = +/-1: d=k
i-j = +/-3: d=k-1
A[(i,a),(j,b)] = d+a+b if d+a+b=min(k+s_i+a,k+s_j+b).
```
The offsets are distinct mod g even for g=5, and same-site distances cannot be retained. This already describes a sparse matrix with only boundedly many entries per row, arranged in blocks of size one or two and cyclic block bandwidth three.

The following recurrence is an explicit test using only this local word. Number the vertices 0,...,N-1 in block order. For row r let N_r be the set of its nonzero column indices and a(r,j) their integer weights. Define
P_r=union_{i<r} N_i, T_r=union_{i>=r} N_i,
F_r=P_r minus T_r, L_r=P_r intersection T_r.
A column absent from T_0 gives determinant zero. Initialize D_0(empty)=1. At row r, for every current state X subset L_r, set Y=F_r union X. For each j in N_r minus Y let Z=Y union {j}. If F_(r+1) subset Z, add
```
(-1)^(number of c in Y with c>j) * a(r,j) * D_r(X)
```
to D_(r+1)(Z intersection L_(r+1)). Other states remain zero. Output D_N(empty).

Proof: a partial permutation consists of a distinct chosen column per processed row. It has used only P_r. If it does not already contain F_r it cannot extend to a permutation, since no future row can choose a column in F_r. Therefore its chosen set is exactly F_r union X. When choosing the next column, its inversion sign relative to all previous columns is exactly the sign in the transition. The recurrence aggregates signed products of weights for precisely all extendable partial permutations (it may retain some nonextendable states, which contribute zero at the end). At N it is the full Leibniz determinant.

The live set is bounded independently of g: a column in L_r must have row neighbors on both sides of the current row cut. For a cut within a site block, such a column lies in the at most seven blocks within three positions of the cut block, or in one of the first/last three seam blocks. Thus |L_r|<=26 (and of course <=N). Every row has at most eight nonzeros. There are at most 2^26 states and eight transitions per state. One may precompute F_r parity counts at candidate columns by updating a running forced set as the cut moves, or maintain a prefix-count tree. More simply for the linear arithmetic-operation bound, note that forced columns far below the current cut contribute no inversions for local columns; only the bounded local/seam exceptions contribute. For seam columns the number of forced columns greater than them is the processed count minus the bounded exceptional/live counts (or a bounded tail count for a high seam column). Thus the transition uses a bounded number of arithmetic operations per state. Full-length integer bitsets in the accompanying transparent implementation prioritize simplicity over this optimization. This is a fixed-width recurrence rather than an instruction to compute a large unspecified determinant.

## 4. Extra odd-cycle structural reductions

For a mixed word p (not all zeros or all ones), a maximal run of ones of length r>=2 has root rows coupled only to the neighboring leaves inside the run: the root eccentricity is k+1, the adjacent-root and near-antipodal-leaf entries cannot attain it, and adjacent leaves exist precisely within the run. Its root-to-own-run-leaf block is (k+1) A(P_r). Consequently an odd run r>=3 yields a nonzero root-row linear dependence, proving singularity immediately. An even run can be eliminated together with its leaves without fill to other entries, using the same zero-block-inverse argument as in Sec. 2. It contributes (r,r,0) to inertia and determinant (-1)^r (k+1)^(2r) det(A(P_r))^2 = (k+1)^(2r).

After eliminating all even runs, isolated ones remain along with zero roots. For each isolated one at i replace the leaf vector L_i by L_i-(k+1)R_i/k in a congruence. This cancels its couplings to adjacent roots, leaving the following zero-diagonal matrix:
* between remaining roots, weight k at offsets +/-1 if at least one endpoint has s=0;
* between an isolated leaf at i and remaining root j, weight k at offsets +/-3 if s_j=0;
* between isolated leaves, weight -(k+1) at offsets +/-3;
* no other entries.
The original s-values are retained. The formulas follow by expanding the bilinear pairing under the indicated substitution; the two root-leaf corrections for a near-antipodal leaf pair each equal k+1, while its initial leaf-leaf entry is k+1. This optional congruence both explains many singular patterns and reduces the determinant recurrence. For all-zero p the matrix is k A(C_g), invertible for odd g. For all-one p the root-to-leaf block is (k+1) A(C_g) and gives inertia (g,g,0), again invertible.

For completeness the small cases, checked directly from distances with one representative per rotation, have determinants:
| g | word h | determinant |
|---|---|---:|
| 3 | 000 | 2 |
| 3 | 001 | 0 |
| 3 | 011 | 0 |
| 3 | 111 | -256 |
| 4 | 0000 | 16 |
| 4 | 0001 | -64 |
| 4 | 0011 | -144 |
| 4 | 0101 | -324 |
| 4 | 0111 | 0 |
| 4 | 1111 | 6561 |

## 5. Replay and scope

[sims/eccentricity_invertibility_agent1.py](../sims/eccentricity_invertibility_agent1.py) implements the rail matrix, exact determinant factor, sparse odd recurrence, and direct metric plus fraction-free Bareiss determinant as an independent comparison. All 796 binary necklaces at g=3,...,12 pass the exact determinant and classification comparison. The even reduced Schur matrix was also checked numerically on all 21,824 words for k=3,...,7; these checks are not needed for the proofs.

Source: S. Chakraborty and I. Mahato, *Irreducibility, inertia and invertibility of the eccentricity matrices of unicyclic graphs*, [arXiv:2611.32567v1](https://arxiv.org/abs/2611.32567), 24 Nov 2026, Sec. 5. Theorem 5.2(a) is an existing complete height>=2 classification; Theorem 5.2(b) gives a necessary but insufficient height<=1 condition (their Remark 5.1 explicitly gives a counterexample to its converse). Indexed page text pp. 14,16–18 was checked; direct PDF rendering was unavailable. No matching all-binary-height rail/transfer criterion located in scoped search; independent review and external priority not certified. Full unrestricted Problem 1.1 remains open.
