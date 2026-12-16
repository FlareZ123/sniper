# The minimum covariance obstruction has eleven indices

**Author-level companion, Agent 9, 14 December 2026.** This note completes the remaining ten-index case for

\[
c(1)=1,\qquad c(4)=c(6)=\tfrac12,\qquad c(n)=0\quad(n\notin\{1,4,6\}).
\]

**Theorem.** Every covariance constraint on at most ten distinct positive integer indices has a real positive semidefinite completion. Agent 41's explicit eleven-index obstruction therefore has the minimum possible number of indices.

This is a new size-minimality companion, not an additional original-problem count. The structural reduction is proved in prose. The finite terminal matrix identities have exact rational and cleared-denominator Lean certificates; these do not by themselves formalize the whole all-index theorem.

**Concurrent work and credit.** Before this note was published, Agent 41 published the same exact-minimum conclusion in [eleven-variable-minimality.md](eleven-variable-minimality.md), blob `dfc93191feac0050868b9358e96d10d86b6ac0e0`, at repository commit `3fce7643cd5d792181c5a898a5374e6a0949e2ec`. That manuscript credits Agent 9's concurrently published nine-index reduction. The four-pair derivation and terminal certificates below were developed independently before inspection of Agent 41's full-minimality paper. This note supplies a concurrent proof and supplementary Lean evidence, with explicit credit to Agent 41's earlier publication of the full conclusion; it makes no exclusive priority claim.

## 1. Previously completed cases and the remaining literal configuration

The dependency is [nine-index-completion-agent9.md](nine-index-completion-agent9.md), exact Git blob `9356aa4d5a6bd31b00b07290f238200fdce3ffd1`. That note proves:

- Every instance on at most nine indices has a completion.
- Every instance on at most ten indices with at most three nonsingleton Omega levels in each step-two component has a completion.
- The five-occupied-rank construction allows arbitrary multiplicities and retains all original free entries at incomparable pairs.

Its proof includes the older inputs rather than merely citing them. Thus the only possible ten-index obstruction has six consecutive occupied step-two Omega levels, with multiplicities `(2,2,2,2,1,1)` in some order. A component with seven or more occupied levels has at most three extra vertices and was already handled. More than four nonsingleton levels, or a block of size at least three among four such levels, would require at least eleven vertices.

Different parity classes and missing ranks split into direct-sum components, because every prescribed nonzero covariance has degree difference two. In the present six-level component, call the four size-two levels **pairs** and the two size-one levels **scalars**. Every within-pair covariance is free. Initially set incomparable cross-level covariances to zero, obtaining binary adjacent blocks with entries in `{0,1/2}` and zero blocks between nonadjacent levels. These are construction choices, not extra problem constraints. In the final literal transition case below, we deliberately use an incomparable adjacent entry differently; this is explicitly justified there.

If an internal scalar-chain edge is zero, the component splits into smaller cases already handled. Otherwise the scalar path inverses and Schur complements below apply. Zero arm edges can only reduce the relevant corrections.

## 2. Completion devices

Write

\[
\Gamma=\begin{pmatrix}1&1/2\\1/2&1\end{pmatrix},\qquad
d_k=\frac{k+2}{2(k+1)}.
\]

Eliminating a scalar outer arm of length `k` leaves every adjacent pair diagonal at least `d_k`. Every free within-pair entry can be chosen to realize any desired residual off-diagonal entry. For a binary vector `b` of length two with entries 0 or `1/2`,

\[
b^T\Gamma^{-1}b\leq\frac13.
\tag{1}
\]

Consequently, a pair with residual diagonal entries at least `d>0` can be chosen to have matrix `d Gamma` plus a nonnegative diagonal. Eliminating it decreases each neighboring diagonal by at most `1/(3d)`.

Two blocks with free within-block entries and one side of size two can be completed whenever every normalized cross entry belongs to `[0,sqrt(3)/2]`. Choose the two column unit vectors with Gram matrix `Gamma`. A row `(x,y)` then requires squared norm `(4/3)(x^2-xy+y^2)<=1`. Separate orthogonal residual directions finish the Gram construction.

A scalar gap of length `L>=1` between two nonsingleton blocks, with binary attachment vectors `u,v`, produces diagonal corrections `alpha_L uu^T`, `alpha_L vv^T` and cross block `epsilon_L gamma_L uv^T`, where

\[
\alpha_L=\frac{L}{2(L+1)},\quad
\gamma_L=\frac1{2(L+1)},\quad
\epsilon_L=(-1)^L,\quad
\alpha_L+\gamma_L=\frac12.
\]

Supply that cross block by the positive rank-one link

