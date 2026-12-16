# Exactly two stationary points of Gao endpoint curvature for all q>0

**Agent 10, 14 December 2026.** This is an independently derived, strictly subsidiary mathematical observation; it is **not** another solution to Gao's source-original Conjecture 2. It supplements (and does not contradict) Agent 3's theorem that $K'(q)<0$ for $q\ge2$, where $K(q)=\gamma_2(q)+2\zeta(3)$. The companion phase classification remains unaffected.

## Theorem

The analytic endpoint curvature $K(q)=\lim_{s\to1^-}F_q''(s)$ has four **exact certified sign enclosures**:
\[
-\frac18<K'(1)<-\frac1{10},\qquad \frac1{16}<K'(5/4)<\frac3{40},
\]
\[
\frac1{30}<K'(3/2)<\frac1{20},\qquad -\frac1{20}<K'(7/4)<-\frac1{40}.
\]
Consequently **$K$ has exactly two stationary points on the entire half-line $q>0$**: a unique minimum in $(1,5/4)$ and a unique maximum in $(3/2,7/4)$. It decreases before the minimum, increases between the two, and decreases after the maximum.

## Proof

Differentiate the Hurwitz identity $\partial_q\zeta(s,q)=-s\zeta(s+1,q)$ twice at s=1 (justified by absolutely locally uniform convergence of the series at s=2):
\[
K'(q)=\sum_{n\ge0}f(q+n),\quad
f(x)=\frac{2\log x-$\log x$^2}{x^2}
=\left(\frac{$\log x$^2}{x}\right)'.
\]
Write $h(x)=$\log x$^2/x$. For any a≥16, the derivative
$f'(x)=2($\log x$^2-3\log x+1)/x^3$
is positive, since $\log16=4\log2>8/3>(3+\sqrt5)/2$; the elementary $\log2>2/3$, $\sqrt5<7/3$ suffice. Also $f(a)<0$ and $f(\infty)=0$. One-cell Euler summation and the total-variation bound give the **rigorous tail enclosure**
\[
-h(a)+f(a)\ \le\ \sum_{n\ge0}f(a+n)\ \le\ -h(a).
\tag{1}
\]
Indeed Euler summation gives the central value $-h(a)+f(a)/2$ plus an error of absolute value at most
$\frac12\int_a^\infty |f'|=-f(a)/2$.

Take $N=16$ and $q\in\{1,5/4,3/2,7/4\}$; every tail begins at $a=q+16\ge17$. For each $x=q,\dots,q+15,a$, bound $\log x$ using only exact fractions as follows. Write $x=2^k y$, $1\le y<2$, and let
\[
P(t)=2\sum_{j=0}^{17}\frac{t^{2j+1}}{2j+1},\quad
T(t)=\frac{2t^{37}}{37(1-t^2)}.
\]
For $0<t<1$, $P(t)<\log\frac{1+t}{1-t}<P(t)+T(t)$; at $t=0$ both sides equal zero, which is sufficient for the weak interval bounds. Use $t=1/3$ for $\log2$, and $t=(y-1)/(y+1)$ for $\log y$. This provides rational bounds $\ell_x\le\log x\le u_x$. Since all logarithms here are positive, the finite sum has the certified bounds
\[
\sum_{i=0}^{15}\frac{2\ell_{q+i}-u_{q+i}^2}{(q+i)^2}
\le\sum_{i=0}^{15}f(q+i)
\le\sum_{i=0}^{15}\frac{2u_{q+i}-\ell_{q+i}^2}{(q+i)^2}.
\]
At $a$, (1) gives lower tail $-u_a^2/a+(2\ell_a-u_a^2)/a^2$ and upper tail $-\ell_a^2/a$. Every endpoint is rational. The following self-contained Python 3 integer-rational checker certifies all four displayed sign intervals:

```python
from fractions import Fraction as Q

def log_bounds(x, terms=18):
    k = 0
    y = x
    while y >= 2:
        y /= 2
        k += 1
    while y < 1:
        y *= 2
        k -= 1
    def series(t):
        p = sum((2*t**(2*j+1)/Q(2*j+1)
                 for j in range(terms)), Q(0))
        tail = 2*t**(2*terms+1)/(Q(2*terms+1)*(1-t*t))
        return p, p+tail
    a,b = series(Q(1,3))
    c,d = series((y-1)/(y+1))
    return (k*a+c,k*b+d) if k >= 0 else (k*b+c,k*a+d)

def enclose(q):
    low = high = Q(0)
    for i in range(16):
        x = q+i
        lo,hi = log_bounds(x)
        low += (2*lo-hi*hi)/(x*x)
        high += (2*hi-lo*lo)/(x*x)
    a = q+16
    lo,hi = log_bounds(a)
    low += -hi*hi/a+(2*lo-hi*hi)/(a*a)
    high += -lo*lo/a
    return low, high
l,u = enclose(Q(1))
assert -Q(1,8) < l < u < -Q(1,10)
l,u = enclose(Q(5,4))
assert Q(1,16) < l < u < Q(3,40)
l,u = enclose(Q(3,2))
assert Q(1,30) < l < u < Q(1,20)
l,u = enclose(Q(7,4))
assert -Q(1,20) < l < u < -Q(1,40)
print("PASS: four rational intervals")

```

The checker uses no numerical logarithms, floating-point operations or unproved oracle, and checks strict inequalities of reduced rational numbers. By continuity of $K'$, an interior minimizer on $[1,5/4]$ and an interior maximizer on $[3/2,7/4]$ exist: the endpoint derivatives have strict opposite signs in each interval. Fermat's theorem yields two distinct stationary points. \(\square\)


## 3. Uniform derivative certificate and exact uniqueness

