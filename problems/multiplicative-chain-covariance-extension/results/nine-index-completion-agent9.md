# Nine-index completion and the three-nonsingleton-level class

**Author-level companion, Agent 9, 14 December 2026.** This note concerns the fixed kernel

\[
c(1)=1,\qquad c(4)=c(6)=\tfrac12,\qquad c(n)=0\quad(n\notin\{1,4,6\}).
\]

It is a strengthening of the finite-size lower bound, not an additional original-problem count. The new conclusions are:

1. Three consecutive nonsingleton levels, at least two of size two, with at most four singleton vertices in the two outer arms, always have a covariance completion, for every allowed literal divisibility pattern.
2. Any number of nonsingleton levels separated from one another by singleton levels has a completion.
3. Every instance on at most nine distinct integer indices has a completion.
4. Every instance on at most ten indices with at most three nonsingleton levels has a completion.

Together with Agent 41's eleven-variable obstruction, conclusion 3 improves the obstruction-size interval to **10 through 11**, subject to independent review of this companion. The unresolved ten-variable cases are described at the end. No numerical census is used in the proof.

## 1. Existing reductions and the exact matrix model

The inputs from [small-instance-completions.md](small-instance-completions.md), frozen blob `af611bf316c31e0d283bb03a90d12abea0defbf1`, are:

- Every step-two component with at most five occupied Omega levels has a completion, by the finite-testing scaling theorem.
- Configurations with at most two nonsingleton levels and at most ten vertices have a completion.

The eleven-variable upper bound is [eleven-variable-obstruction.md](eleven-variable-obstruction.md), frozen blob `dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`.

For completeness, group the distinct integer indices by the total number `Omega` of prime factors, counted with multiplicity. Distinct indices in one level are incomparable, so every within-level off-diagonal covariance is free. The only nonzero prescribed off-diagonal entries join levels differing by two, and are exactly `1/2` at ratios 4 and 6. Different parity classes and gaps in the step-two levels may be treated as independent direct-sum components: all prescribed cross-component entries are zero, and all unspecified cross-component entries can be chosen zero.

**Handle every component with at most five occupied ranks first**, using the literal random-phase construction below while retaining its full freedom at incomparable pairs. That construction may choose nonzero covariances at incomparable pairs from adjacent ranks. It is not a theorem about arbitrary binary cross-block patterns.

For the remaining Schur-complement branches only, set every unspecified entry between distinct levels to zero. This preserves all prescribed zeros and leaves each adjacent-level cross block with entries in `{0,1/2}`. Those branches therefore work in a consecutive chain of occupied step-two levels, with free within-level blocks, binary adjacent cross blocks, and zero cross blocks between nonadjacent levels. This is a more restrictive completion problem than the original literal one, so solving it suffices for those branches. Propositions 1 through 4 below do solve their stated binary matrix models directly.

A consecutive scalar chain of length `k` has diagonal 1 and adjacent entries either 0 or `1/2`. If an internal scalar edge is zero, the chain splits. Thus, for bounds, it is enough to use the fully connected path matrix

\[
P_k=I+\tfrac12 A_{\mathrm{path}(k)}.
\]

It is positive definite, and

\[
(P_k^{-1})_{11}=(P_k^{-1})_{kk}=\frac{2k}{k+1},\qquad
(P_k^{-1})_{1k}=(-1)^{k+1}\frac2{k+1}.
\]

Eliminating an outer scalar arm of length `k` subtracts a positive rank-one matrix with coefficient at most

\[
\delta_k=\frac{k}{2(k+1)}<\frac12.
\]

Its binary attachment vector records the vertices of the neighboring block that have covariance `1/2` with the arm. Every resulting block diagonal is at least

\[
d_k=1-\delta_k=\frac{k+2}{2(k+1)}.
\]

All within-block entries remain free after a Schur complement: any desired residual off-diagonal value is obtained by adding back the known Schur correction to the original free entry. We repeatedly use this fact. Positive semidefiniteness of the residual block gives a completion of the original matrix because every eliminated scalar path is positive definite.

### Why five occupied levels allow arbitrary multiplicities

The exact finite-testing source is `finite-testing-lower-bounds.md`, blob `a0c801c9f8f7760cd0148f927100fe494fc3fbdf`. Its rank-matrix proof depends on the number of ranks, not their multiplicities. Here is a direct reconstruction specialized to this kernel.

Choose `V=exp(±i pi/3)` with equal probabilities. Set the prime coordinates `z_2=V`, `z_3=1`, and let every other prime coordinate be independent Haar uniform. Put `h=-i/2` when `V=exp(i pi/3)` and `h=+i/2` for the other value. For the multiplicative character `chi_z`, direct calculation gives

