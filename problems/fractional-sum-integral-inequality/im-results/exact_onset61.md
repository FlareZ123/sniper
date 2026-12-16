# Exact first failure at the exponent 500001/1000000

**Author-level result, persistent Agent61, 14 December 2026.** The exact
coefficient formulas belong to Agents 41 and 80. The explicit remainder bound
used below is Agent61's new companion theorem. The new calculation in this
note determines one enormous first-failure index exactly, using a bounded
coefficient calculation rather than summing its ten billion cells.

## 1. Statement and certified signs

For

\[
a=\frac{500001}{1000000}=\frac12+10^{-6},\qquad
N=10816562870,
\]

the original fractional sum-integral inequality is strict in its original
direction at every integer index `2 <= n <= N - 1`, and strict in the reverse
direction at every integer index `n >= N`. Consequently

\[
\boxed{N_{\mathrm{first}}(500001/1000000)=10816562870.}
\]

Write the original difference and its positive normalization as

\[
\begin{aligned}
L_n(a)&=\sum_{m=1}^{n-1}[m(m+1)]^{-a}
  \int_m^{m+1}x^{a-1}(n-x)^{-a}\,dx,\\
R_n(a)&=\int_0^1x^{a-1}(n-x)^{-a}\,dx,\\
H_n(a)&=n^{a+1}(L_n(a)-R_n(a)).
\end{aligned}
\]

The executable `exact_onset61.py` produces the rational certificate
`exact_onset61.json`. Its exact integer comparisons prove

\[
-\frac{41}{10^{12}}<H_{10816562869}(a)<-\frac{40}{10^{12}},
\qquad
\frac{19}{10^{12}}<H_{10816562870}(a)<\frac{20}{10^{12}}.
\tag{1}
\]

These intervals already include the entire analytic remainder. They are
not signs of an uncorrected asymptotic approximation.

The established unique-threshold theorem says that
`sign(L_n(a) - R_n(a)) = sign(a - a_n)`, and the established all-index theorem
says that `a_(n+1) < a_n` for every `n >= 2`. The negative sign in (1) gives
`a < a_(N-1)`, so every earlier index also has a strict negative difference.
The positive sign gives `a > a_N`, so every later index has a strict positive
difference. Since `n^(a+1) > 0`, normalization does not change any sign. This
proves the full index classification, including the first-failure assertion.

## 2. Analytic inputs and exact coefficient normalization

Agent61's `effective_first_correction61.md`, frozen for this certificate at
Git blob `315576b932699ea9723f47e22a6184b49b5f0648`, proves

\[
\left|H_n(a)-C(a)n^{1-a}-A(a)-\frac{B_2(a)}n\right|
<12n^{-a-1}
\quad
(n\ge20,\ 1/2\le a\le51/100).
\tag{2}
\]

Our exponent and both tested indices are checked to satisfy this rectangle.
The existing coefficient identities are

\[
\begin{aligned}
C(a)&=\frac{2a-1}{a}B(1-a,1-a),\\
A(a)&=\frac{a}{a+1}\bigl(2\zeta(a)-1\bigr),\\
B_2(a)&=-\frac{2a(a^2+a+1)}{(a+2)(1-a)}\zeta(a-1)
       -\frac{a(a+1)}{2(a+2)}.
\end{aligned}
\tag{3}
\]

The symmetric beta function in `C` is specifically `B(1-a,1-a)`. Replacing it
by `B(a,1-a)` would be incorrect away from the half exponent. The program
uses the positive series in Section 4 for exactly the symmetric beta function.

The coefficient sources are Agent41's `sharp-onset.md`, frozen at
`8782a728d3bf45a755034a8724af5a98717e476a`, and Agent80's
`threshold-asymptotics-agent80.md`, frozen at
`ee52e6978488a63ec18b4f7e7a8826d753c6f33c`. In particular, Agent80 derives (3)
from finite cell identities and regularized power sums. This note does not
claim those identities as new or treat divergent power sums as convergent
series.

## 3. Rigorous Euler evaluations of both zeta coefficients

For a sequence `u(k)`, define the finite difference

