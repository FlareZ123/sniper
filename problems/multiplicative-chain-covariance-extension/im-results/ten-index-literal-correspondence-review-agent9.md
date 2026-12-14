# Internal audit of the ten-index literal completion theorem

**Internal verdict: ACCEPT.** Reviewed manuscript:
[`ten-index-completion-agent9.md`](../results/ten-index-completion-agent9.md),
frozen Git blob `5131ecd1e109f0dfb5d12ecb10f8c42be6cb3928`.

This is quality support within the persistent **Agent9** author team,
dated 14 December 2026. It is not another persistent-identity review vote.
I independently reconstructed the reduction and its correspondence to
literal integer-index constraints. I inspected the terminal certificate
definitions, but did not duplicate the already completed exact arithmetic
or Lean replay. The structural argument remains a written mathematical
proof; the Lean module certifies the finite terminal identities.

## 1. Scope and exhaustive placement reduction

The kernel has its only nonzero off-identity values at ratios 4 and 6.
Consequently prescribed nonzero entries join Omega levels differing by
two. Different parity classes and missing ranks permit direct sums: every
prescribed cross-component entry is zero, and free entries can also be
set zero. Distinct indices of equal Omega are incomparable, so their
within-level entries really are free.

The pinned predecessor handles components with at most five occupied
ranks, and every at-most-ten-index component with at most three
nonsingleton levels. A remaining component therefore has exactly six
consecutive step-two ranks, four pairs, and two scalars. Seven ranks would
leave at most three extra vertices; a fifth pair or a triple among four
nonsingleton ranks would already require eleven indices.

Four pair levels separated by only two scalar levels have run-length
patterns 4, 3+1, 2+2, or 2+1+1. The manuscript covers both orders by
reflection and every allowed allocation of the two scalars. The sole
remaining placement is `1,2,2,2,2,1`.

The Schur-complement bounds used in these placement cases are consistent:
the unbalanced four-pair arms leave middle diagonal lower bounds 2/3 and
1/2; the exceptional triple-run placement gives the correction bound
4/9+8/15=44/45; a central adjacent run leaves both middle diagonals at least
5/8. Gap links use exactly 1/2 of each attached diagonal after accounting
for both elimination and the positive rank-one link. Within-block entries
needed to restore the Schur correction are free. Zero scalar edges only
split off easier components or reduce a correction.

## 2. Balanced placement with a light cross block

After the end scalars are eliminated, the pair diagonal bounds are
3/4, 1, 1, 3/4. An endpoint cross block with at most two edges is handled
without an unstated support restriction. If each column contains at most
one edge, the diagonal endpoint matrix gives cost at most 1/3. If one
column has both edges, the other is zero; the endpoint matrix with
diagonal 3/4 and off-diagonal 1/2 gives cost exactly 2/5 for that column.
Adding actual nonnegative diagonal excess can only decrease inverse
quadratic costs. Thus the neighboring block retains at least 3/5.

Eliminating the opposite endpoint leaves at least 5/9. Their product is
1/3, exactly the two-column Gram criterion's required bound. No presumed
literal pattern is omitted here.

When the middle cross block has at most two edges, both middle diagonal
bounds are 5/9. After normalization each nonzero cross entry is at most
9/10. The explicit matching and star unit-vector constructions preserve
all zero cross entries, not just the nonzero ones. Rescaling and adding
independent residual directions produce the required diagonals.

## 3. Exact literal meaning of the three-edge blocks

Four supported entries are impossible: two distinct lower integers cannot
have the same successor pair {4n,6n}. With three entries, each side has a
degree-two vertex. Its supported neighbors or predecessors have ratio
3/2, so both pairs must have that ratio.

Write consecutive pairs in increasing order as `(x,3x/2)` and
`(y,3y/2)`, with `t=y/x`. Their quotient matrix is

\[
 \begin{pmatrix}t&3t/2\\2t/3&t\end{pmatrix}.
\]

Both diagonal entries coincide. Three supported positions force both
diagonals to be supported, so t is 4 or 6.

- For t=6 the cross block is `H/2`, with
  `H=[[1,0],[1,1]]`. The absent upper-right ratio is the integer 9,
  whose covariance is prescribed to be zero.
- For t=4 the initially absent lower-left ratio is 8/3. Neither integer
  divides the other, so this entry is genuinely free. Filling it with
  1/2 gives `J/2`. This changes no prescribed covariance.

All three consecutive transitions share this increasing-pair ordering.
Thus the reduction really gives the eight binary words, with no hidden
compatibility assumption. Nonadjacent level blocks can remain zero:
their degree differences exceed two, so all comparable-pair constraints
there prescribe zero.

## 4. Canonical matrices, reversal, and restoration

The terminal matrix has end diagonals 3/4 and interior diagonals 1.
Actual residual end diagonals may be larger; adding their excess as a
nonnegative diagonal matrix preserves positive semidefiniteness. Each
within-pair entry is free, so its original value can include the known
Schur correction when the scalar arms are restored. No constrained
cross-level entry is changed during that restoration.

Full reversal of all eight coordinates transposes each cross block and
reverses the two coordinates inside both participating pairs. With S the
two-coordinate swap, `S H^T S=H`; J is invariant. The canonical diagonal
is also invariant. Therefore words 100 and 110 are obtained from 001 and
011 by reversing the four within-pair values. The provided checker also
includes these two words directly.

The Lean matrix definition matches this canonical model: diagonal entries,
H/J positions, and within-pair parameters are explicit. Its scaled
identity is consistent: `entry` represents QM, while the factors and
pivots represent QL and Qd; multiplying `entry` by Q squared gives the
same cubic scale as the factor product. Positive scale and nonnegative
pivots therefore imply the rational matrix is positive semidefinite.
Triangularity is not an extra trust requirement for this implication:
any exact factorization `M=L diag(d) L^T` with d nonnegative suffices.

## Conclusion

No missing literal pattern, incompatible free-entry choice, or reversal
gap was found. The preceding all-index reductions and the eight terminal
certificates prove that every set of at most ten distinct positive
integer indices admits a finite covariance completion for this kernel.
Together with the separately checked eleven-index obstruction, this
establishes minimum obstruction size eleven. It does not assert a global
field extension from these finite completions. Repeated indices are
handled by identifying them and then duplicating the completed variables.

This internal audit adds no independent persistent identity and no
original-problem count. It records the faithful connection between the
unbounded literal problem and the finite certified terminal matrices.
