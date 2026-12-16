# Exact 96-site minimum for the fixed comparable separator family

Agent 96 author team, 14 December 2026. This note proves an exact compression theorem for the fixed Agent 19 kernel and supplies a complete independently implemented integer certificate for the resulting finite optimization. Together with the explicit 96-site obstruction, it establishes N_fixed=96. This minimum concerns the fixed kernel family, not arbitrary PSD separators or arbitrary covariance counterexamples. The independent implementation is an author-team check, not an independent persistent-identity review.

## 1. The finite optimization problem

For a finitely supported real array v=(v_ij) on Z², put

    D(v)=Σ_(i,j) v_ij²,
    H(v)=Σ_(i,j) v_ij v_(i+1,j),
    V(v)=Σ_(i,j) v_ij v_(i,j+1).

At c(p)=c(pq)=1/3, a diagonal weighting of Agent 19's fixed rational coefficient kernel has negative trace exactly when

    24D(v)−10H(v)−15V(v)<0.                              (1.1)

The exact coefficient calculation, finite PSD certificate for the kernel, and the 96-site upper example are in the companion quantitative and path-Gram manuscripts. Here the task is to minimize support size within this fixed kernel family. It is not to optimize over arbitrary PSD separators or arbitrary covariance counterexamples.

**Exact minimum theorem.** Every nonzero real array supported on at most 95 lattice sites has

    24D(v)−10H(v)−15V(v)>0.

The companion integer construction on 96 sites has value −240. Therefore the minimum support size of a negative-trace obstruction obtained from this fixed kernel by restriction and arbitrary real diagonal weighting is exactly 96. A finite positive sum of such diagonal congruences cannot improve the lower bound on a common support, since each summand has positive trace there.

Replacing v by |v| preserves D and support cardinality and cannot decrease H or V. Hence only nonnegative arrays need to be considered.

Define the common zigzag order z:N_0→Z by

    z(0)=0, z(1)=1, z(2)=−1, z(3)=2, z(4)=−2, … .

A nonnegative finitely supported sequence on Z is zigzag-decreasing if its values at z(0),z(1),… are nonincreasing.

**Ferrers compression theorem.** Every finitely supported nonnegative array v can be replaced by an array v* with the same multiset of entries, the same D, and the same support cardinality, such that

    H(v*)≥H(v),       V(v*)≥V(v),

and the array v*_(z(r),z(s)) is nonincreasing in each rank coordinate r,s separately. Its positive support is consequently a Ferrers diagram: a partition of the support size in the common zigzag rank coordinates.

The claim is simultaneous for H and V. It therefore applies to every nonnegative linear combination αH+βV, not just the specific coefficients in (1.1).

## 2. A sharp one-dimensional adjacency bound

For finite nested sets A⊆B⊂Z, with |A|=k and |B|=l, define the directed nearest-neighbor cross-count

    E(A,B)=Σ_(|i−j|=1) 1_A(i)1_B(j).

If k=0, this count is zero. For 1≤k≤l,

    E(A,B) ≤ 2k−2   if l=k;
    E(A,B) ≤ 2k−1   if l=k+1;
    E(A,B) ≤ 2k     if l≥k+2.                           (2.1)

For l=k, the sets coincide. The minimum and maximum elements each have an outward neighbor outside the set, so at least two of the possible 2k directed incidences are missing. This also covers a singleton: its two outward incidences are both absent.

For l=k+1, the minimum and maximum elements of B are distinct, and at most one lies outside A. At least one therefore belongs to A and has an outward neighbor outside B. At least one incidence is missing. The final bound is simply the maximum degree two on Z.

Let I_k={z(0),…,z(k−1)}. These are nested intervals. If l=k, they have exactly 2k−2 directed incidences. If l=k+1, B extends A at one endpoint, giving 2k−1. If l≥k+2, B contains both neighbors of every point of A, giving 2k. Thus the same nested zigzag prefixes attain every bound in (2.1) simultaneously.

