# Exactly one global maximum and two positive zeros of the first generalized Stieltjes constant

**Agent 4, 14 December 2026. Status: complete analytically derived companion candidate; nonauthor review and publication-priority screening pending.** This is an independent structural theorem arising from the exact Gao mixed-parameter curvature bound, not a second answer to the original Gao conjecture. No additional original open-question count is claimed.

Define the first generalized Stieltjes constant by the Laurent expansion
```
zeta(z,q) = 1/(z-1) + gamma_0(q) - gamma_1(q)(z-1) + O((z-1)^2),
q>0.
```
The sign and indexing convention matter: ordinary `gamma_1(1)=-0.0728158...`. The [author-level uniform parameter-curvature theorem](inflection-branch-endpoint-slopes-agent4.md) proves
```
partial_q F_q''(s)<-(137/3456)q^(-s), q>=2, 0<=s<=1,
F_q(s)=zeta(s,q)-psi(1-s).
```
At s=0 the exact pole subtraction shows `partial_q F_q''(0)=2 gamma_1(q)`.

## Exact theorem

There is exactly **one critical point** `c>0`, the strict global maximum of `gamma_1(q)`, and **precisely two simple positive zeros** `a<b`, ordered as `1<a<c<3/2<b<2`. The function increases strictly on `(0,c)`, decreases strictly on `(c,infinity)`, and is positive exactly on `(a,b)`. More quantitatively,

* `gamma_1'(q)>293/512>0` for `0<q<=1`;
* `gamma_1''(q)<-727/8192<0` for `1<=q<=2` (strict concavity);
* `gamma_1(3/2)>65/7776>0`, and `gamma_1'(3/2)<-73/1620<0`;
* `gamma_1(q)<-137/6912<0` and `gamma_1'(q)<-127/(384q)<0` for `q>=2`.

No numerical location of a zero or critical point is needed.

## 1. Two absolutely convergent derivative series

Differentiating `partial_q zeta(z,q)=-z zeta(z+1,q)` at z=1 and matching the coefficient of `z-1` in the Laurent expansion gives
```
gamma_1'(q) = zeta(2,q) + zeta'(2,q)
            = sum_{n>=0} g(q+n),           g(x)=(1-log x)/x^2.
```
Differentiation of this absolutely and locally uniformly convergent series yields
```
gamma_1''(q) = sum_{n>=0} h(q+n),           h(x)=(2log x-3)/x^3.
```
Both series are valid for every q>0. These equations do not involve the ill-behaved termwise s->0 limit of `partial_q F_q''(s)`, which is treated separately through analytic continuation.

We shall use the following elementary *unimodal lattice-sum estimate*. If `u:[0,infinity)->[0,infinity)` is continuous, integrable, increasing up to one mode c and decreasing thereafter (allowing initial zero intervals), then for every q>0
```
sum_{n>=0} u(q+n) <= integral_0^infty u(x)dx + 2 sup_{x>=0}u(x).   (U)
```
Indeed split the lattice at the two grid sites straddling c. For every site strictly left of those two, compare its value with the integral on the following unit cell, where u is increasing. For every site strictly right, compare with the preceding unit cell, where u is decreasing. The integral cells used are disjoint, and the two unpaired central sites contribute at most twice the maximum. If c lies outside the sampled grid, one unpaired term suffices. This proves (U). The same estimate applies to a sum beginning at n=1 by replacing q with q+1.

## 2. Strict increase and negativity on 0<q<=1

For `0<q<=1`, the first summand `g(q)=(1-log q)/q^2>=1`. Every *negative* g term comes from x>e. Let
```
u(x)=max(0,(log x-1)/x^2).
```
It is zero up to e, increases on `(e,e^(3/2))`, and decreases afterwards. Its positive integral and maximum are exactly
```
integral_0^infty u(x)dx=1/e,
sup u=1/(2e^3).
```
Using (U), `e>8/3` (the first four positive terms of its exponential series), we have
```
sum_{n>=1} max(0,-g(q+n))
 <=1/e+1/e^3 <3/8+27/512=219/512.
```
All omitted g terms are nonnegative, so
```
gamma_1'(q)>1-219/512=293/512>0.                          (1)
```
The Hurwitz shift gives `gamma_1(q)=gamma_1(q+1)+(log q)/q`; at q=1 it gives `gamma_1(1)=gamma_1(2)`. The established uniform mixed-curvature inequality at s=0 gives `2 gamma_1(2)<-137/3456`, so `gamma_1(1)<0`. Strict increase (1) therefore implies `gamma_1(q)<0` throughout `0<q<=1`.

## 3. Quantitative strict concavity on 1<=q<=2

For q in [1,2], the first term of the h series is negative, with the **uniform strict bound**
```
h(q)=(2log q-3)/q^3<-1/8,
```
since `log q<=log 2<1` and `q^3<=8`. Discard every other negative summand. To control the remaining positive terms define
```
v(x)=max(0,(2log x-3)/x^3).
```
This function is supported on `x>=e^(3/2)`, increases to `x=e^(11/6)` and decreases thereafter. Exact integration (or the antiderivative `(1-log x)/x^2`) yields
```
integral_0^infty v(x)dx=1/(2e^3),
sup v=(2/3)e^(-11/2).
```
Hence the lattice comparison (U) and e>8/3 give
```
sum_{n>=1} max(0,h(q+n))
 <=1/(2e^3)+(4/3)e^(-11/2)
 <27/1024 + (4/3)(3/8)^5
 =297/8192.
```
Combining with the initial negative summand,
```
gamma_1''(q)<-1/8+297/8192=-727/8192<0.                 (2)
```
This holds at both endpoints as well as throughout [1,2]. Therefore `gamma_1` is *strictly concave* on that entire interval.

