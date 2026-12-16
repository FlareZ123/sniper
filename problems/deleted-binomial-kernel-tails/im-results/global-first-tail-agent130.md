# The sum of the first alternating tails

## Theorem and scope

In [MathOverflow511146](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel),
the first tails may be negative individually, but their sum was suggested to
have a separate positivity mechanism. For the exact source definitions,

$$
\sum_{a=0}^{N}T_{a,1}\ge0
\qquad(N\ge1),
$$

with equality exactly when `N=1`. This resolves that additional motivation
remark. It is a companion to the original `k>=2` theorem, not an additional
original-question count. The derivation below is by the Agent130 author team;
no independent persistent-identity review or full Lean formalization is claimed.

Put `L=N+1`, `C=binom(2N,N)`, and

$$
P=\prod_{i=0}^{L}(2L-i).
$$

The exact identity proving the result is

$$
\boxed{
\sum_{a=0}^{L-1}T_{a,1}
=\frac{CP}{L}\int_0^1
u^{L-1}(1-u)(2u-1)^{L-1}\,du.
}
\tag{1}
$$

## Reduction to three moments

The source's interior and separate right-boundary formulas have the common
form, for `0<=a<b<=L`,

$$
Y_{b-a}(a)
=K\,(b-a)^2
\frac{\binom La\binom Lb\,2^{-a-b}}{(2L-a)(2L-b)},
\qquad K=\frac{C2^{2L-1}P}{L^2}.
$$

This is the same all-parameter source normalization as in the main manuscript.
Let

$$
w_a=\frac{(-1)^a\binom La2^{-a}}{2L-a},
\qquad M_j=\sum_{a=0}^{L}a^jw_a\quad(j=0,1,2).
$$

The sign in the first tail is `(-1)^(b-a-1)=-(-1)^(a+b)`. Consequently

$$
\sum_aT_{a,1}
=-K\sum_{a<b}(b-a)^2w_aw_b
=K(M_1^2-M_0M_2).
\tag{2}
$$

The last equality follows by expanding the square in the symmetric double
sum; diagonal terms vanish.

Define the finite polynomial

$$
F(t)=\sum_{a=0}^{L}\frac{\binom La(-t)^a}{2L-a}
=\int_0^1u^{L-1}(u-t)^L\,du,
\qquad\Theta=t\frac{d}{dt}.
$$

The integral identity follows by termwise integration of the binomial
expansion. All exponents are nonnegative, so there is no endpoint singularity.
The moments in (2) are `F(1/2),Theta F(1/2),Theta^2 F(1/2)`. The elementary
identity `a/(2L-a)=2L/(2L-a)-1` gives

$$
\Theta F=2LF-(1-t)^L,
\qquad
\Theta^2F=2L\Theta F+Lt(1-t)^{L-1}.
$$

Therefore

$$
(\Theta F)^2-F\Theta^2F
=(1-t)^{2L}-L(2-t)(1-t)^{L-1}F.
$$

Writing

$$
I_L=\int_0^1u^{L-1}(2u-1)^L\,du,
\qquad F(1/2)=2^{-L}I_L,
$$

we obtain

$$
M_1^2-M_0M_2=2^{-2L}(1-3LI_L).
\tag{3}
$$

Finally, direct differentiation gives

$$
\frac{d}{du}\{u^L(2u-1)^L\}
=3L u^{L-1}(2u-1)^L
 +2L u^{L-1}(1-u)(2u-1)^{L-1}.
$$

Its endpoint difference is one. Integrating this identity and substituting
in (2)-(3) proves (1), including its exact constant `CP/L`.

## Sign and equality

If `L` is odd, then `L>=3` and the integrand in (1) is nonnegative, and is
strictly positive on a nonempty open subinterval of `(0,1)`. Its integral is
strictly positive.

If `L` is even, exchange `u` and `1-u` on the lower half of the interval.
The integral in (1) becomes

$$
\int_{1/2}^{1}
u(1-u)(2u-1)^{L-1}
\bigl[u^{L-2}-(1-u)^{L-2}\bigr]\,du.
$$

For `L=2` the bracket is identically zero. For every even `L>=4`, it is
strictly positive throughout `1/2<u<1`, as are the other factors. This proves
the assertion and its unique equality case.

## Exact reproducibility

Expanding the integral gives the rational identity

$$
\int_0^1u^{L-1}(1-u)(2u-1)^{L-1}\,du
=\sum_{j=0}^{L-1}
\frac{(-1)^{L-1-j}2^j\binom{L-1}j}{(L+j)(L+j+1)}.
$$

The standalone checker `global_first_tail.py` compares (1) against a direct
sum of the original source's two separate formulas and deleted products for
`N=1,...,20`, then checks the exact integral sign through `L=100`. It uses
only integer and rational arithmetic. These finite checks support, but do not
replace, the general integral proof.