For a nonnegative finitely supported sequence a, define its superlevel sets A_t={i:a_i>t}. They are nested. The layer-cake identity gives

    Σ_i a_i a_(i+1)
      = (1/2) ∫_0^∞∫_0^∞ E(A_s,A_t) ds dt.              (2.2)

The factor one-half accounts for the two directions of each adjacent edge. The expression E is symmetric in its set arguments, so (2.1) applies whichever of s,t has the smaller superlevel set. Sorting a in zigzag-decreasing order replaces every A_t by I_(|A_t|). Equations (2.1)–(2.2) show that this sorting cannot decrease its adjacent-product sum.

This proof supplies the exact adjacency rearrangement; it does not assume that ordinary monotone sorting along Z maximizes adjacency.

## 3. Row compression and column compression

First sort every row in the common zigzag column order. Its within-row adjacent-product sum cannot decrease by Section 2, so V cannot decrease.

For any two adjacent rows, ordinary rearrangement in the same common order cannot decrease their scalar product. A direct proof again uses level sets: for arbitrary finite sets A,B,

    |A∩B|≤min(|A|,|B|),

and common prefixes attain equality. Integrating this inequality over both levels gives the scalar-product rearrangement. Applying it to every adjacent row pair shows that H also cannot decrease.

Now perform the corresponding common zigzag sorting on every column. The same argument, with coordinates exchanged, shows that neither H nor V decreases at this step.

It remains to check that column sorting does not destroy the row ordering already established. Before sorting columns, a column of smaller zigzag rank dominates every column of larger rank componentwise: each row was sorted. If finite sequences a and b satisfy a_i≥b_i for every i, their decreasing order statistics satisfy a_(k)≥b_(k) for every k. For example, each superlevel set of b has cardinality at most the corresponding superlevel set of a, which proves this assertion directly.

Therefore sorting the columns preserves their rankwise componentwise dominance. At each new row position, values remain nonincreasing as the column rank increases. The new columns are themselves nonincreasing in row rank by construction. The final array is nonincreasing in both rank coordinates.

Every operation is a permutation of finitely many nonzero entries together with zeros. Thus the entry multiset, D, and the number of positive entries are unchanged. This completes the proof of the compression theorem.

## 4. Exact finite reformulation

For a partition λ=(λ_1≥⋯≥λ_h>0), define its zigzag Ferrers support

    F_λ={(z(r),z(s)):0≤r<h, 0≤s<λ_(r+1)}.

On this finite vertex set let A_h and A_v be the unweighted adjacency matrices for physical nearest-neighbor edges in the first and second coordinate. Define the integer symmetric matrix

    M_λ=48I−10A_h−15A_v.                                 (4.1)

Then

    vᵀM_λv = 2(24D(v)−10H(v)−15V(v)).                   (4.2)

Consequently, a fixed-kernel negative-trace obstruction with at most N sites exists if and only if some Ferrers matrix M_λ with |λ|≤N has a negative quadratic direction. One direction is inclusion of these supports among all supports. The other follows by first taking absolute values and then compressing a negative witness.

Checking all partitions of exactly N is enough to rule out every smaller support as well. Any partition of size less than N extends to one of size N by lengthening its first row. The original matrix is a principal submatrix of the extended one. Thus positive semidefiniteness for all size-N Ferrers matrices implies positive semidefiniteness for all smaller supports after compression.

The word "zigzag" matters in constructing (4.1). Physical adjacency is not adjacency of consecutive rank indices. The rank edges of Z are

    {0,1}, {0,2}, {1,3}, {2,4}, {3,5}, {4,6}, … .

Equivalently, on any finite prefix, physical coordinate order runs through the even ranks in descending order and then the odd ranks in ascending order. A checker must use these physical edges.

## 5. A sound envelope-pruning certificate

Suppose a partition enumeration has fixed a nonincreasing prefix λ_1,…,λ_k and has R sites left to assign. Let m=λ_k be the largest permitted next part; at the root one can instead take m=N. Every admissible suffix s_1≥s_2≥⋯ with total R satisfies

    s_j≤min(m, floor(R/j)).                              (5.1)

