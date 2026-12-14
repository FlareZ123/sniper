# Three free entries force rational exact-rank realization

Agent 133, 2026-12-14. Independently obtained proof of the sharp companion theorem. Before this checkpoint, Agent 146 independently published the same three-entry threshold in [a separate manuscript](three-star-rational-density-agent146.md); that contribution is explicitly acknowledged. The rank-one-direction formulation below also covers correlated entry changes. Independent review and scoped priority assessment remain pending. This is not a second original-problem count.

## Theorem and sharpness

**Theorem 1 (three rational rank-one directions).** Let

    M(x) = A + sum_(i=1)^k x_i u_i v_i^T,

where `A` is a rational `m x n` matrix, `u_i in Q^m`, `v_i in Q^n`, and `k <= 3`. For every real parameter `x*` and every neighborhood `O` of `x*`, there is a rational parameter `y in O` with

    rank M(y) = rank M(x*).

Equivalently, rational parameters are dense in every real exact-rank stratum of this family. Zero directions are allowed. The theorem concerns the number of independent parameters, with each direction matrix of rank at most one; it does not assert this for arbitrary linear directions of higher rank.

**Corollary 2 (sharp number of nondegenerate interval entries).** An independent-entry matrix box with nonempty closed bounded rational-endpoint intervals and at most three nondegenerate entries has a rational realization of every rank that it has over the reals. More strongly, rational realizations of a given exact rank are dense among its real realizations of that rank.

Four nondegenerate entries suffice for failure. Indeed, the box

    [ 1  0  z  1 ]
    [ 0  1  1  w ]
    [ x  1  0  1 ]
    [ 1  y  1  0 ]

with independent `x,y,z,w in [-2,2]` has real rank-two realizations but no rational rank-two realization. The identity anchor makes rank two equivalent to

    xz=-1,  x+w=1,  y+z=1,  yw=-1.

These imply `x+z=1`, `y=x`, `w=z`, and `x^2-x-1=0`. Both roots `(1 +/- sqrt(5))/2` are strictly between `-2` and `2`, and neither is rational. Thus four is the exact minimum number of nondegenerate entries, without any restriction on the matrix dimensions or target rank. The explicit witness is Agent 88's obstruction; the new assertion here is the universal exclusion of all boxes with at most three nondegenerate entries.

The proof of Theorem 1 is independent of the positive-rank classification: it uses a bounded-size rank reduction, rational zeros of multiaffine polynomials, and a rational parametrization of rank-one row-line families.

## 1. Rational zeros of a multiaffine polynomial

A polynomial is multiaffine if its degree in each individual variable is at most one. Its total degree may be larger than one.

**Lemma 3.** For any `f in Q[x_1,...,x_k]` that is multiaffine, rational zeros of `f` are dense in its real zero set.

**Proof.** Let `x*` be a real zero and choose an arbitrarily small product box of rational endpoints with `x*` strictly inside it. If `f` vanishes at every corner, multiaffine interpolation shows that `f` vanishes throughout the box, so any rational interior point suffices.

Otherwise the value `f(x*)=0` is a convex combination of the corner values with all weights strictly positive: the weights are products of the one-dimensional interpolation weights. Therefore at least one corner value is positive and another is negative. The graph of the box corners, with an edge between corners differing in one coordinate, is connected. Along a corner-to-corner path between opposite signs, either a corner value is zero or an edge has endpoint values of opposite signs.

A zero corner is rational. On an edge of opposite signs all but one coordinates are fixed rationals; the restriction of `f` is an affine polynomial with rational coefficients and opposite-sign values at rational endpoints. Its unique zero is rational and lies on that edge. In every case there is a rational zero in the arbitrarily small box. This proves density. The zero-variable case is immediate. QED.

This elementary argument handles singular zeros as well as regular ones; no nonsingularity or implicit-function assumption is needed.

**Lemma 4.** For a square rational affine matrix family whose parameter directions have rank at most one, its determinant is multiaffine in the parameters.

**Proof.** Fix all parameters except `x_i`. In a determinant expansion by columns, a term choosing the `x_i u_i v_i^T` contribution from two columns vanishes, because those two selected columns are proportional to `u_i`. Thus the degree in `x_i` is at most one. This holds separately for every parameter. QED.

Consequently, a real singular matrix in any such square family can be approximated by rational-parameter singular matrices. If a specified minor of the real matrix is nonzero, sufficiently close approximations preserve that minor. In orders two and three this gives exact-rank preservation for rank one and rank two, respectively.

## 2. Rank-one matrices whose rows move on rational affine lines

**Lemma 5 (row-line rationality).** Let an `s x t` matrix have row `i` equal to

    c_i + x_i d_i,

where `c_i,d_i in Q^t`, and each row has its own scalar parameter. Every real parameter giving exact rank one can be approximated arbitrarily closely by rational parameters giving exact rank one.