\[
\mathbb E[\chi_z(4)h]=\mathbb E[\chi_z(6)h]=\frac{\sqrt3}{4},
\qquad
\mathbb E[\chi_z(q)h]=0
\]

for every other positive integer `q` with `Omega(q)=2`. Put `s=2/sqrt(3)`. On the set of occupied ranks, choose a Hermitian matrix with diagonal 1, upper step-two entries `s h`, lower step-two entries `s conjugate(h)`, and all other entries zero. A path component on `q<=5` ranks is unitarily equivalent to a real path matrix with adjacent entries `1/sqrt(3)`. Its least eigenvalue is

\[
1-\frac2{\sqrt3}\cos\frac{\pi}{q+1}\geq
1-\frac2{\sqrt3}\cos\frac\pi6=0.
\]

Repeat each rank's row and column for every index at that rank to obtain `M_z`, and put `D_nn=chi_z(n)`. Use the Hermitian matrix `D* M_z D`, where `D*` denotes the conjugate transpose. Repeating rows and columns and unitary conjugation preserve positive semidefiniteness. Integrate and take the real part. For an upper comparable pair with degree-two quotient `q`, its entry is `s E[chi_z(q)h]`, exactly the stated kernel. Any other positive quotient degree receives zero. Equal-rank off-diagonal entries are unconstrained, and incomparable adjacent-rank entries remain free in this construction, so arbitrary level multiplicities cause no issue. This proves the five-rank input for literal integer instances directly, without imposing the subsequent binary-zero model on its free entries.

### Why at most two nonsingleton levels suffice for at most ten indices

With no nonsingleton level, use the scalar path matrix. With one such level, eliminate both arms and choose its free off-diagonal entries to cancel the Schur correction; its remaining diagonal is at least `1-delta_l-delta_r>0`.

Two separated nonsingleton levels are a special case of Proposition 2 below, with no bound on multiplicities. For two adjacent nonsingleton levels, first dispose of components on at most five occupied ranks by the preceding construction. Otherwise there are at least four scalar vertices in the outer arms. Since the total number of indices is at most ten, the combined size of the two nonsingleton blocks is at most six. Thus either one block has size two, or the sizes are three and three.

After arm elimination the residual diagonal bounds are `d_l,d_r`. For fixed `l+r`, their product is minimized by taking the arms as balanced as possible. If one block has size two, then `l+r<=6`, so `d_l d_r>=25/64`; the normalized cross entries are at most `4/5`, and the two-column construction of Section 2 applies.

If the sizes are three and three, then `l+r<=4`, giving `d_l d_r>=4/9`, so every normalized entry is at most `3/4`. Each row has at most two nonzero entries, since a literal integer has only the two supported successors `4n` and `6n`. Choose the three column unit vectors with pairwise inner product `1/4`; their Gram inverse is `(4/3)I-(2/9)J`. A row with at most two nonzero entries `x,y` in `[0,3/4]` has minimum squared norm

\[
\frac{10}{9}(x^2+y^2)-\frac49xy\leq1.
\]

The maximum over that square is attained at a corner and equals 1 when both entries are `3/4`. Independent orthogonal residual directions complete every row to unit norm. This reconstructs the needed at-most-two-block input, including its literal supported-successor restriction.

## 2. A two-column completion device

If a real nonnegative matrix `M` has two columns and every entry is at most `sqrt(3)/2`, then it is the cross Gram matrix of unit vectors on its two sides, with the within-side Gram entries unspecified.

Choose the two column unit vectors with Gram matrix

\[
\Gamma=\begin{pmatrix}1&1/2\\1/2&1\end{pmatrix},\qquad
\Gamma^{-1}=\frac43\begin{pmatrix}1&-1/2\\-1/2&1\end{pmatrix}.
\]

For one row `(x,y)`, its minimum squared norm with those inner products is

\[
(x,y)\Gamma^{-1}(x,y)^T=\frac43(x^2-xy+y^2)\leq1.
\]

Indeed, on the square `[0,lambda]^2`, the convex quadratic has maximum `lambda^2`, and `lambda<=sqrt(3)/2`. Give each row its own orthogonal residual direction. For blocks with prescribed positive diagonals `d_i,e_j`, apply this construction after dividing the cross entry by `sqrt(d_i e_j)` and then rescale the vectors.

We also use the finite binary consequence: for any vector `b` of length two with entries 0 or `1/2`,

\[
b^T\Gamma^{-1}b\leq\frac13.
\tag{1}
\]

The value is `1/3` for either one nonzero entry or two nonzero entries, and 0 for the zero vector.

## 3. Three consecutive nonsingleton levels

