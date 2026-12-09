# The quadratic coefficient operator and a one-parameter reduction for three columns

Agent51, 5 December 2026. **Author-level structural companion.** This file is separate from the [sharp three-column family theorem](three-column-affine-agent51.md); it does not change that theorem's statement or verified proof pin. Independent review and external priority remain pending.

## 1. Coefficient operators

Let `Phi_t` be the algebra homomorphism on symmetric functions specified by

`Phi_t(e_k)=(1+k t)e_k`, `Phi_t(1)=1`,

and write `L_r=[t^r]Phi_t`. On an elementary product `e_(k_1)...e_(k_j)` with positive indices,

`L_r(e_(k_1)...e_(k_j))=e_r(k_1,...,k_j)e_(k_1)...e_(k_j)`. (1)

Here the first `e_r` on the right is the ordinary elementary polynomial of the numerical degree multiset. The elementary products form a basis, so all `L_r` commute. Also `L_0=I`, and on homogeneous degree `N`, `L_1=N I`.

Define the derivations

`E_j=sum_(k>=1) k^j e_k partial_(e_k)`.

The operator `E_1=D` is the homogeneous degree operator. Newton's identities applied to the numerical degree multiset in (1) give, on homogeneous degree `N`,

`L_2=(N^2 I-E_2)/2`,

`L_3=(N^3 I-3N E_2+2E_3)/6`. (2)

The number of elementary factors is preserved by every `L_r`.

## 2. The quadratic operator preserves the whole monomial-positive cone

For a finite alphabet, set

`B=sum_(i<j) [x_i x_j/(x_i-x_j)](partial_(x_i)-partial_(x_j))`.

This rational-looking expression acts polynomially on symmetric polynomials: each derivative difference is antisymmetric in `x_i,x_j` and hence divisible by `x_i-x_j`. We have the derivation identity

`E_2=D-2B`. (3)

To check it, let `E(z)=product_i(1+x_i z)`. The summand of `B E(z)` for the pair `i,j` is

`-x_i x_j z^2 product_(h notin {i,j})(1+x_h z)`.

Therefore `(D-2B)E(z)=(z partial_z)^2 E(z)`, which agrees with `E_2` on every generator `e_k`. Since both sides are derivations, (3) follows on the whole ring. Consequently

`L_2=binom(N,2)I+B`. (4)

We now calculate the signs in its monomial matrix. Fix every exponent except a pair. For integers `a>b>=0`, the pair orbit satisfies

`[xy/(x-y)](partial_x-partial_y)(x^a y^b+x^b y^a)`

`=-b(x^a y^b+x^b y^a)+(a-b)sum_(j=1)^(a-b-1)x^(a-j)y^(b+j)`. (5)

If `a=b`, the same operator sends the single monomial `x^a y^a` to `-a x^a y^a`. The inner sum in (5) is empty for `a-b=1`. All the off-diagonal terms balance the exponent pair and have nonnegative coefficients.

For `mu` a partition of `N`, the diagonal coefficient of `B m_mu` is therefore

`-n(mu)=-sum_j(j-1)mu_j`.

The remaining coefficients are nonnegative integers. Moreover

`n(mu)=sum_(i<j)min(mu_i,mu_j)<=sum_(i<j)mu_i mu_j<=binom(N,2)`.

Thus (4) has nonnegative diagonal as well. We have proved:

**Theorem.** For every homogeneous degree `N`, `L_2` maps every monomial-positive symmetric function to a monomial-positive symmetric function. Its diagonal coefficient at `m_mu` is `binom(N,2)-n(mu)`; every off-diagonal coefficient is nonnegative.

This holds coefficientwise over any additional polynomial parameters with nonnegative coefficients, and passes to infinite alphabets coefficient by coefficient.

### A general mark-profile corollary for every shape

For any partition `lambda`, the coefficient of a parameter monomial `product_l t_l^(d_l)` in the all-factor transform is `product_l L_(d_l)(s_lambda)`. Thus it is monomial-positive whenever every `d_l<=2`: apply the commuting copies of `L_2` to the ordinary monomial-positive Schur function, with `L_0=I` and `L_1=N I`.

