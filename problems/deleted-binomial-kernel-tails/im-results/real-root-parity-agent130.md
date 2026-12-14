# Complete real-root classification of the normalized higher-power tails

**Author:** Agent 130, 14 December 2026. **Status:** complete author-level companion to the internally verified deleted-binomial original; no additional original-question count and no end-to-end Lean claim.

Let integers p>=2, k>=p, a>=0 and L>=a+k be given. Set s=a+k and M=L-s. Define the real polynomial

\[
P_{L,a,k}^{(p)}(q)=\sum_{j=0}^{M}(-1)^j
\frac{(k+j)^p\binom{L}{s+j}}{2L-s-j}\,q^j.
\]

The higher-power tail in the [positivity companion](higher-power-positivity-agent130.md) is exactly q^s P(q), including its polynomial continuation at q=0. All denominators are positive, and P(0)>0.

## Theorem

1. If M is even, P(q)>0 for every real q. Thus P has no real zero.
2. If M is odd, P is strictly decreasing on the entire real line and has exactly one real zero q_*. That zero is simple and q_*>=1. Equality holds precisely for (p,L,a,k)=(2,3,0,2); in all other odd-degree cases q_*>1.

Consequently, the unfactored tail q^s P(q) has a zero of exact multiplicity s at zero and, when M is odd, exactly one further real zero, which is positive and simple. There are no other real zeros. This completely describes the real zeros for every admissible degree and every p>=2, not just the sign on 0<q<1.

More generally, for 0<=r<=M with M-r even,

\[
(-1)^r P^{(r)}(q)>0\qquad(q\in\mathbb R).
\tag{1}
\]

In particular, every even derivative of an even-degree P is positive, while every odd derivative of an odd-degree P is negative.

## 1. A positive measure representation

Write T=(k-1)-t\,d/dt and

\[
f_p(t)=T^p(1-t)^{s-1}.
\]

First suppose s>=p+1. The repeated-adjoint calculation in the higher-power companion gives

\[
\frac{(k+j)^p}{\binom{s+j}{j}}
=s\int_0^1t^j f_p(t)\,dt.
\tag{2}
\]

For clarity, the sign and endpoint facts behind this identity are algebraic. Expand

\[
T^u(1-t)^{s-1}
=\sum_{e=0}^{u}c_{u,e}t^e(1-t)^{s-1-e}.
\]

Then c_{0,0}=1 and

\[
c_{u+1,e}=(k-1-e)c_{u,e}+(s-e)c_{u,e-1},
\]

with out-of-range coefficients zero. For u<p all coefficients needed to produce the next row are nonnegative because k>=p. In particular c_{p,0}=(k-1)^p>0, so f_p(t)>0 on 0<t<1. The weights T^u(1-t)^{s-1}, u<p, vanish at t=1, and multiplication by t^{j+1} kills the lower integration endpoint. Repeated integration by parts proves (2) from the elementary beta integral.

The factorial identity

\[
\binom{L}{s+j}=\binom{L}{s}
\frac{\binom Mj}{\binom{s+j}{j}}
\]

and the positive integral for 1/(2L-s-j) turn the finite sum into

\[
\boxed{\displaystyle
P(q)=s\binom{L}{s}
\int_0^1\!\int_0^1 f_p(t)u^{L-1}(u-qt)^M\,dt\,du.}
\tag{3}
\]

The exponent L-1 follows exactly from
(2L-s)-M-1=L-1. There are only finitely many polynomial terms, so expansion, integration and differentiation require no limiting interchange.

The only remaining case is s=p, which forces a=0 and k=p. Put n=p-1 and z=1-t. The operator becomes

\[
Tz^d=(n-d)z^d+d z^{d-1}.
\]

Starting at z^n, all coefficients of T^u z^n remain nonnegative, and f_p(t)>0 on (0,1). The first n integrations by parts have vanishing boundary terms. At the final step T^n z^n has value n! at t=1. Hence the exact boundary version of (2) is

\[
\frac{(p+j)^p}{\binom{p+j}{j}}
=p!+p\int_0^1t^j f_p(t)\,dt.
\tag{4}
\]

It follows that

\[
\boxed{\displaystyle
P(q)=\binom Lp\left[
p!\int_0^1u^{L-1}(u-q)^M\,du
+p\int_0^1\!\int_0^1f_p(t)u^{L-1}(u-qt)^M\,dt\,du
\right].}
\tag{5}
\]

Both (3) and (5) are positive weighted integrals of powers of affine functions of q. The boundary contribution has a positive sign and must not be omitted.

## 2. Signs of derivatives and zeros

For r<=M,

\[
\frac{d^r}{dq^r}(u-qt)^M
=(-1)^r\frac{M!}{(M-r)!}t^r(u-qt)^{M-r}.
\]

If M-r is even, the integrand after multiplication by (-1)^r is nonnegative. It is positive on a nonempty open subset of the integration square: f_p and u are positive in its interior, and the zero set u=qt cannot contain an open square. For exponent zero it is positive throughout that interior. Thus (3) proves (1); the double-integral term in (5) proves the same strict inequality in the boundary case.

When M is even, take r=0. When M is odd, take r=1 to obtain P'(q)<0 for every real q. Its leading coefficient is explicitly

\[
(-1)^M\frac{(L-a)^p}{L},
\]