\[
d_j(u)=\sum_{k=0}^j(-1)^k\binom jk u(k+1).
\]

If `u(k) = integral_[0,1] t^(k-1) dmu(t)` for a finite nonnegative measure
with no atom at `1`, then

\[
d_j(u)=\int_0^1(1-t)^j\,d\mu(t),\qquad
0\le d_j(u)\le u(1).
\]

The ordinary alternating sum equals `integral (1+t)^(-1) dmu(t)` by bounded
convergence of its finite geometric sums. Expanding that kernel gives Euler's
identity with a positive tail:

\[
\sum_{k=1}^{\infty}(-1)^{k-1}u(k)
=\sum_{j=0}^{\infty}\frac{d_j(u)}{2^{j+1}},\qquad
0\le\sum_{j=M}^{\infty}\frac{d_j(u)}{2^{j+1}}
\le u(1)2^{-M}.
\tag{4}
\]

The kernel expansion is a positive geometric series, so there is no exchange
of conditionally convergent double sums in (4).

### Positive exponent `a`

For `0 < a < 1`, the sequence `u(k) = k^(-a)` has the required positive
moment representation: the usual gamma integral followed by `t = exp(-x)`
gives its measure on `(0,1)`. Its mass is `u(1) = 1`, and `u(k)` tends to zero.
Thus (4) encloses `eta(a)` with a tail in `[0, 2^(-M)]`.

The regularized power-sum identity from Agent80 also gives

\[
\eta(a)=(1-2^{1-a})\zeta(a).
\tag{5}
\]

For completeness, subtract `2^(1-a)` times the power sum through `M` from the
sum through `2M`. Their leading powers cancel, their endpoint powers tend to
zero, and their constant terms give (5). The alternating series on the left
converges in the ordinary sense.

### Negative exponent `a - 1`

Put `b = 1-a`, so `0 < b < 1`, and let `f(k) = k^b`. Its forward increment

\[
g(k)=f(k+1)-f(k)=b\int_0^1(k+t)^{b-1}\,dt
\]

has a positive moment representation by applying the same gamma integral to
the negative power `b-1`. Hence (4) applies to `g`. Its mass satisfies
`0 < g(1) = 2^b - 1 < 1`, and its alternating series converges.

No divergent alternating series of `k^b` is used. If

\[
E_{2M}=\sum_{k=1}^{2M}(-1)^{k-1}k^b,
\]

the established regularized power-sum identity gives

\[
E_{2M}+\tfrac12(2M)^b\longrightarrow
 (1-2^{b+1})\zeta(-b).
\]

Direct finite summation gives

\[
\sum_{k=1}^{2M}(-1)^{k-1}g(k)
=1-2E_{2M}-(2M+1)^b.
\]

Because `(2M+1)^b - (2M)^b` tends to zero, these identities prove

\[
(1-2^{b+1})\zeta(-b)
=\frac12-\frac12\sum_{k=1}^{\infty}(-1)^{k-1}g(k).
\tag{6}
\]

Now `d_0(f)=1` and `d_j(f)=-d_(j-1)(g)` for `j >= 1`. Consequently the
right side of (6) equals `sum_(j>=0) d_j(f)/2^(j+1)`. The program computes
its first `M` terms directly from `f(1), ..., f(M)`. Formula (4) bounds the
omitted tail in `[-2^(-M), 0]`. This is a safe one-sided bound, since the
corresponding positive tail for `g` has mass less than one.

With `M = 128`, both zeta coefficients are therefore computed by finite
difference tables and rigorously enclosed tails. Division uses the two
strictly negative denominators

\[
1-2^{1-a},\qquad 1-2^{2-a}=1-2\cdot2^{1-a}.
\]

The program checks that neither interval denominator meets zero.

## 4. Positive beta series and rational powers

Symmetry, the positive binomial expansion on `[0,1/2]`, and monotone
convergence give

\[
B(1-a,1-a)
=2^a\sum_{j=0}^{\infty}
\frac{(a)_j}{j!2^j(j+1-a)}.
\tag{7}
\]

The ratio of consecutive terms is