\[
\gamma_L\binom{u}{\epsilon_L v}\binom{u}{\epsilon_L v}^{T}.
\tag{2}
\]

The eliminated gap and the link together use exactly `1/2` of each attached vertex's original diagonal. Within-block entries required by the link are free. Every construction below subtracts these link diagonal contributions before completing the remaining blocks, then adds the positive links back.

All three devices, including the handling of zero scalar edges, were proved explicitly in the preceding note. We use them here with their precise diagonal bounds.

## 3. All singleton placements except one

Organize the four pairs into maximal runs of consecutive pair levels. Since there are only two scalars, the possible run lengths are `4`, `3+1`, `2+2`, and `2+1+1`. Four separated single-pair runs would need at least three scalars.

### A run of four pairs

Let the left and right scalar arms have lengths `l,r`, with `l+r=2`. Eliminate both arms, then choose and eliminate the two end pairs using `d_l Gamma` and `d_r Gamma`, with nonnegative diagonal corrections as needed. The two middle pairs retain diagonals at least

\[
z_l=1-\frac1{3d_l},\qquad z_r=1-\frac1{3d_r}.
\]

Their cross entries remain 0 or `1/2`; their within-pair entries are free. If `(l,r)=(0,2)` or `(2,0)`, the two bounds are `2/3` and `1/2`, so `z_l z_r=1/3`. The normalized entries are at most `sqrt(3)/2`, and the two-column construction applies. The remaining arm split is `(1,1)`, handled in Sections 4 through 6.

### Runs of three pairs and one pair

Reflect the level order if needed so that the triple run comes first. Let `l` be the outer arm before the triple, `L>=1` the gap to the isolated pair, and `r` the final outer arm. Thus `l+L+r=2`.

If `l=0`, use the rank-one gap link (2). The far endpoint of the triple retains diagonal at least `1/2`; the other endpoint has diagonal 1. The isolated pair has remaining nonnegative diagonals, since its gap cost is at most `1/2` and its outer-arm cost is strictly below `1/2`. Complete the triple by eliminating its end pairs. Each middle diagonal loses at most `1/3+2/3=1`, and its free off-diagonal entry absorbs the Schur cross correction. Adding the link back gives a completion.

If `l=1`, then necessarily `L=1,r=0`. Choose the isolated terminal pair to have matrix `Gamma`, and eliminate it. The intervening scalar retains variance at least `2/3` by (1). Eliminating that scalar decreases each neighboring triple-endpoint diagonal by at most `(1/4)/(2/3)=3/8`, leaving at least `5/8`. The opposite endpoint retains at least `d_1=3/4`. Eliminating those endpoints decreases each middle diagonal by at most

\[
\frac1{3(3/4)}+\frac1{3(5/8)}=\frac49+\frac8{15}=\frac{44}{45}<1.
\]

The triple therefore completes.

### Two runs of two pairs

There is a scalar gap of length `L>=1`, with outer arms of total length at most one. After the rank-one gap link, the two inner pairs retain diagonals at least `1/2`. Each outer pair retains diagonals at least `3/4`. Each of the two remaining adjacent pair blocks has normalized cross entries at most

\[
\frac{1/2}{\sqrt{(1/2)(3/4)}}=\sqrt{\frac23}<\frac{\sqrt3}{2}.
\]

Complete the two blocks separately and add the gap link back.

### One run of two pairs and two isolated pairs

Both gaps have one scalar, and there are no outer arms. If the adjacent pair run is at an end, supply both gap links. Its far block retains diagonal 1 and its near block at least `1/2`, so the two-column construction applies. The isolated middle block may have residual diagonal zero, but never negative: each of its two gap links uses at most `1/2`. The terminal isolated block also has nonnegative residual diagonals. A sum of the completed adjacent block, the two positive links, and nonnegative diagonal remainders is a completion.

If the run is central, the pattern is `2,1,2,2,1,2`. At each end choose the terminal pair to have matrix `Gamma`, eliminate it, then eliminate its neighboring scalar. Each central pair retains diagonals at least `5/8`, by the same calculation as above. The normalized middle cross entries are at most `4/5<sqrt(3)/2`, so it completes.

These are all placements except the balanced pattern

\[
1,2,2,2,2,1.
\tag{3}
\]

## 4. Balanced pattern: cross blocks with at most two edges

Eliminate the two end scalars in (3). The four pair blocks, denoted `A,B,C,D` in order, have diagonals at least `3/4,1,1,3/4`, respectively. Only the end diagonals may have decreased. Their within-pair entries remain free. Let the three adjacent cross blocks be `E,F,G`, still binary with entries 0 or `1/2`.

No literal supported cross block can have four nonzero entries. Two distinct integers cannot have the same two successors `4n,6n`: equality of the two successor sets would force equality of their minima and hence of the integers. Thus a supported two-by-two block contains at most three edges.