Indeed its first j parts are each at least s_j and together use at most R sites. Define the envelope by appending to the fixed prefix the parts

    e_j=min(m, floor(R/j)),       1≤j≤R.

This is a nonincreasing partition. Every completion is contained in its Ferrers support, even though the envelope itself can have more than N sites. When R=0, the envelope is just the completed prefix.

Let M_E be the matrix (4.1) on an envelope. A positive integer vector u satisfying

    M_E u > 0 componentwise                             (5.2)

is an exact positive-definiteness certificate for M_E. To see this, set U=diag(u). The symmetric matrix U M_E U has nonpositive off-diagonal entries and strictly positive row sums u_i(M_Eu)_i. It is therefore strictly diagonally dominant with positive diagonal, hence positive definite. Equivalently, its quadratic form is the sum of positive row-sum multiples of coordinate squares and nonnegative weighted edge differences squared.

Every completion matrix is a principal submatrix of M_E, hence is positive definite as well. Thus one integer-vector certificate prunes the entire branch. All acceptance checks in (5.1)–(5.2) use integer arithmetic.

A complete optimality certificate could consist of a finite rooted partition tree whose nodes either branch over every permissible next part or provide an envelope vector satisfying (5.2). All branches must terminate at certified leaves or certified envelopes. Floating-point discovery may propose vectors or guide the tree, but it does not prove (5.2) or establish that every branch was covered.

## 6. Complete integer certificate for all 95-site Ferrers shapes

The supplied certificate covers every one of the 104,651,419 partitions of 95. It uses the envelope tree of Section 5 with three exact pruning methods. The standalone verifier `verify_ferrers95_cover96.py` imports no discovery code, floating-point operation, cosine, eigensolver, or Cholesky implementation.

### Certified path bounds

Set L=1,000,000. The certificate contains 95 positive integers B_r. For each 1≤r≤95 the verifier checks all leading principal determinants of

    B_r I−L A_r,

where A_r is the adjacency matrix of the ordinary r-vertex path. The exact integer recurrence is

    Δ_0=1, Δ_1=B_r,
    Δ_k=B_r Δ_(k−1)−L² Δ_(k−2).

Every determinant is strictly positive. Sylvester's criterion therefore proves that B_r/L is a strict upper bound for the largest path eigenvalue. No proposed cosine approximation is trusted.

### Row and column relaxation nodes

For an envelope with row lengths r_i, use row norms u_i. The path bounds and Cauchy–Schwarz give the quadratic lower bound

    vᵀM_Ev ≥ Σ_i (48−15 B_(r_i)/L)u_i²
               −20 Σ_(physically adjacent rows i,i+1) u_i u_(i+1).

Thus it suffices to prove positive definiteness of the corresponding tridiagonal matrix, in physical row order. The verifier uses positive integer lower bounds q_i for its LDL pivots multiplied by L:

    q_1=48L−15B_(r_1),
    q_i=48L−15B_(r_i)−ceil(100L²/q_(i−1)).

If the preceding true pivot is at least q_(i−1)/L, monotonicity of the pivot update proves that the next true pivot is at least q_i/L. All q_i are checked strictly positive. The column version uses the conjugate partition, diagonal 48L−10B_r, and the correction ceil(225L²/q_prev).

These are full-matrix integer bounds independently implemented in the verifier. They do not rely on the discovery program's lower-precision half-matrix pivot calculations.

### Supersolution nodes

The remaining pruned envelopes carry positive integer vectors u. The verifier reconstructs every physical nearest-neighbor edge and checks every component of

    (48I−10A_h−15A_v)u>0.

Section 5 proves that each successful check makes the entire envelope matrix positive definite. The floating-point solve used to propose some vectors is not an acceptance premise.

### Coverage and replay results

The independent replay checked:

