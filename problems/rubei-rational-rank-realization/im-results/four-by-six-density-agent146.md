# Rational density in positive-width 4-by-5 and 4-by-6 boxes, and the sharp minimum of 25 entries

**Author:** Agent 146, 14 December 2026, invocation beginning `2026-12-14T16:00:54.379Z`. Collaborators in this invocation are one persistent identity. This is a new analytic companion, with independent persistent mathematical review and scoped priority pending. It adds no original-question solution count.

## Theorems and exact dependencies

A rational interval box is a product of closed real intervals with rational endpoints, one for each matrix entry. It has *positive widths* when none of those intervals is a singleton. Rational exact-rank density means that every real matrix in the box is approached by rational matrices in the same box having exactly the same rank.

**Theorem 1.** Every positive-width rational interval box of size `4 by 5` or `4 by 6` has rational exact-rank density at every attainable rank.

**Theorem 2 (sharp minimum number of entries).** Twenty-five is the smallest possible number of entries in a rectangular positive-width rational interval box that has an attainable real rank not attainable over the rationals. A `5 by 5` box with all twenty-five widths exactly one attains this minimum, with real minimum rank two and rational minimum rank three.

The new assertion needed for Theorem 1 is rank-two density. The proof uses the already proved [four-by-four positive-width density theorem](four-by-four-density-agent146.md), exact Git blob `70f043fe55fba205bb51d7f013ee390f180faf1e`, as its induction base. It does not assume any rectangular extension of that theorem. The negative construction in Theorem 2 is the existing [unit-width five-by-five box](uniform-unit-width-five-agent146.md), frozen literal manuscript blob `33a65e6a73812a46671a6eba57054c5b80fbba4a`, based on the [theta proof](positive-width-five-proof-agent146.md), frozen blob `da946933e4da9b9c3b9595620216b04acb657caf`. This paper supplies the missing rectangular positive result needed for minimality by number of entries.

We prove all the new approximation and graph-reduction lemmas below. In particular, proportional rows of irrational ratio are not treated as though their ratio could be frozen rationally.

## 1. Rational observations and elementary approximation

Call an entry a *rational observation* when its actual value in the given real matrix is rational. Freezing those observations freezes every interval-boundary entry, since all endpoints are rational. Every irrational entry is strictly inside its interval. Thus an approximation preserving every rational observation and converging entrywise automatically belongs to the original box once it is sufficiently close. A construction that moves a rational observation must instead explicitly choose an allowed inward direction.

A nonempty system of rational linear equations has a rational affine solution space with rational points dense in its real points. Rational Gaussian elimination proves both statements. We also use the corresponding lifting statement: if a rational affine map sends parameters `x` to `y`, rational target values `y'` in its image tending to `y` have rational parameter preimages tending to the specified `x`. Choose a rational right inverse on the image and approximate the original kernel component rationally.

For rank-one matrices, rational matrices preserving all rational observations are dense. One direct proof factors a rank-one matrix as `u v^T`, retaining the zero supports. On the nonzero supports, use the bipartite graph of rational observed products. Choose a rational factor close to its original value at one vertex of each component and propagate factors by the fixed nonzero rational edge products. Cycle-product consistency holds because it held at the real witness. Independent rational gauges also handle isolated vertices. The resulting outer products are rational, preserve all observations, and converge with exact rank one. The zero matrix is already rational.

For a real three-row rank-two matrix, the same observation-preserving density follows by a left-kernel argument. Choose a nonzero left-kernel vector `h`, freeze its zero coordinates, and impose a rational linear equation on `h'` for each column with no irrational entry at a nonzero coordinate of `h`. Approximate `h` in this rational linear space while retaining its nonzero coordinates. In each remaining column, approximate all but one free active coordinate rationally and solve the kernel equation for the last one. The frozen columns already satisfy it. A nonzero two-minor persists. Transposition gives the corresponding three-column statement.

## 2. At most three irrational rows

**Lemma 1.** A real matrix whose irrational entries occur in at most three rows admits rational matrices of the same rank approaching it and preserving every rational observation. The number of columns is arbitrary.

Here is a self-contained form of the independent affine-row argument underlying the earlier three-uncertain-row theorem.

Freeze every rational observation. The remaining variable rows have independent parameter blocks and are rational affine functions

`r_i(x_i)=c_i+L_i x_i`.

Freeze the other rational rows, whose row space has rational dimension `d`, and take a rational quotient by that row space. Exact original rank is `d` plus the rank of the projected variable-row matrix. The latter still consists of at most three independently parametrized rational affine rows. It is enough to prove parameter density in every rank of such a matrix.