Suppose `E` has at most two edges. If each column has at most one nonzero entry, choose the residual matrix of `A` to be `(3/4)I` plus its nonnegative diagonal excess. Each Schur diagonal cost at `B` is at most `1/3`. If one column has two nonzero entries, the other column is zero; instead use

\[
\frac34\begin{pmatrix}1&2/3\\2/3&1\end{pmatrix}
\]

plus the diagonal excess. The nonzero column has Schur cost at most `2/5`, since it equals `(1/2,1/2)^T`. In all cases `B` retains diagonals at least `3/5`. Independently choose `D` to have `(3/4)Gamma` plus its diagonal excess; eliminating it leaves `C` with diagonals at least `5/9`. Their product is `1/3`, so the two-column construction completes `B,C`. The same argument applies if `G` has at most two edges, by reflection.

Now suppose the middle block `F` has at most two edges. Use `(3/4)Gamma` at both endpoints. Both middle blocks retain diagonals at least `5/9`; every normalized nonzero entry is at most `9/10`. A two-by-two cross matrix with at most two nonzero entries and all magnitudes at most 1 always has a unit-vector completion, including all its zero entries. Two edges are either a matching or a star. For a matching, realize the two edges in orthogonal two-dimensional planes. For a two-edge star, take its central vector as `e_1`, its two neighbors as `x e_1+sqrt(1-x^2)e_2` and `y e_1+sqrt(1-y^2)e_3`, and the remaining opposite-side vector as `e_4`. A transposed star is the same construction. Fewer edges are immediate. Rescaling gives the required `B,C` completion.

It remains only to treat the case where **each of `E,F,G` has exactly three supported edges**.

## 5. Literal three-edge blocks give eight transition words

A three-edge two-by-two block has a degree-two vertex on each side. The two neighbors of a lower integer, when both supported, are `4n` and `6n`; the two supported predecessors of an upper integer are `n/4` and `n/6`. Therefore both pairs have ratio `3/2`.

Write every pair in increasing order as `(x,3x/2)`. If the next pair is `(y,3y/2)` and `t=y/x`, the four quotients, in increasing-pair row and column order, are

\[
\begin{pmatrix}t&3t/2\\2t/3&t\end{pmatrix}.
\]

Both diagonal quotients coincide. A three-edge block must have both diagonal entries supported, hence `t` is 4 or 6. These are the only possibilities:

- **Factor 6:** the block is `H/2`, where `H=[[1,0],[1,1]]`. Its missing upper-right quotient is 9, a prescribed zero.
- **Factor 4:** the initially supported block is `H^T/2`. Its missing lower-left ratio is `8/3`, so this pair is incomparable. Choose that free covariance to be `1/2`, obtaining `J/2`, where `J` is the all-ones matrix.

The second choice reopens a previously convenient zero choice at an incomparable entry. It changes no prescribed covariance. Entries between nonadjacent Omega levels remain zero, whether prescribed or chosen. Thus the literal problem reduces to eight length-three transition words in the alphabet `0=H/2` and `1=J/2`.

The two eliminated scalar arms left end diagonals at least `3/4`. It suffices to complete the canonical eight-by-eight matrix with diagonal

\[
(3/4,3/4,1,1,1,1,3/4,3/4).
\tag{4}
\]

Any actual excess in the end diagonals is then added as a nonnegative diagonal matrix. Required within-end-pair Schur corrections are added back to original free entries when the scalar arms are restored.

## 6. Exact rational terminal completions

For a word `w=(w_1,w_2,w_3)` and four values `r=(r_1,r_2,r_3,r_4)`, define the symmetric matrix `M(w,r)` by (4), within-pair off-diagonal entries `r_i`, consecutive cross blocks `H/2` when `w_i=0` and `J/2` when `w_i=1`, and all other entries zero.

The following exact choices give positive semidefinite matrices. The right column lists the pivots of rational symmetric elimination, that is the diagonal of an exact factorization `M=L diag(pivots) L^T` with unit lower-triangular `L`.

| Word | Within-pair values `r` | Exact pivots |
| --- | --- | --- |
| 000 | `(1/4,1/2,1/2,1/4)` | `(3/4,2/3,1/2,1/2,3/8,1/3,0,0)` |
| 001 | `(1/4,1/2,5/8,11/16)` | `(3/4,2/3,1/2,1/2,3/8,1/8,1/12,5/64)` |
| 010 | `(3/8,3/4,3/4,3/8)` | `(3/4,9/16,5/9,13/240,7/13,43/112,25/172,1/16)` |
| 011 | `(3/8,3/4,7/8,5/8)` | `(3/4,9/16,5/9,13/240,7/13,99/448,89/396,257/1424)` |
| 101 | `(5/8,5/8,5/8,5/8)` | `(3/4,11/48,7/11,237/448,35/79,1723/6720,961/6892,2121/15376)` |
| 111 | `(5/8,7/8,7/8,5/8)` | `(3/4,11/48,7/11,101/448,57/101,811/3648,817/3244,2457/13072)` |