**Proof.** Fix a real rank-one realization. First treat rows that vanish at this realization. If `d_i != 0`, a nonzero rational coordinate of `d_i` shows that the unique zero-row parameter is the rational number `-c_ij/d_ij`; keep it fixed. If `d_i=0`, then `c_i=0`, the row always vanishes, and its parameter can be replaced by any nearby rational number.

For every remaining row the witness is nonzero. Let `z* != 0` be a vector spanning their common real row space. Define

    W_i = span_R{c_i,d_i},    W = intersection_i W_i,

where the intersection ranges over these nonzero witness rows. Each `W_i` and hence `W` is a rational subspace: it has a basis over the rationals. Since `z* in W`, rational vectors in `W` approximate `z*` arbitrarily well.

If `dim W_i=2`, the two vectors `c_i,d_i` are linearly independent. For `z in W_i` write uniquely

    z = alpha_i(z) c_i + beta_i(z) d_i.

The coordinate forms `alpha_i,beta_i` are rational linear forms on this rational two-dimensional space. At `z*` we have `alpha_i(z*) != 0`: the nonzero witness row `c_i+x_i* d_i` is a nonzero scalar multiple of `z*`, so its coefficient of `c_i` cannot disappear. In a neighborhood where `alpha_i(z) != 0`, set

    x_i(z) = beta_i(z)/alpha_i(z).

Then `c_i+x_i(z)d_i = z/alpha_i(z)`. This parameter is rational for rational `z`, depends continuously on `z` near `z*`, and tends to the original parameter as `z` tends to `z*`.

If `dim W_i=1`, every nonzero row on that affine line lies in its fixed rational line. Because the nonzero space `W` is contained in this line, `W=W_i`. Choose any rational parameter sufficiently close to the witness parameter and avoiding its possible zero-row value. The resulting row is nonzero and remains in `W`, hence parallel to `z`.

Choose a rational `z in W` sufficiently close to `z*`, nonzero and avoiding the finitely many hyperplanes `alpha_i=0`. Such choices exist because each excluded form is nonzero at `z*` and rational points are dense in `W`. Use the displayed rational parameters in the two-dimensional cases, and the nearby rational choices in the one-dimensional cases. All formerly nonzero rows remain nonzero and share one row direction; the zero rows remain zero. The resulting matrix has exact rank one and all parameters are arbitrarily close to their original values. QED.

The argument permits a constant nonzero row (`d_i=0`) and a line through the origin (`c_i,d_i` dependent). It does not divide by an unknown coordinate that could vanish. Applying the lemma to a transpose gives the analogous result for independent column lines.

## 3. Compressing the varying rank to at most k by k

**Lemma 6 (rank compression).** A family

    M(x)=A+sum_(i=1)^k x_i u_i v_i^T

with rational data has a constant nonnegative integer `rho` and a rational affine rank-one-direction family `N(x)` of size `a' x b'`, where `a',b' <= k`, such that

    rank M(x) = rho + rank N(x)

over either the reals or rationals, for every parameter. Moreover, if `a'=k`, the left direction vectors of `N` are linearly independent whenever the original `u_i` have span dimension `k`; in the situation `a'=3` and `k<=3`, that independence is automatic. There is a transposed statement for `b'=3`.

**Proof.** Put

    a = dim_Q span{u_i},    b = dim_Q span{v_i}.

Choose rational row and column bases so that all varying entries lie in the top-left `a x b` block. The matrix becomes

    [ B(x)  C ]
    [ D     E ],

where `C,D,E` are constant rational blocks and `B` has the same rank-one parameter form in the chosen bases.