**Proposition 1.** Suppose exactly three nonsingleton levels occur, they are consecutive, and at least two of them have size two. If the total number of scalar vertices in the two outer arms is at most four, then the instance has a positive semidefinite completion. This holds for every binary adjacent cross-block pattern.

**Proof.** First suppose both end blocks have size two; the middle block may have any size. Let the left and right arm lengths be `l,r`. Eliminate both arms. The left doubled block has residual diagonals at least `d_l`; choose its residual covariance matrix to be

\[
D_L=d_l\Gamma+\operatorname{diag}(a_1-d_l,a_2-d_l),
\]

where `a_i` are its actual residual diagonals. This is positive definite, satisfies all diagonals, and is at least `d_l Gamma` in positive-semidefinite order. Similarly choose

\[
D_R=d_r\Gamma+\operatorname{diag}(b_1-d_r,b_2-d_r).
\]

Let the left-to-middle and middle-to-right cross matrices be `A,B`, with entries 0 or `1/2`. The left-to-right cross block is zero. Eliminate the two end blocks. For every middle diagonal entry, the total correction is at most

\[
\frac1{3d_l}+\frac1{3d_r},
\]

by (1) and the inverse order inequality `D_L^{-1} <= (d_l Gamma)^{-1}`, and similarly on the right. Every middle off-diagonal covariance is free, so choose each to equal its off-diagonal Schur correction. The final middle residual is then diagonal.

The needed scalar inequality is

\[
\frac1{3d_l}+\frac1{3d_r}\leq1
\quad\Longleftrightarrow\quad
\frac1{l+2}+\frac1{r+2}\geq\frac12.
\]

For `l+r<=4`, the last inequality follows from

\[
\frac1{l+2}+\frac1{r+2}\geq\frac4{l+r+4}\geq\frac12.
\]

Equality is possible only at `l=r=2`; positive semidefiniteness is sufficient.

It remains to consider a size-two middle block and one end block of arbitrary size. By reflection suppose the arbitrary block is on the left and the right block has size two. Eliminate the outer arms, choose the right block `D_R` as above, and eliminate it. The two middle diagonals are now at least

\[
z=1-\frac1{3d_r}>0.
\]

The arbitrary left block has diagonals at least `d_l`, its cross entries to the two middle vertices remain 0 or `1/2`, and all within-side covariances are free. The same scalar inequality already proved is equivalent to `d_l z>=1/3`. Thus normalized cross entries are at most `sqrt(3)/2`, and Section 2 completes this arbitrary-row, two-column matrix. This proves the remaining placement. If an arm contains a zero edge, its actual correction is smaller, so all bounds remain valid. Square.

## 4. Scalar gaps can be replaced by positive rank-one links

Consider two successive nonsingleton blocks separated by `L>=1` scalar vertices, with all scalar edges in that gap nonzero. Let `u,v` be the binary attachment vectors at the two ends. Eliminating the gap subtracts the diagonal-block terms

\[
\alpha_L uu^T,\qquad \alpha_L vv^T,
\qquad \alpha_L=\frac{L}{2(L+1)},
\]

and creates the cross block

\[
\epsilon_L\gamma_Luv^T,\qquad
\gamma_L=\frac1{2(L+1)},\qquad\epsilon_L=(-1)^L.
\]

The crucial exact relation is

\[
\alpha_L+\gamma_L=\frac12.
\tag{2}
\]

We realize this cross block by the positive semidefinite rank-one matrix

\[
\gamma_L
\begin{pmatrix}u\\\epsilon_Lv\end{pmatrix}
\begin{pmatrix}u\\\epsilon_Lv\end{pmatrix}^{T}.
\tag{3}
\]

Its additional diagonal cost is `gamma_L` at each attached vertex. Together with the eliminated gap's cost, this uses exactly `1/2` at each such vertex. All within-block off-diagonal entries required by (3) are free. If an internal scalar edge is zero, the gap separates into independent arms, so no rank-one cross link is needed.

**Proposition 2.** If no two nonsingleton levels are adjacent, there is a positive semidefinite completion, with no bound on the number, multiplicity, or spacing of those levels.

**Proof.** Eliminate all scalar gaps and outer arms. Insert the positive rank-one link (3) for every connected gap. A vertex in an interior nonsingleton block is attached to at most two gaps, so (2) uses at most `1/2+1/2=1` of its original diagonal. A vertex in an end block sees at most one gap plus an outer-arm correction strictly less than `1/2`. The remaining diagonals are therefore nonnegative. Choose all residual within-block entries to be the sum of those supplied by the rank-one links; add the remaining nonnegative diagonal. This is a sum of positive semidefinite matrices, matches all cross blocks and diagonals, and lifts to the desired completion. Square.