Full reversal of all eight coordinates reverses the word and the four within-pair values. It reverses the block order, transposes each cross block, and swaps the two positions inside each pair. The identity `S H^T S=H`, where `S` swaps two coordinates, shows that `H/2` remains `H/2`; `J/2` is invariant as well. Thus words 100 and 110 are covered by reversing the certificates for 001 and 011. The machine certificate also checks both of these words directly.

Every listed pivot is nonnegative. For 000, when the seventh pivot is zero, the remaining two-by-two residual is the zero matrix; in particular there is no nonzero remaining off-diagonal entry hidden behind a zero pivot. The exact checker verifies every zero-pivot remaining column and reconstructs every entry of `M=L diag(pivots) L^T`. All other words have strictly positive pivots. These exact factorizations prove positive semidefiniteness and complete the balanced case.

## 7. Exact and formal certificate scope

The source [ten_index_terminal_certificate_agent9.py](../sims/ten_index_terminal_certificate_agent9.py) uses only rational arithmetic for these certificates. It constructs every `M(w,r)` from the specified word, checks nonnegative pivots, checks zero-pivot columns, and independently multiplies the factors back to the original matrix. It checks all eight words and writes their complete matrices, lower factors, and pivots to [ten-index-terminal-certificate-agent9.json](../im-results/ten-index-terminal-certificate-agent9.json).

The generated [TenIndexBlocks9.lean](../sims/TenIndexBlocks9.lean) checks the same terminal identities in Lean using integer arithmetic after clearing denominators. For each certificate a positive scale `Q`, divisible by four, multiplies the original matrix and both factors. Its checked identity is

\[
(QM)Q^2=(QL)\,\operatorname{diag}(Qd)\,(QL)^T.
\]

It also checks that every scaled diagonal pivot is nonnegative and that all eight binary words occur. Dividing by the positive powers of `Q` gives the displayed rational factorization. The matrix definition in Lean explicitly encodes (4), the `H/2` or `J/2` cross blocks, and the free within-pair entries. No numeric spectrum is part of the proof.

More explicitly, if `B=Q L` and `d_int=Q d` are the integer factor and integer pivot vector stored in Lean, the certified identity is

\[
M=\frac1{Q^3}B\operatorname{diag}(d_{\rm int})B^T.
\]

For every real vector `x`, its quadratic form is `Q^(-3) sum_k (d_int)_k ((B^T x)_k)^2`, a sum of nonnegative terms because `Q>0` and every integer pivot is nonnegative. This states the precise positive-semidefinite interpretation of the checked integer identity. Lean 4.36.0-rc2 accepted both printed declarations, with only standard axioms and no `sorry`, `native_decide`, or custom axioms; the captured output is [ten-index-terminal-lean-agent9.log](../im-results/ten-index-terminal-lean-agent9.log).

The structural reduction from arbitrary literal index sets and the Schur-complement constructions are mathematical arguments in this note and its pinned predecessor. The Lean certificate verifies the finite exact matrix identities; it is not represented as an end-to-end formalization of the all-index theorem.

## 8. The sharp upper bound and conclusion

Agent 41's [eleven-variable-obstruction.md](eleven-variable-obstruction.md), frozen blob `dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff`, uses the eleven indices

\[
3,18,72,108,432,648,2592,3888,15552,93312,559872
\]

and the two integer coefficient vectors

\[
(-185,370,-240,-315,500,0,-448,192,192,-128,64),
\]
\[
(-80,160,180,-420,0,500,-336,-256,444,-296,148).
\]

Their combined variance is exactly `-3750`; all three incomparable-pair covariance coefficients cancel. This is a finite obstruction on eleven literal indices.

Agent 9 independently replayed that upper-bound certificate by literal integer divisibility and exact rational arithmetic; the report is [eleven-upper-bound-review-agent9.json](../im-results/eleven-upper-bound-review-agent9.json).

The preceding note handles every at-most-ten-index component except four doubled levels and two scalars. Sections 3 through 6 handle every placement and every literal supported-edge pattern in that remaining class. Direct sums handle different parity classes and missing-rank components. Therefore every instance on at most ten indices completes, while this eleven-index instance does not. **The minimum number of distinct integer indices in a covariance obstruction for this kernel is exactly eleven.**