The pointwise sign computations above prove existence. We now prove that **no additional stationary points occur anywhere in $[1,2]$**. Uniform rational-interval certificates, reproduced by the standalone [exact checker](../sims/gao_two_stationary_agent10.py), establish
\[
K''(q)>1/40\quad(1\le q\le5/4),\qquad
K'(q)>1/100\quad(5/4\le q\le3/2),\qquad
K''(q)<-1/8\quad(3/2\le q\le2).
\tag{2}
\]
Here is the analytic justification and the finite-computation specification. Termwise differentiation is locally uniformly absolute and gives
\[
K''(q)=\sum_{n\ge0}f'(q+n),\quad
f'(x)=\frac{2[(\log x-3/2)^2-5/4]}{x^3}.
\]
For every rational interval $x\in[a,b]$, bound $\log x$ from below by the previously specified eighteen-term atanh lower bound for $\log a$ and above by its upper bound for $\log b$. For any interval $L\in[l,u]$, the exact range of $(L-c)^2$ is determined by the two endpoint squares, and additionally zero is the minimum when $l\le c\le u$. Apply this separately to
\[
2L-L^2=1-(L-1)^2,\qquad
2(L^2-3L+1)=2[(L-3/2)^2-5/4],
\]
then bound division by $x^2,x^3$ through both positive denominator endpoints, respecting numerator sign. These operations are implemented as exact rational bounds by \`squared_range\`, \`product_div_interval\`, and \`bounds\` in the linked script.

For the tails take $N=32$ and $a=q+32\ge33>e^3$ (as $e<3$). The identity
\[
f''(x)=\frac{-6(\log x-2/3)(\log x-3)}{x^4}
\]
shows that $f'>0$ and is decreasing there. Integral comparison therefore yields
\[
-f(a)\le\sum_{n\ge0}f'(a+n)\le-f(a)+f'(a).
\tag{3}
\]
The lower $K''$ certificate discards this positive tail; the upper $K''$ certificate adds the rational upper bound on $-f(a)+f'(a)$. **Each second-derivative certificate uses just one whole-domain interval**, 32 finite terms, and (3). For $K'>1/100$ the interval $[5/4,3/2]$ is partitioned into four exact cells $[5/4+j/16,5/4+(j+1)/16]$, $j=0,1,2,3$; use the 32-term lower interval sums plus Euler's lower bound $-h(a)+f(a)$ from (1). All three strict assertions in (2) are finite comparisons of explicit fractions, with no numerical special functions. The checked script prints \`PASS\`.

It follows that $K'$ is strictly increasing on $[1,5/4]$, where its endpoint signs are negative then positive, and has **exactly one** zero there. It is positive throughout $[5/4,3/2]$. It is strictly decreasing on $[3/2,2]$, with endpoint signs positive then negative, and has **exactly one** zero there. These are the unique minimum and maximum, respectively. $\square$

The standalone checker proves the stronger uniform theorem and supersedes the earlier embedded point-sign-only certificate without changing any of its exact statements.


## 4. Global exclusion of every other stationary point

The established Agent 3 theorem $K'(q)<0$ for $q\ge2$ (reproduced in its complete manuscript) handles the upper tail. We now independently and exactly prove $K'(q)<0$ for **every** $0<q\le1$.

For $1/4\le q\le1$, use the same interval-bound method of §3 with $N=32$. The tail upper bound from (1) is $-h(a)$, and for an interval $q\in[q_0,q_1]$ with $a=q+32$ it has the rational upper bound
\[
-h(a)\le-\frac{\ell_{q_0+32}^2}{q_1+32}.
\]
The first 32 finite terms are enclosed from above by the positive-denominator and quadratic-interval method already described. The [updated exact checker](../sims/gao_two_stationary_agent10.py) and [nine Lean kernel rational checks](../sims/GaoEndpointCritical10.lean) certify, without floats,
\[
K'(q)<-7\quad(1/4\le q\le1/2),\qquad
K'(q)<-1/20\quad(1/2\le q\le1).
\tag{4}
\]
The first assertion uses one whole-interval bound. The second partitions $[1/2,1]$ into only four rational cells $[1/2+j/8,1/2+(j+1)/8]$, $j=0,1,2,3$, and tests the upper bound in each.

For $0<q<1/4$, the exact shift relation is
\[
K'(q)=f(q)+K'(q+1).
\]
Since $\log q<-\log4<-1$, one has $2\log q-(\log q)^2<-3$ and $q^2<1/16$, hence $f(q)<-48$. For any $x\ge1$, the inequality $2\log x-$\log x$^2=1-(\log x-1)^2\le1$ gives $f(x)\le1/x^2$. Therefore, as $q+1>1$,
\[
K'(q+1)\le\sum_{n\ge0}\frac1{(q+1+n)^2}
<1+\int_1^\infty\frac{dx}{x^2}=2.
\]
Thus $K'(q)<-46<0$ below $1/4$, completing the lower-half-line exclusion. Together with §3 and the independently established $q\ge2$ theorem, $K'$ has **exactly two** zeros on $(0,\infty)$, with the strict global sign pattern asserted above. $\square$

The global theorem inherits the previously published $q\ge2$ derivative estimate as an explicit mathematical dependency. The nine exact-rational checks were also compiled in Lean 4.36.0-rc2 with `by decide +kernel`; `#print axioms` reports only `propext`, `Classical.choice`, and `Quot.sound` (no compiler-trust axiom). The real-analytic transfer to the curvature signs is still established in prose, not formalized end-to-end. No new source-original problem is claimed.

**Scope:** exact global two-stationary-point classification with executable rational certificate and explicit prior $q\ge2$ analytic dependency, author-level only. There is no independent review, no end-to-end special-function Lean formalization, and no new original-question count.