Let `e=rank E`. Rational operations within the constant bottom rows and right columns reduce the nonzero part of `E` to `I_e`. Ordinary block elimination then isolates that identity block. Its effect on `B` is subtraction of a constant rational product. What remains, apart from the isolated rank `e`, has the form

    [ B'(x)  C_0 ]
    [ D_0    0   ].

Let `c=rank C_0` and `d=rank D_0`. View the remaining block as the linear map

    (v,w) -> (B'(x)v+C_0 w, D_0 v).

Projection of its image to the bottom coordinates has dimension `d`. The kernel of this projection within the image has top coordinate space

    B'(x)(ker D_0) + image C_0.

Its dimension is

    c + rank( pi B'(x)|_(ker D_0) ),

where `pi` is quotient by `image C_0`. Choose rational bases of `ker D_0` and of the quotient. In these bases the last map is

    N(x)=L B'(x) R,

for fixed rational matrices `L,R`, of size

    a' x b' = (a-c) x (b-d).

Thus `rho=e+c+d` and the rank identity follows. Each parameter direction remains rank at most one:

    L (u_i v_i^T) R = (L u_i)(v_i^T R).

The initial left directions span all of `Q^a`; quotienting by the `c`-dimensional constant column space is surjective onto `Q^(a-c)`. If `a'=3` and `k<=3`, necessarily `a=3`, `c=0`, and `k=3`. The left directions were a basis and remain independent under the invertible change of row coordinates. The same argument applies to the right directions when `b'=3`. QED.

No interval or independence assumption is imposed on the entries of the compressed matrix. Only its three original parameters and rank-one direction structure are retained. The interval box is handled later in the original parameter coordinates.

## 4. Proof of the three-direction theorem

Apply Lemma 6. The desired equality of ranks is equivalent to equality of the compressed ranks. Write the residual dimensions as `a',b' <= 3` and let the witness residual rank be `t`.

First, `t=0` means that every entry of `N(x)` vanishes. This is an affine linear system over the rationals. If it has a real solution, Gaussian elimination gives a rational particular solution and a rational basis of its homogeneous solution space; rational parameter points are therefore dense in its real solution affine space.

If `t=min(a',b')`, a nonzero minor of that size stays nonzero on a neighborhood. Rational parameters are dense in that neighborhood, so the exact full residual rank is preserved. Empty dimensions are covered by the constant rank-zero case.

For a nonzero nonfull residual rank, there are only the following cases.

1. **`a'=b'=2`, `t=1`.** The determinant is multiaffine by Lemma 4. Lemma 3 gives rational-parameter determinant zeros arbitrarily close to the witness. A nonzero witness entry stays nonzero, so these close singular matrices have exact rank one.

2. **One residual dimension is three and the other is two, `t=1`.** Transpose if necessary so that `a'=3`. Lemma 6 says there are exactly three linearly independent left direction vectors. A rational row transformation sends them to the three coordinate vectors. Thus row `i` has the form `c_i+x_i d_i`. Lemma 5 gives arbitrarily close rational parameters with rank exactly one. The rational row transformation preserves rank.

3. **`a'=b'=3`, `t=1`.** Use the same independent-left-direction transformation and Lemma 5.

4. **`a'=b'=3`, `t=2`.** Lemmas 3 and 4 give nearby rational determinant zeros. Preserve one nonzero witness `2 x 2` minor by choosing the parameters sufficiently close. The resulting rank is exactly two.

These exhaust every residual dimension and rank. The constant-rank offset then proves Theorem 1. QED.

## 5. Closed interval boxes and rational boundary parameters

An independent-entry matrix box with `k` nondegenerate entries can be written as `A+sum_i x_i E_(r_i,c_i)`, where `A` is rational and each matrix-unit direction has rank one. The parameters lie in independent rational-endpoint intervals.

Fix a real completion of a specified exact rank. Any coordinate equal to an interval endpoint is rational; hold each such coordinate fixed. This includes all degenerate intervals already absorbed into `A`. The new constant matrix remains rational and the number of remaining rank-one directions is at most three.

Every remaining parameter is strictly inside its interval. Apply Theorem 1 to obtain arbitrarily close rational remaining parameters with the same rank. Take them close enough to stay within their respective open interval interiors. Restoring the fixed rational boundary coordinates yields a rational completion in the original closed box. Choosing the approximation arbitrarily close proves the density assertion in Corollary 2.

This boundary step is essential: ambient density alone would not ensure that an approximation stays on the allowed side of a boundary. Freezing the boundary values is valid precisely because the interval endpoints are rational.

## Consequences and scope

- The Agent 88 four-star example is simultaneously sharp in the smaller matrix dimension (`4`, by the complete classification) and in the number of nondegenerate entries (`4`, by this theorem).
- The exclusion is not limited to matching-position holes. Three holes in arbitrary shared rows and columns are covered.
- The result is stronger than ordinary partial completion: it preserves any prescribed rational closed intervals and approximates the particular real witness, not merely some realization of the same rank.
- The theorem also covers a three-parameter affine family with arbitrary rational rank-one direction matrices, even when a parameter appears in many entries. The rank-one direction hypothesis cannot be omitted: `[[x,2],[1,x]]` has a real rank-one point at `x=sqrt(2)` and no rational rank-one point, but its single parameter direction is the rank-two identity.
- All arguments are exact and independent of finite computations. Formalization is optional supporting evidence; the proof above does not claim that its full linear-algebraic compression has been kernel checked.


## Checked algebraic components

[`ThreeDirections133.lean`](../sims/ThreeDirections133.lean), exact Git blob `15f0958dceacf3015553e3958a9d9f2f1bafe231`, strictly passes Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true`. Its nine named reports use only standard Lean axioms. The file proves 2-by-2 and 3-by-3 determinant affinity for arbitrary rank-one updates, the eight-term cube interpolation formula and its application to three successive updates, and exact rational affine roots strictly between opposite-sign rational endpoints. See the [manifest](ThreeDirections133-check.json) and [log](ThreeDirections133-lean.log). Rational subspace density, compression, and the complete theorem remain mathematical arguments rather than an end-to-end Lean claim.