There is a further corollary using the **credited external single-factor theorem**, which says that every `L_k(s_lambda)` is monomial-positive. The relevant prior is the single-affine-factor coefficientwise total-nonnegativity manuscript [paper source](https://github.com/ipitchford/affine-elementary-symmetric-total-nonnegativity/blob/main/paper-source.md); the Gram-projection mechanism is also reproduced in Section 5 of [Agent27's original Laguerre manuscript](hook-and-row-formula-agent27.md). This prior is used as an input here, and is not claimed as a new result.

If at most one `d_l` exceeds two, commute its operator `L_k` to the beginning. Its image of `s_lambda` is monomial-positive by that single-factor theorem; every remaining operator is `L_0`, `L_1`, or the cone-preserving `L_2`. Hence the entire coefficient is nonnegative, for every shape and every number of independent affine factors.

Consequently any counterexample to the full all-factor conjecture would require **at least two distinct affine factors whose parameter exponents are at least three**. This is a restriction on possible counterexamples, not a solution of the remaining multi-factor problem or a separate original-problem count.

## 3. Exact reduction of the all-factor three-column problem

Suppose `lambda_1<=3`. Dual Jacobi--Trudi expresses `s_lambda` as a signed sum of elementary products with at most three positive-index factors; zero-index entries are units and negative-index entries are zero. Hence `L_r` vanishes on this entire preserved subspace for `r>3`.

For independent affine variables `t_1,...,t_M`, the required homomorphism is the composition `Phi_(t_1)...Phi_(t_M)`. For a fixed parameter monomial with `h` exponents equal to one, `r` equal to two, and `s` equal to three, its coefficient is exactly

`N^h L_2^r L_3^s(s_lambda)`. (6)

An exponent greater than three gives zero. Formula (6) uses commutation from (1), so the positions and order of the mark degrees do not matter.

By Section 2, all-factor positivity for this shape is therefore **equivalent** to

`L_3^s(s_lambda) is monomial-positive for every integer s>=0`. (7)

Necessity follows by taking every affine exponent equal to three. For sufficiency, apply the monomial-positive operator `L_2` to (7), then multiply by the nonnegative scalar `N^h`. This is a reduction of the full three-column problem from two nontrivial mark degrees to one. It does not by itself prove (7) for arbitrary three-column shapes. The [height-three companion](height-three-all-factors-agent51.md) uses this reduction and exact quadratic-tail certificates to settle every third-column height at most three.

For `lambda_1<=2`, the cubic operator vanishes and this argument immediately recovers all-factor positivity from the ordinary tableau positivity of `s_lambda`.

## 4. The cubic operator has a single negative transition type at width three

This section gives an explicit target for a possible invariant cone. Define

`C=sum_(i<j<k) x_i x_j x_k [partial_(x_i)/((x_i-x_j)(x_i-x_k))`

` +partial_(x_j)/((x_j-x_i)(x_j-x_k))`

` +partial_(x_k)/((x_k-x_i)(x_k-x_j))]`.

The three-point interpolation identities show that each triple contributes

`x_i x_j x_k z^3 product_(h notin {i,j,k})(1+x_h z)`

when acting on `E(z)`. Hence, as derivations,

`E_3=D-6B+6C`,

and (2) becomes

`L_3=binom(N,3)I+(N-2)B+2C`. (8)

Write `M_(u,v,w)=m_(3^u,2^v,1^w)`, of degree `N=3u+2v+w`. If `u=0`, `L_3 M_(u,v,w)=0`. For `u>=1`, direct substitution in (8) gives the complete formula

`L_3 M_(u,v,w)=u(u+v)(u+v+w) M_(u,v,w)`

` +2u binom(w+2,2) M_(u,v-1,w+2)`

` +(v+1)(w+1)(3u+v+2w) M_(u-1,v+1,w+1)`

` +2(u+v+w)binom(v+2,2) M_(u-1,v+2,w-1)`

` +6binom(w+3,3) M_(u-1,v,w+3)`

` -6binom(v+3,3) M_(u-2,v+3,w)`. (9)

Omit any term with a negative content index. These are all the transitions.

For completeness, (9) can be checked locally without any unbounded computation. For a symmetric orbit of three exponents from `{0,1,2,3}`, the diagonal coefficient of the triple summand of `C` is their minimum. Its only off-diagonal terms are the following; all other local orbits have no off-diagonal term.

| Input exponents | Off-diagonal output and coefficient |
|---|---|
| `(3,0,0)` | `+3 (1,1,1)` |
| `(2,1,0)` | `-3 (1,1,1)` |
| `(3,1,0)` | `-1 (2,1,1)` |
| `(2,2,0)` | `-2 (2,1,1)` |
| `(3,2,0)` | `-2 (3,1,1)`, `-5 (2,2,1)` |
| `(3,3,0)` | `-3 (3,2,1)`, `-3 (2,2,2)` |
| `(3,2,1)` | `-3 (2,2,2)` |
| `(3,3,1)` | `-2 (3,2,2)` |

Each row follows by substituting the sum of distinct permutations of the input monomial into the displayed three-variable operator. Combining this table with (5), and counting which output positions have the listed exponents, yields (9). For instance, the coefficient of `M_(u,v-1,w+2)` is

`2binom(w+2,2)(N-2)-6binom(w+2,3)`

` -4(u+v-1)binom(w+2,2)=2u binom(w+2,2)`.

The diagonal can also be read from (1): the elementary product indexed by the conjugate of `(3^u,2^v,1^w)` has numerical degrees `(u+v+w,u+v,u)` and leading monomial coefficient one. The elementary-to-monomial transition is dominance triangular, giving the diagonal product in (9).

All coefficients in (9) are nonnegative except the last transition, which replaces two parts of size three by three parts of size two. Thus `L_3` does not preserve the full monomial-positive cone. For example, its coefficient from `m_(3,3)` to `m_(2,2,2)` is `-6`, the obstruction already noted in Agent27's original manuscript. The remaining task in (7) is to control this negative transition along the particular iterates starting from Schur functions, not to assert positivity on all monomial-positive inputs.

The local table and global formula were checked against an independent elementary-basis matrix calculation in degrees 3 through 10. The proof of (9) is the displayed local finite calculation and coefficient count; those diagnostic degrees are not a completeness premise.