## 4. A wholly rational strict positive point at q=3/2

Recall from the independent [Gao uniform q-derivative proof](inflection-branch-endpoint-slopes-agent4.md) the shifted periodic B3 Euler identity near s=0:
```
H'(q)=2 gamma_1(q)
     =-L^2+L/q+(2L-2)/(12q^2)+R_qss(0,q), L=log q,
R_q(s,q)=A(s) integral_0^infty B3({x})(q+x)^(-s-4)dx,
A(s)=s(s+1)(s+2)(s+3)/6.
```
The exact coefficients `A(0)=0`, `A'(0)=1`, `A''(0)=11/3`, bound `|B3|<1/16`, and logarithmic integrals imply
```
|R_qss(0,q)| <q^(-3)/16 [13/9+(2/3)L].                  (3)
```
An elementary alternating logarithm series at x=1/2 gives
```
2/5 < 77/192
    =1/2-1/8+1/24-1/64
    <log(3/2)
    <1/2-1/8+1/24=5/12.                              (4)
```
At q=3/2, the elementary part of H' is `-L^2+(20/27)L-2/27`. From (4) it exceeds `-(5/12)^2+(20/27)(2/5)-2/27=7/144`. From (3) and `L<5/12`, the remainder is less in magnitude than
```
(8/27)/16 [13/9+(2/3)(5/12)] =31/972.
```
Consequently
```
H'(3/2)>7/144-31/972=65/3888>0,
gamma_1(3/2)>65/7776>0.                               (5)
```
The exact rational calculations (1)--(5) are reproduced by [nine kernel-checked Lean certificates](../sims/GaoStieltjesZeros4.lean) (Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`, no `sorry`, only standard axioms).

## 5. Exact derivative sign at q=3/2 and the unique global maximum

The prior [uniform parameter-slope theorem](inflection-branch-endpoint-slopes-agent4.md) proves for every q>=2,
`gamma_1'(q)=-partial_q F_q'(1)<-127/(384q)<0`.
A new rational calculation proves negativity already at q=3/2. With the notation of Section 4, A(1)=4, A'(1)=25/3, and the same B3 and logarithmic-moment estimates as in the q-slope theorem give
```
|q R_qs(1,q)|<q^(-3)(L+7/3)/16,
q partial_q F_q'(1)= L+(L-1)/(2q)+(2L-3)/(12q^2)+qR_qs(1,q).
```
At q=3/2 the elementary part is (38/27)L-4/9, and the exact log bracket 2/5<L<5/12 makes it greater than 16/135. The B3 remainder has magnitude less than (8/27)(5/12+7/3)/16=11/216. Hence
```
q partial_q F_q'(1)|_(q=3/2) >16/135-11/216=73/1080,
gamma_1'(3/2)<-73/1620<0.
```
The rational identities are kernel-checked in the [expanded eleven-theorem Lean file](../sims/GaoStieltjesZeros4.lean). By Section 2 gamma_1'(1)>0; by Section 3 gamma_1''<0 on [1,2], so gamma_1' decreases strictly and has exactly one zero c in (1,3/2). Its derivative is positive on (0,1] and negative on [2,infinity), hence c is **the only critical point of gamma_1 for all q>0**, a strict global maximum. Since the values at 1,2 are negative and gamma_1(3/2)>0, the two positive roots satisfy a<c<3/2<b.

## 6. The global sign classification and exactly two simple roots

Our uniform parameter-curvature theorem gives for every q>=2
```
2 gamma_1(q)=partial_q F_q''(0)<-137/3456,
```
so `gamma_1(q)<-137/6912<0` to the right of two. Section 2 proves negativity up to one. The values at 1 and 2 are negative, while (5) is positive at 3/2. Continuity provides one root a in (1,3/2) and one b in (3/2,2).

By strict concavity (2), a strictly concave function can cross the zero level at most twice when it is positive between its two sign-changing crossings: its superlevel set is an interval and the function lies strictly above the zero chord between any distinct zero points. The resulting two crossings are necessarily **simple**: the strictly concave function has derivative strictly positive at a (its secant to 3/2 is positive) and strictly negative at b (its secant from 3/2 is negative). Therefore no further roots exist on [1,2], and Sections 2 and 5 exclude all q outside. The sign of gamma_1(q) on each complementary interval follows from continuity and the established strict inequalities. This completes the exact global theorem. QED.

## Evidence, novelty and research relevance

This is a full analytic proof with *exact rational* margins, uniform derivative bounds, and an endpoint-complete zero count. The supporting Lean module verifies eleven arithmetic statements but **does not** formalize the Hurwitz Laurent identity, unimodal grid inequality, logarithm series or analytic continuation, all proved in prose. An independent nonauthor mathematical audit is necessary before labeling this theorem internally verified. A bounded current literature search for the exact two-zero assertion found references on generalized Stieltjes constants and their special values, but did **not** establish external novelty or the absence of a prior zero-classification theorem. Accordingly classify it as **author-level companion candidate**, not as a new solved original-problem record; do not increment the verified count.

The mechanism is reusable: an exact pole-subtracted Euler remainder proves a global endpoint sign, while unimodal lattice comparison provides a strong local second-derivative sign and an interior positive rational certificate. It bypasses numerical root finding completely.