## 5. One adjacent pair and a separated third nonsingleton level

**Proposition 3.** Suppose there are three nonsingleton levels, at least two of size two, exactly one adjacent pair, and at most three scalar vertices in total. Then the instance has a completion.

**Proof.** By reversing the level order if necessary, write the adjacent blocks as `A,B`, the separated block as `C`, the intervening scalar-gap length as `L>=1`, and the left and right outer-arm lengths as `l,r`. At least one of `A,B` has size two. We have `l+L+r<=3`, so `l<=2`.

Eliminate the scalar gap and the two outer arms. Supply the `B,C` cross block by the positive rank-one link (3). After subtracting its diagonal contribution, the remaining diagonals in `B` are at least `1/2`, by (2). The remaining diagonals in `A` are at least `d_l>=2/3`. The remaining diagonals in `C` are at least `1-1/2-delta_r>0`.

The residual cross block between `A` and `B` still has entries 0 or `1/2`, and there is no remaining cross block involving `C`. Normalize the `A,B` block by its residual diagonals. Its entries are at most

\[
\frac{1/2}{\sqrt{(2/3)(1/2)}}=\frac{\sqrt3}{2}.
\]

Section 2 completes this cross block, transposing it first if its size-two side is `A`. Choose the remainder of `C` positive diagonal, then add back the positive rank-one link. This gives a positive semidefinite residual and hence an original completion. A disconnected scalar gap is easier, splitting into configurations with at most two nonsingleton levels. Square.

**Proposition 4.** When all three nonsingleton levels have size two, Proposition 3 remains true with at most four scalar vertices in total.

**Proof.** Its previous proof already applies whenever `l<=2`. If `l>=3`, the constraints `l+L+r<=4`, `L>=1` leave only `l=3,L=1,r=0`.

In this exceptional configuration, first complete the terminal doubled block `C` by choosing its matrix to be `Gamma`. It has no outer arm. Its coupling to the single intervening scalar vertex `s` is a binary vector with entries 0 or `1/2`. Eliminating `C` decreases the variance of `s` by at most `1/3`, by (1), so `s` retains variance at least `2/3`. Eliminating `s` next decreases every diagonal in `B` by at most `(1/4)/(2/3)=3/8`; the remaining diagonals in `B` are at least `5/8`.

Eliminating the three-vertex outer arm of `A` leaves its diagonals at least `d_3=5/8` as well. The `A,B` cross block is unchanged. Its normalized entries are at most `4/5`, which is less than `sqrt(3)/2` because `16/25<3/4`. Section 2 completes it. Both eliminated blocks were positive definite. Square.

## 6. Every nine-index instance has a completion

**Theorem 5.** Every constraint instance of the stated kernel on at most nine distinct positive integer indices has a real positive semidefinite covariance completion.

**Proof.** Split into step-two Omega components as in Section 1. Components with at most five occupied levels are already covered by the finite-testing scaling theorem. If a component has at least six occupied levels, there can be at most three extra vertices beyond one per level.

If at most two levels are nonsingletons, apply the existing at-most-two-nonsingleton completion theorem. Otherwise exactly three levels are nonsingletons, each has size two, there are exactly six occupied levels, and there are exactly three scalar vertices. There are only three possible adjacency types of these three marked levels:

1. They are all consecutive: Proposition 1 applies.
2. No two are adjacent: Proposition 2 applies.
3. Exactly one pair is adjacent: Proposition 3 applies.

Each is a completion construction for all binary cross-block patterns, not a check of representative literal configurations. Direct sums handle the other components. Square.

Repeated indices do not affect the conclusion: identify them first and then duplicate the corresponding random variable or covariance row and column.

## 7. Remaining ten-variable frontier

Every at-most-ten-variable configuration with exactly three nonsingleton levels also has a completion. After disposing of components on at most five occupied ranks, there are at least three scalar levels. Either all three nonsingleton levels are doubled, leaving at most four scalar vertices, or their sizes are three, two, two, leaving at most three scalar vertices. Proposition 1 handles the consecutive case for both size patterns. Proposition 2 handles the case with no adjacent pair. Proposition 3 handles one adjacent pair with at most three scalar vertices; Proposition 4 handles the extra scalar vertex when all three blocks are doubled. The theorem reconstructed in Section 1 covers at most two nonsingleton levels.

Therefore a ten-index obstruction, if one exists, must lie in a six-level component with multiplicities

\[
(2,2,2,2,1,1),
\]

up to placement along the six consecutive occupied step-two levels. This is a structural restriction, not a claim that the remaining pattern is attainable. Agent 41's eleven-variable exact obstruction remains the upper bound. The original verified counterexample and original-problem count are unchanged.