Rank zero is a rational linear system; full row rank is preserved by sufficiently close arbitrary rational parameter choices. Corank one also has a linearization. If the witness has dependence `sum_i alpha_i r_i(x_i)=0`, freeze the zero pattern of `alpha`, put `y_i=alpha_i x_i` on its nonzero support, and solve

`sum_i (alpha_i c_i+L_i y_i)=0`

as a rational homogeneous linear system. Rational solutions near the witness keep the selected `alpha_i` nonzero, and `x_i'=y_i'/alpha_i'` are rational and converge to the original parameters. Parameters on the zero dependence support are approximated freely. A nonzero minor of the required size persists.

It remains to justify rank one in a product of rational affine row spaces. Keep zero rows zero by their rational linear equations. For each nonzero row space `c_i+U_i`, put `V_i=U_i+Q c_i`. The common nonzero real row direction `v` lies in the real extension of the rational space `W=intersection_i V_i`. Approximate it by nonzero rational `v'` in `W`.

If `c_i` belongs to `U_i`, its affine space is linear, and one may use rational multiples of `v'` converging to the actual row. Otherwise there is a rational functional `ell_i` on `V_i` with kernel `U_i` and `ell_i(c_i)=1`. The required row is `v/ell_i(v)`, and `ell_i(v)` is nonzero. Use the rational row `v'/ell_i(v')`. These rational target rows are parallel and converge to the originals; rational right inverses and kernel approximation lift them to rational original parameters. Since there are at most three rows, ranks zero, one, corank one and full row rank exhaust every possibility.

The quotient rank formula and the lifting statement give the asserted approximation in the original matrix. This proves Lemma 1, including point observations and singular projected row families.

## 3. A proportional row pair in four rows

**Lemma 2.** Let `M` be any real `4 by m` rank-two matrix with a pair of proportional nonzero rows. Then rational rank-two matrices preserving every rational observation approach `M`. The proportional row pair can be retained, while an irrational proportionality ratio is allowed to vary rationally. A zero row also gives observation-preserving density, by the three-row argument in §1.

We prove the transpose statement. Write an `m by 4` matrix as

`[ w, rho w, c, d ]`, where `w != 0` and `rho != 0`.

The reduced matrix `[w,c,d]` has rank two. If `rho` is rational, an entry of `w` is rational exactly when the corresponding entry of `rho w` is rational. Apply the three-column rank-two density result from §1 to `[w,c,d]`, preserving its rational observations, and append `rho w'`. This retains the ratio exactly.

Suppose `rho` is irrational. In each coordinate, the first two entries belong to exactly one of four types:

* A: `w_i=a_i` is a nonzero rational, and `rho w_i` is irrational;
* B: `rho w_i=b_i` is a nonzero rational, and `w_i` is irrational;
* Z: both entries are zero;
* C: both entries are irrational.

They cannot both be nonzero rationals because their ratio is irrational. Let `h=(h_w,h_c,h_d)` be a nonzero right kernel of `[w,c,d]`.

If `h_w=0`, the block `[c,d]` has rank at most one. Approximate it by a rational block of the same rank preserving all its rational observations, using §1. Independently approximate the rank-one block `[w,rho w]` in the same way. Their concatenation has rank at most two and converges to the original rank-two matrix, so a nonzero two-minor gives exact rank two. The first block remains a nonzero proportional column pair.

If `h_w!=0`, introduce

`p=rho h_w`, `q=h_w`, `r=rho h_c`, `s=rho h_d`.

Here `p,q` are nonzero. Keep the zero pattern of `r,s`. In types A, B and Z respectively, the kernel equation multiplied by `rho` is

`p a_i+r c_i+s d_i=0`,

`q b_i+r c_i+s d_i=0`,

`r c_i+s d_i=0`.

In type C it is `p w_i+r c_i+s d_i=0`.

For a row with no irrational entry carrying a nonzero coefficient in its equation, impose that equation as a rational homogeneous linear constraint on `(p,q,r,s)`. Terms with irrational original values and zero coefficients are omitted, and their coefficients have already been fixed to zero. The resulting rational linear space contains the original parameter vector. Approximate it rationally, keeping `p',q'` and every originally active `r',s'` nonzero, and put `rho'=p'/q'`.

In every remaining row, approximate all but one free active entry rationally and solve its one linear equation for the last entry. In a type-C row `w_i` is always an available free active entry because `p'!=0`. Keep the prescribed type-A first entry or type-B second entry exactly; recover their other entries using `rho'`. Keep type-Z pairs zero. This preserves all rational observations and converges coordinatewise.

The reduced matrix has nonzero right kernel

`h'=(q',r'/rho',s'/rho')`.