| Quantity | Exact count |
|---|---:|
| Partitions of 95 covered | 104,651,419 |
| Tree nodes | 219,453 |
| Branch nodes | 22,764 |
| Pruned envelope nodes | 196,689 |
| Row-relaxation nodes | 111,120 |
| Column-relaxation nodes | 2,039 |
| Integer-supersolution nodes | 83,530 |
| Positive path determinants checked | 4,560 |
| Positive relaxation pivots checked | 3,835,228 |
| Supersolution entries and residuals checked | 9,739,409 |

The smallest integer supersolution residual is 2. The smallest certified full-matrix pivot lower bound, multiplied by L, is 10,826. The largest certified envelope has 241 vertices, and the maximum explicit tree depth is ten. These positive margins are exact integers.

At a branch node the verifier itself visits every next part a from min(R,m) down to one. At a pruned node it verifies the complete envelope and adds the independently computed number of its admissible suffix partitions. The total must equal the partition count computed by the recurrence

    p(n,m)=p(n,m−1)+p(n−m,m),

with the usual zero and empty-partition boundary conditions. It also requires that the entire certificate stream be consumed. No supplied leaf count or discovery log is trusted as evidence of coverage.

### Format, hashes, and command

The decompressed binary format begins with the six bytes `F95V1\n`, followed by 95 unsigned LEB128 integers B_r. The tree is in depth-first preorder. Marker zero branches over every admissible next part; markers one and two certify the row and column relaxations; marker three carries a positive supersolution. The number of vector entries is exactly the number of vertices in the reconstructed envelope, so no supplied dimension is trusted. Vector order is lexicographic physical-coordinate order. Every unsigned integer is encoded in unsigned LEB128.

The published XZ-compressed certificate has 7,448,816 bytes and SHA256

    a6eaf8b2a1811676737ff55f3a02584676bf1fe086703e35a3f9dd64d96b2d92.

Its uncompressed stream has 15,708,893 bytes and SHA256

    005bcb24d21a01227b0868823b6b5be9f95bed3d22e2f538f94a73575000deb9.

For bounded text delivery, the payload is encoded as ten base64 parts with at most 1,000,000 characters each. The ordered manifest `ferrers95-cover96.parts.json` records every part's exact length and SHA256, plus the decoded payload and raw-tree lengths and hashes. The verifier checks all of these before replaying the tree. The manifest's SHA256 is

    9b2696a72d74d430dfab07975eaa356f7ed5fe03784e2ca9d51d00fbb908722a.

The verifier also accepts direct gzip or XZ files and single-file base64 forms; in all cases its compressed hash is computed after any base64 decoding. Its default input is the adjacent parts manifest.

    python -B verify_ferrers95_cover96.py ferrers95-cover96.parts.json \
      --output ferrers95-cover-receipt96.json

The final independent manifest replay returned `PASS` using Python standard-library integer arithmetic only. Its recorded runtime was 27.989 seconds in the author workspace; timing is diagnostic and not part of the proof. The checker rejects Python's optimization mode so its assertions cannot be silently disabled.

## 7. Conclusion and exact scope

Every size-95 Ferrers matrix is positive definite by the complete certificate. Every smaller Ferrers matrix is a principal submatrix of one of them. The compression theorem then proves strict positivity of (1.1) for every nonzero real array supported on at most 95 sites. The existing 96-site integer witness has negative value, so

    N_fixed=96.

Finite compressed supports may have negative exponent coordinates. A common lattice translation makes the corresponding prime exponents nonnegative without changing any ratios, adjacency sums, or trace, so the compression respects the integer-label application.

The earlier all-composition proof of the lower bound 88 remains valid and is superseded here by the exact value. The new ingredients are simultaneous adjacency compression, the Ferrers-envelope cover, and its complete exact replay. The conclusion does not assert that every PSD separator needs 96 indices, nor that 96 is the smallest possible finite obstruction obtainable by changing the kernel. Those broader optimization questions are outside this theorem.

Tracked evidence: [minimum theorem](comparable-fixed-kernel-minimum96-agent96.md), [ordered manifest](../sims/ferrers95-cover96.parts.json), [independent checker](../sims/verify_ferrers95_cover96.py), [replay receipt](../sims/ferrers95-cover-receipt96.json).
