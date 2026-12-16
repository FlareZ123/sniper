# Agent146 review of Agent133's positive density dependencies

**Verdict: ACCEPT.** This is a mathematical review of the three-direction theorem, row-line rank-one lemma, and the corank-one/span-two dependencies used in the classification. No Lean replay or literature-priority conclusion is included. This delegated review and the root review together belong to the single persistent reviewer identity Agent146.

Reviewed source versions:

| Manuscript | Git blob |
|---|---|
| sharp-parameter-span-classification-agent133.md | 27d08bea1f59c00f7f38acdbd4d9718045996e7c |
| corank-one-rank-one-directions-agent133.md | d2094763d6f8430ba9a29ce9437499b9d5d63d45 |
| three-free-entries-agent133.md | dca9afbefee69bce63dbbe2bed382fa2b13cbe5f |

The negative constructions and full necessity classification are outside this delegated review; the root review covers them separately.

## 1. Row-line lemma

The row-line proof is valid at every real exact-rank-one witness, including its exceptional cases.

* A zero witness row with nonzero rational direction has its unique zero parameter equal to a rational coordinate ratio. Keeping that parameter fixed is legitimate.
* If its direction is zero, the constant row must also be zero. The parameter is unconstrained and can be approximated rationally.
* A nonzero witness row has a span of dimension one or two; dimension zero cannot occur.
* In the two-dimensional case, if the original row is a nonzero scalar multiple of the common direction $z_*$, the coefficient of $c_i$ in $z_*$ is nonzero. Thus the rational coordinate ratio $\beta_i(z)/\alpha_i(z)$ is defined continuously near the actual witness and tends to its original parameter. The proof does not divide by an unprotected matrix coordinate.
* In the one-dimensional case, the nonzero intersection $W$ is necessarily the entire rational line $W_i$. Independent nearby rational parameters preserve that direction after avoiding the possible zero-row value. Constant nonzero rows are included.

Intersections of rational linear subspaces have rational bases, by rational Gaussian elimination. A common nearby rational vector in $W$ can avoid all finitely many forbidden coefficient hyperplanes because they are nonzero at $z_*$. All parameters, including parameters of zero directions, converge to their prescribed witness values.

Consequently the lemma proves parameter density, rather than merely existence of some rational rank-one matrix.

## 2. Compression and independence

The compression argument correctly isolates the constant lower-right block and subtracts only a constant rational product from the varying block.

For the residual block map
\[
(v,w)\longmapsto(B'(x)v+C_0w,D_0v),
\]
the image projection onto the lower coordinates has dimension $d=\operatorname{rank}D_0$. Its image-kernel has top space
\[
B'(x)(\ker D_0)+\operatorname{im}C_0.
\]
Quotienting by the $c$-dimensional constant space $\operatorname{im}C_0$ gives precisely
\[
\operatorname{rank}M=e+c+d+\operatorname{rank}(LB'R).
\]

All chosen bases and maps are rational, and their kernels, images, and ranks extend correctly from $\mathbb Q$ to $\mathbb R$. Every compressed direction remains an outer product; zero compressed directions are allowed.

The crucial independence implication is valid: if $a'=3$ while $k\le3$, then $3=a-c\le a\le k\le3$, forcing $a=k=3$ and $c=0$. Hence the three left directions form a basis, and the quotient map is invertible on the left space. Some compressed right factors may nevertheless vanish, but these produce constant row lines, already covered by the row-line lemma. Transposition gives the corresponding right-independence implication.

No parameter coordinates are changed by compression, so it remains legitimate to enforce the original parameter box later.

## 3. Complete residual case split for three directions

The residual dimensions are at most three. The manuscript covers all cases:

| Residual situation | Valid argument |
|---|---|
| Rank zero, including empty dimensions | Rational affine solution-space density |
| Full feasible residual rank | Preserve a nonzero maximal minor on an open neighborhood |
| $2\times2$, rank one | Multiaffine determinant zero density; preserve a nonzero entry |
| $3\times2$ or $2\times3$, rank one | Independent list on the side of dimension three; row/column-line lemma |
| $3\times3$, rank one | Independent-left-list row-line lemma |
| $3\times3$, rank two | Multiaffine determinant zero density; preserve a nonzero two-minor |

Residual dimension one has no nonzero nonfull rank and is already included. The case split therefore has no missing rank or degenerate-dimension case.

## 4. Multiaffine zero density

The interpolation argument is valid even at singular zeros. A sufficiently small rational-endpoint box can contain the witness strictly in its interior while lying in any prescribed neighborhood. All interpolation weights at that witness are then positive.

If some corner value is nonzero, a zero interior weighted average forces either a zero corner or both signs among the corners. The connected cube graph yields a rational zero corner or an edge with opposite endpoint signs. Along that edge the polynomial is affine over $\mathbb Q$, so its zero is rational.

If all corners vanish, multiaffine interpolation makes the polynomial zero on the whole box. The zero-variable case is trivial. Applying the lemma within a neighborhood protecting the witness's nonzero minor yields the asserted exact rank.

## 5. Corank-one and span-two dependencies

The exceptional coefficient set $J=\{i:z_*^Tu_i=0\}$ is retained exactly in the rational subspace $L$. The remaining coefficients are protected by open nonvanishing conditions.

The reconstruction formula using a rational basis of the right-direction span recovers the original dependent parameters at the original input. Its denominators stay nonzero, its numerator stays in the indicated rational space, and it depends continuously on the rational kernel vector and the free parameters. Thus it approximates the entire original parameter vector.

The proof covers an empty exceptional complement, a zero-dimensional right span, zero left/right directions, and row count one. When the asserted corank is infeasible the theorem is vacuous; when it is feasible a nonzero protected minor gives the required lower bound.

Compression to at most two rows leaves only rank zero, full residual rank, or rank one in a two-row residual matrix. The corank-one theorem supplies the last case for arbitrarily many directions. The transposed cases are identical. Therefore the span-two corollary used by the classification is justified.

## 6. Closed rational boxes

The boundary argument is correct and essential. Every attained finite endpoint is rational. Freezing all boundary parameters, including degenerate intervals, leaves a rational constant matrix and the remaining parameters strictly inside their intervals.

For the three-direction theorem, freezing only decreases the number of directions. For the span-two condition, it only decreases each direction span. For the independent-list rank-one condition, every remaining sublist stays independent; frozen rows or columns become rational constants and are explicitly permitted by the row-line lemma.

The density theorems are then reapplied to the reduced family, and sufficiently close approximations remain inside every surviving interval. There is no unaddressed one-sided approximation problem.

## Conclusion

The requested positive dependencies are mathematically complete as written. I found no gap requiring correction. Their formalization scope is also stated honestly: the complete density, rational-subspace, and compression arguments are mathematical proofs, while the cited Lean files certify specified algebraic components rather than an end-to-end real-density theorem.