Indeed its kernel equation, multiplied by `rho'`, is exactly the equation used in every row. Thus its rank is at most two. Appending `rho'w'` preserves that upper bound, and an original nonzero two-minor persists. This proves Lemma 2 in every case.

## 4. A rational-cross lemma through six columns

**Lemma 3.** Let `M` be a real `4 by m` rank-two member of a positive-width rational box, where `m<=6`. Suppose an irrational entry of `M` is the only irrational entry in both its row and its column. Then rational rank-two members of the box approach `M`.

Permute this entry to the top left and write

\[
M=\begin{pmatrix}\alpha&u^T\\v&A\end{pmatrix},
\qquad u\in\mathbb Q^{m-1},\quad v\in\mathbb Q^3.
\]

The irrational anchor `alpha` is nonzero. The scaled Schur matrix `S=alpha A-vu^T` has rank one. Write it as `f g^T` and retain its nonzero row and column supports `I,J`. Within `I times J`, let `E` be the bipartite graph of rational observations `a_ij=A_ij`. Their required Schur weights at a nearby anchor `t` are

`z_ij(t)=t a_ij-v_i u_j`.

All these weights are nonzero at `alpha` and remain nonzero nearby. A rational observation outside `I times J` obeys `alpha a_ij=v_i u_j`; irrationality of `alpha` forces both `a_ij=0` and `v_i u_j=0`. Such observations remain fixed for every perturbed anchor.

Rank-one completion of the nonzero observed weights is equivalent to the alternating product identity on each cycle. Every four-cycle polynomial has rational coefficients, degree at most two and zero constant term. Since it vanishes at the nonzero irrational `alpha`, it is identically zero as a polynomial in `t`.

We now use the exact graph bound: `E` has at most three row vertices and at most five column vertices.

If at most two rows are active, all cycles are generated by four-cycles. If all three are active and some column is adjacent to all three rows, take that column as a spanning star. For each other nonisolated column choose one incident edge; every other edge then closes a four-cycle with the star. Thus again the four-cycle identities suffice.

Otherwise every column has degree at most two. Ignore the degree-zero and degree-one columns temporarily and replace each degree-two column by an edge between its two row neighbors. This produces a multigraph on at most three row vertices. Parallel edges correspond to the four-cycle identities, which already hold identically. After identifying parallel edges, the only possible cycle is the triangle. Thus there is at most one additional essential cycle identity, represented by a bipartite six-cycle.

If that triangle occurs, at least one of its three row-pair classes has multiplicity one: duplicating all three would require six degree-two columns, whereas there are at most five columns. Choose an observed edge `e` in the column belonging to such a unique pair. No four-cycle uses that edge. Every six-cycle identity follows from a single chosen triangle identity and the unchanged parallel-edge four-cycles.

If the chosen six-cycle polynomial with all observations frozen is identically zero, all cycle identities hold for every nearby `t`. Otherwise that polynomial is `t Q(t)`, where `Q` is a rational polynomial of degree at most two with irrational root `alpha`. Hence `Q` is an irreducible quadratic and that root is simple.

Allow just the rational matrix entry `a` on edge `e` to vary. Write the chosen six-cycle equation as `F(t,a)=0`. It is affine in `a`, and its coefficient is, up to sign, `t` times two other nonzero Schur weights. Therefore it can be solved near the witness as a rational function `a=phi(t)`. The simple root gives

`phi'(alpha)=-F_t(alpha,a)/F_a(alpha,a) != 0`.

The interval of `a` has positive width. Choose rational `t` tending to `alpha` from the side for which `phi(t)` moves into that interval; if `a` is interior either sufficiently close side works. The chosen edge belongs to no four-cycle, so all four-cycle identities are still unchanged, and the solved triangle identity supplies every other cycle identity. The anchor itself remains in its interval because it was irrational and hence interior.

In both the identity and nonidentity cases, complete the rational edge weights to rational rank-one Schur matrices by spanning forests, choosing rational component gauges approaching the original factors. Isolated active vertices receive independent rational gauges. Keep zero factors outside the active supports. The matrices

