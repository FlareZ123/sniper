# Finite conclusions from a complete integer certificate

This note states exactly what a complete comparison proves. Numerical
claims are conditional on the final all-rank integer sum recorded in the
reproduction record; a successful partial rank band is insufficient.

## 1. Parameters, construction, and denominator

Let `n>=3`, and let `A` range over invertible nonalternating symmetric
`n` by `n` matrices over `F2`. Let `F` be the lower triangular all-ones
matrix and set `B=F^T A^-1 F`. Define labelled tournaments `L_A,R_A` by
the off-diagonal backward-arc bits of `A,B` in their respective fixed
vertex orders. Each tournament has exactly `n` vertices.

For `L_A -> R_A`, the interleaved order `b1,a1,b2,a2,...,bn,an` has the
decycling matrix

\[
M_0=\begin{pmatrix}A&F\\F^{\mathsf T}&F^{\mathsf T}A^{-1}F\end{pmatrix}.
\]

Its rank is `n` by the zero Schur complement. It is nonalternating because
its principal block `A` is nonalternating. A nonalternating symmetric
binary form of rank `n` is an ordinary dot-product Gram form in dimension
`n`; its rows supply `n` inversion sets. Consequently

`tmr(L_A -> R_A) <= inv(L_A -> R_A) <= n`.                (1)

The rank-`n` completion alone is an upper bound, not an assertion that
the minimum rank or inversion number is exactly `n`.

Nonalternation is a substantive hypothesis for the inversion bound:
an alternating symmetric form need not admit an ordinary Gram
factorization in its own rank. The inverse causes no additional problem:
`A^-1` is congruent to `A`, and `F^T A^-1 F` is congruent to `A^-1`.

Write `I_n` for the exact number of invertible symmetric binary matrices.
The certificate uses the exact integer

`D_n = I_n - 2^(n(n-1)/2)`.                             (2)

The subtracted term counts *all* alternating symmetric matrices,
including singular ones. Thus `D_n` is a rigorous lower bound for the
actual admissible parameter count `G_n`, not generally that count itself.
The function `good_symmetric(n)` computes `I_n` by the exact symmetric
border recurrence, then performs (2). For odd `n`, every invertible
symmetric matrix is already nonalternating, so in particular `G_n=I_n`;
the recorded `D_n` remains a valid conservative denominator.

## 2. What the numerator excludes

For `g=1` or `g=2`, call `A` bad if some decycling matrix of the reverse
dijoin has rank at most `n+g-1`. Every reverse total order and every
diagonal choice is included in the fixed signed perturbation family.
Its rank `d` ranges from zero to `2n`. The exact kernel-intersection
identity is

`rank(M(A)+Delta) = n+d-2t+rank(h|U)`.

Hence every bad completion appears in the runner at

`t >= floor((d-g+2)/2)`, `rank(h|U) <= 2t-d+g-1`.

The matching census may overcount signed orders, and the graph bound may
count symmetric matrices outside the admissible family. Both directions
are conservative. The union sum `B_(n,g)` therefore bounds the number of
bad admissible matrices.

### Ranks zero and one

No signed perturbation in this construction has rank zero or one when
`n>=3`. Its off-diagonal pattern is a decycling matrix, in some total
order, for the tournament obtained from the initial alternating
transitive order by reversing every cross-factor arc. The first five
vertices `b1,a1,b2,a2,b3` form the regular five-vertex tournament.

One inversion cannot make this tournament transitive. If the inverted set
has at most three vertices, at least two outside vertices retain the same
outdegree two. If it has all five vertices, the reversal is still regular.
If it has four vertices, the four changed outdegrees are one or three,
with two occurrences of each. Each case contradicts the distinct
outdegrees of a transitive tournament. A symmetric rank-one binary matrix
is `x x^T`, which would give one inversion; rank zero would give no backward
arc. Restricting a rank-zero or rank-one completion to these five vertices
therefore gives a contradiction.

This obstruction is independent of `A`, of the reverse order, and of the
diagonal. Congruence preserves the rank. It applies to both `n=45` and
`n=47`, so their complete required rank ranges are respectively `2..90`
and `2..94`.

### Combining rank bands

For every required `d`, choose a proved integer upper term `B_d`. Terms
from different validated refinements can be combined, and the minimum of
several valid terms for the same `d` is still valid. The final sum must
include each rank exactly once and use the same `n,g` throughout.
Different rank bands must use the same exact denominator (2).

For the present run the intended disjoint coverage is:

| Target | Required coverage |
|---|---|
| `n45,g1` | `2..69`, `70..72`, `73..77`, `78..82`, `83..90` |
| `n47,g2` | `2..73`, `74..78`, `79..94` |

The final reproduction record must confirm completion of every band or
replace it by explicitly listed valid earlier per-rank terms. A partial
log does not supply missing terms. Threshold shortcuts retain a valid
earlier bound for every small cell; they do not justify omitting a rank.

## 3. Exact parameter-family and probability statements

If the complete integer sum satisfies `B_(n,g) < D_n`, then at least

`D_n - B_(n,g)`                                        (3)

admissible matrices produce a reverse dijoin with

`tmr(R_A -> L_A) >= n+g`,
`inv(R_A -> L_A) >= n+g`.                              (4)

For uniform sampling from the actual admissible family of size `G_n`,

`P(success) >= 1-B_(n,g)/G_n >= 1-B_(n,g)/D_n`.          (5)

Thus (3) and (5) remain correct despite the conservative denominator.
They describe parameter matrices, or equivalently their distinct graph
Lagrangians. They are not claims of a uniform distribution on tournament
isomorphism classes.

If a count of distinct *labelled ordered tournament pairs* is desired,
a safe additional consequence is

`ceil((D_n-B_(n,g))/2^n)`.

For a fixed first labelled tournament, the off-diagonal entries of `A`
are fixed and only its `n` diagonal bits remain; therefore a labelled pair
has at most `2^n` parameter preimages. No claim about nonisomorphic pairs
follows from this division alone.

## 4. Consequence at 45 vertices per factor

If the complete `B_(45,1) < D_45` comparison passes, there are tournaments
`L,R`, each on 45 vertices, such that

`tmr(L -> R) <= inv(L -> R) <= 45`,
`tmr(R -> L) >= 46`, `inv(R -> L) >= 46`.

Both invariants therefore exhibit strict directional asymmetry. This
comparison does not assert that the forward values are exactly 45, that
the reverse values are exactly 46, or that 45 is minimal.

## 5. Consequence at 47 vertices per factor

For any two factors, reversing the dijoin changes a fixed-order
decycling matrix by the rank-at-most-two cross-factor cut matrix.
Therefore the two tournament minimum ranks differ by at most two.

For inversion number, invert all vertices of the first factor and then
all vertices of the second factor. This changes `L -> R` into the complete
reversal of `R -> L`. Complete reversal preserves inversion number,
because it reverses the final acyclic order as well. Hence the inversion
numbers in the two directions also differ by at most two.

If the complete `B_(47,2) < D_47` comparison passes, (1) and (4) give

`49 <= tmr(R -> L) <= tmr(L -> R)+2 <= inv(L -> R)+2 <= 49`.

All terms in this chain are equal, and the inversion-number gap bound
then gives the exact conclusions

`tmr(L -> R)=inv(L -> R)=47`,
`tmr(R -> L)=inv(R -> L)=49`.

These are finite existence statements and positive parameter-family
counts. They do not provide explicit adjacency lists, a minimum-order
claim, or another independent solution of the original conjecture.