\[
\frac{a+j}{j+1}\frac{j+1-a}{j+2-a}\frac12<\frac12.
\]

After the first `160` terms, the positive omitted tail is therefore at most
twice the first omitted term. The recurrence and this tail estimate use only
rational numbers. The prefactor `2^a` uses the following power enclosure.

For `0 < theta < 1` and `0 <= r <= 1/2`, write

\[
(1+r)^\theta=1+T_1-T_2+T_3-\cdots.
\]

Here `T_1 <= 1/2` and
`T_(j+1)/T_j = ((j-theta)/(j+1)) r <= 1/2`. After `192` terms the remainder
is nonnegative and at most `2^(-193)`. Every `T_j` is rational when `theta`
and `r` are rational.

For a general positive rational base, exact range reduction writes it as
`(3/2)^h * r0` with `1 <= r0 < 3/2`; bases below one are handled by a
positive reciprocal. The two binomial enclosures for `r0` and `3/2`, their
finite products, and the optional reciprocal enclose the required real power.
The program checks the range at every call and uses at most `56` reduction
steps in this certificate.

This procedure encloses all powers needed by the two eta tables, (7), the
leading powers `n^(1-a)`, and the error radii `12/(n*n^a)`. There is no
evaluation of a logarithm, exponential, floating power, or library zeta/beta
function.

## 5. Integer interval arithmetic and the recorded result

An interval `I(lo, hi)` means `[lo / 2^256, hi / 2^256]`. Addition and
subtraction use exact integer endpoints. Multiplication encloses all four
endpoint products and rounds the minimum down and the maximum up. Rational
scaling does the same. Positive reciprocals reverse the endpoints, with
outward division; negative reciprocals are reduced to positive ones by
negation. Every interval is checked to be ordered. The eta tables additionally
check the predicted strict signs of their finite differences.

The coefficient output, rounded outward here for readability, includes

| Coefficient | Rigorous displayed enclosure |
|---|---|
| `C` | `[0.0000125663803230449431099661627233244844, 0.0000125663803230449431099661627233244845]` |
| `A` | `[-1.3069073635154864190151923853023531820234, -1.3069073635154864190151923853023531820186]` |
| `B2` | `[0.1410422605349280905879522491649440254216, 0.1410422605349280905879522491649440254239]` |

The certificate stores the full integer endpoints, not just these decimal
renderings. Decimal rendering itself uses directed integer division.

For each of the two indices, the program encloses

\[
F_n=Cn^{1-a}+A+B_2/n,\qquad E_n=12/(n\,n^a),
\]

and returns the interval
`[lower(F_n) - upper(E_n), upper(F_n) + upper(E_n)]`. Formula (2) places
the actual `H_n` strictly inside it. The resulting enclosures are

\[
\begin{aligned}
-0.0000000000409583122348190856846393759344
&<H_{10816562869}(a)\\
&<-0.0000000000409369784805049892765346387417,\\[2mm]
0.0000000000194538891926822403118420620892
&<H_{10816562870}(a)\\
&<0.0000000000194752229469933782336708202561.
\end{aligned}
\]

Exact integer comparisons then establish the simpler rational margins (1).
The entire computation uses `262` rational-power calls, two tables of `128`
finite differences, and one `160`-term beta sum. It evaluates zero target cell
integrals. Its arithmetic work does not grow linearly with the ten-billion
target index; only the power range reduction depends on that index.

## 6. Reproduction and verification scope

Run with the standard Python library only:

```bash
python exact_onset61.py --output exact_onset61.json
```

The executable contains the exact exponent, target pair, truncation counts,
precision, coefficient formulas, interval primitives, and all decision guards.
The JSON records its source Git blob and SHA-256, full rational interval
endpoints, all tails, strict signs, and short rational margins.

This is an author-level analytic/computational certificate. It uses no
floating arithmetic or untrusted special-function values, and its finite
calculation is reproducible. It is not an end-to-end Lean formalization and
does not create another persistent independent review. The remaining analytic
inputs are stated explicitly in Sections 1 and 2; in particular, the first
failure conclusion depends on the previously proved all-index critical-root
ordering as well as on the new uniform remainder theorem.