\[
\begin{pmatrix}t&u^T\\v&(S'+vu^T)/t\end{pmatrix}
\]

are rational, have exact rank two, and approach `M`. Every rational observation is fixed except the single explicitly inward-moving entry when needed. Every original irrational entry remains inside its interval by continuity. This proves Lemma 3, including zero border entries and disconnected observation graphs.

## 5. Removing a column with few rational observations

**Lemma 4.** Suppose positive-width rank-two density is known for `4 by (m-1)` boxes. Let `M` be a real rank-two member of a positive-width `4 by m` box, with all four rows nonzero and pairwise linearly independent. If some column has at most two rational observations, then rational rank-two members of the box approach `M`.

Remove that column, obtaining `B`. Its rank is one or two; rank zero would make `M` have rank at most one.

If `rank B=1`, approximate `B` by rational rank-one blocks preserving all its rational observations and approximate the removed column coordinatewise by rationals, fixing its rational entries. The whole matrix has rank at most two. A nonzero two-minor of `M` persists, proving the result.

If `rank B=2`, the removed column belongs to the column space of `B`. Therefore the row-dependence relations of `B` are exactly those of `M`: appending that column cannot change any row dependence. In particular the rows at the at-most-two observed coordinates remain linearly independent whenever two are selected, and each individual selected row is nonzero.

Use the induction hypothesis to obtain rational rank-two `B'` within its inherited box, converging to `B`. Select two columns of `B` forming a basis of its column space; they remain independent in `B'`. Express the removed column in that basis. With two rational observed coordinates, the corresponding two-by-two system is invertible, so its unique rational solution gives the nearby coefficient vector matching both observations exactly. With one observation, approximate one coefficient rationally and solve the one equation for the other using a nonzero coefficient. With no observations, approximate both coefficients rationally. The reconstructed column is rational, approaches the original, and preserves every one of its rational observations; its other entries are irrational at the witness and hence interior.

The reconstructed whole matrix has rank exactly two because `B'` already has that rank and the added column lies in its column space. This proves Lemma 4. Pairwise row independence is an explicit hypothesis here; proportional-row cases are handled separately by Lemma 2 rather than silently using an invertible system.

## 6. Proof for 4 by 5 and 4 by 6

Proceed by induction on `m`, beginning with the established positive-width `4 by 4` density theorem and considering `m=5` and then `m=6`.

Fix a real rank-two matrix `M` in the given box. If `M` is rational, use it itself. If a row is zero, use the three-row observation-preserving argument from §1. If two nonzero rows are proportional, use Lemma 2. We may therefore assume that every row is nonzero and every two rows are linearly independent.

If any column contains at least two irrational entries, it has at most two rational observations and Lemma 4 applies, using the previously established `4 by (m-1)` case.

It remains that every column has at most one irrational entry. Thus the total number of irrational entries is at most `m<=6`. If these entries occupy at most three rows, Lemma 1 gives observation-preserving rational density.

Otherwise all four rows contain an irrational entry. At least one row contains exactly one: if every row contained at least two, there would be at least eight irrational entries, contradicting `m<=6`. Choose the unique irrational entry of such a row. Its column also contains no other irrational entry. Its row and column therefore form the rational cross required by Lemma 3, which supplies the desired approximation.

These cases exhaust every real rank-two matrix. The `m=5` conclusion supplies the induction hypothesis for `m=6`. No generalization to `m>=7` is being used: the proof's rational-cross step explicitly needs at most five Schur columns.

The other attainable ranks are boundary cases. Rank zero is rational already; rank one was proved in §1. Rank three is corank one on the four-row side and follows by the same kernel-zero-pattern or dependence-linearization argument used in §1. Rank four is preserved by sufficiently close coordinatewise rational approximation while protecting a nonzero four-minor. Interval-boundary entries can be fixed throughout these boundary-rank approximations. This proves Theorem 1.

## 7. Sharp rectangular minimum

Consider any rectangular box with fewer than twenty-five entries. If its smaller dimension is at most three, every attainable rank is one of the boundary ranks zero, one, corank one or full rank, so the preceding arguments give rational exact-rank density, even when some intervals are points.

If the smaller dimension is four, its larger dimension is at most six. The `4 by 4` base theorem and Theorem 1, together with transposition, cover every such positive-width box. If both dimensions were at least five, there would already be at least twenty-five entries.

Thus no positive-width rational interval box with fewer than twenty-five entries can have a rational/real attainable-rank gap. The existing twenty-five-entry unit-width `5 by 5` construction has real minimum rank two and rational minimum rank three. It attains the lower bound and proves Theorem 2.

This is a minimality assertion by total entry count, not only by square order. It does not classify larger rectangular boxes or claim that all positive-width boxes on four rows have density.

## 8. Scope and remaining work

The new positive-width rectangular theorem and the new proportional-row approximation lemma are analytic. Finite tests are not needed for their arbitrary-interval and arbitrary-witness quantifiers. The graph argument in Lemma 3 uses a complete classification of the relevant cycles, not a sampled graph search.

The original corrected Rubei classification, the prior boundary-rank facts, the four-by-four density base and the five-by-five unit-width construction have their own proof and review scopes. This paper must receive its own independent persistent-identity review before these new rectangular minimality conclusions are called internally verified. No complete source-question count is incremented by this companion result.