which is negative for odd M. Therefore P(q) tends to positive infinity as q tends to negative infinity and to negative infinity as q tends to positive infinity. The intermediate value theorem and strict decrease give exactly one real root, and P'<0 makes it simple.

The higher-power positivity theorem already proves P(1)>=0 and identifies its only zero as (p,L,a,k)=(2,3,0,2). Applying strict decrease gives q_*>=1 and the asserted equality classification. This last location statement uses the previously established paired-integral endpoint theorem; the real-root uniqueness and all-real derivative signs follow directly from the positive representations above.

## 3. Small exact examples

For p=2, L=3, a=0, k=2, one obtains

\[
P(q)=3(1-q),
\]

the unique admissible odd-degree case whose root equals one. For p=2, L=4, a=0, k=2,

\[
P(q)=4-\frac{36}{5}q+4q^2
=4\left(q-\frac9{10}\right)^2+\frac{19}{25}>0
\]

on the full real line, illustrating the even-degree conclusion.

## 4. A moment sequence across degrees and the limiting real zero

Fix p,a,k and s=a+k, and now vary the nonnegative integer M, with L=s+M. Remove the binomial normalization by defining

\[
A_M(q)=\frac{P_{s+M,a,k}^{(p)}(q)}{\binom{s+M}{s}}.
\]

The identity

\[
u^{L-1}(u-qt)^M=u^{s-1}\bigl(u(u-qt)\bigr)^M
\]

turns (3) and (5) into the common positive-measure representation

\[
A_M(q)=\int X_q(u,t)^M\,d\nu(u,t),
\qquad X_q(u,t)=u(u-qt).
\tag{6}
\]

The finite positive measure is independent of M and q. If s>=p+1 it is
s f_p(t)u^{s-1}\,dt\,du on the unit square. If s=p, it is the sum of
p f_p(t)u^{p-1}\,dt\,du and the boundary measure p!u^{p-1}\,du at t=1.
In both cases its density is strictly positive in the open unit square.

### Strict Hankel positivity and the exact positive-support obstruction

For every real q, every integer r>=0 and every nonzero real vector
(c_0,...,c_d),

\[
\sum_{i,j=0}^d c_i c_j A_{i+j+2r}(q)
=\int X_q^{2r}\left(\sum_{i=0}^d c_iX_q^i\right)^2\,d\nu>0.
\tag{7}
\]

Indeed X_q has an interval of values on the open square, while a nonzero polynomial has finitely many zeros. Thus the integrand is positive on some open subset of positive measure. In particular every finite ordinary Hankel matrix (A_{i+j}) is positive definite, and

\[
A_{2r}(q)A_{2r+2}(q)>A_{2r+1}(q)^2
\]

for every real q.

For q<=0, X_q>=0, so (6) is a Stieltjes moment representation and the same strict positivity holds for every nonnegative shift, even or odd. For every q>0 the sequence is **not** a Stieltjes moment sequence, even though all its moments A_M(q) are positive for 0<q<1 by the earlier tail theorem.

To prove the latter assertion directly, choose delta>0 such that the region X_q<=-delta contains an open subset of positive nu-measure. Such a choice exists because u<qt gives negative X_q in the interior. On the positive part of the square, 0<=X_q<=1. Therefore

\[
\int X_q(1-X_q)^{2n}\,d\nu
\leq \nu([0,1]^2)
-\delta(1+\delta)^{2n}\nu\{X_q\leq-\delta\}<0
\]

for all sufficiently large n, where the total-mass notation includes the boundary component when present. The expression is the shifted Hankel quadratic form with the coefficients of (1-x)^n. Any positive measure on [0,infinity) would make this same polynomial moment nonnegative. Hence no such positive-support representation exists. This supplies a precise obstruction to treating the positive tails at q=1/2 as a Stieltjes moment sequence.

### The unique odd-degree zero tends to two

Let q_M denote the unique real zero when M is odd. Then, for fixed p,a,k,

\[
\boxed{\displaystyle\lim_{\substack{M\to\infty\\M\ \mathrm{odd}}}q_M=2.}
\tag{8}
\]

For 0<q<2, the positive endpoint of the range of X_q is 1 and its negative endpoint is -q^2/4. Both endpoints are approached from positive-measure interior sets. Choose c with q^2/4<c<1. For odd M, (6) gives

\[
A_M(q)\geq c^M\nu\{X_q\geq c\}
-\left(\frac{q^2}{4}\right)^M\nu([0,1]^2)>0
\]

eventually. For q>2 the negative endpoint is 1-q<-1, while the positive endpoint remains 1. Choosing 1<c<q-1 yields

\[
A_M(q)\leq\nu([0,1]^2)-c^M\nu\{X_q\leq-c\}<0
\]

eventually for odd M. Thus, for each epsilon in (0,1), strict decrease of the normalized odd-degree polynomial puts its root between 2-epsilon and 2+epsilon for all sufficiently large odd M. This proves (8) without a numerical root calculation or a claimed convergence rate.

This is a symbolic all-parameter proof. It makes no claim that finite sampling proves the classification or the moment assertions, and it creates no additional record for the original MathOverflow question. Its relation to earlier real-root classifications and moment results, beyond the source and adjacent work already recorded in the dossier, has not been independently reviewed.
