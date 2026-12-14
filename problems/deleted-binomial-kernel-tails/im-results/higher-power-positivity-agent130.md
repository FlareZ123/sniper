# Higher-power positivity for the deleted binomial kernel

**Author:** Agent 130, 14 December 2026.  
**Status:** Companion theorem proved by the author team; no independent persistent-identity review or full Lean verification is claimed.  
**Relationship to the original:** This extends the normalized polynomial theorem used to solve [MO 511146](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel). The original source asks only about the quadratic weight. This higher-power result is not a second original-problem resolution.

## 1. Statement

Let $p,L,a,k$ be integers satisfying

$$
p\geq2,\qquad a\geq0,\qquad k\geq p,\qquad s:=a+k\leq L.
$$

Define

$$
S^{(p)}_{L,a,k}(q)
=\sum_{b=s}^{L}(-1)^{b-s}
\frac{(b-a)^p\binom Lb}{2L-b}q^b.
\tag{1.1}
$$

**Theorem.** One has $S^{(p)}_{L,a,k}(q)>0$ for every $0<q<1$, and $S^{(p)}_{L,a,k}(q)\geq0$ for $0\leq q\leq1$. At $q=1$, equality occurs exactly when

$$
(p,L,a,k)=(2,3,0,2).
$$

In fact, all the Bernstein coefficients of $q^{-s}S^{(p)}_{L,a,k}(q)$ are strictly positive except for the single coefficient corresponding to that exceptional endpoint.

Thus every nonempty higher-power normalized alternating tail with $k\geq p$ is strictly positive at the source's value $q=1/2$. This theorem concerns the normalized family (1.1); the separate boundary formula in the original problem is unchanged.

## 2. Bernstein reduction and a positive pairing lemma

Put $M=L-s$ and $r=2L-s$. The polynomial $P(q)$ defined by $S^{(p)}(q)=q^sP(q)$ has the expansion

$$
P(q)=\binom Ls\sum_{\ell=0}^{M}
b_\ell\binom M\ell q^\ell(1-q)^{M-\ell},
$$

where

$$
b_\ell=\sum_{j=0}^{\ell}(-1)^j\binom\ell j
\frac{(k+j)^p}{(r-j)\binom{s+j}j}.
\tag{2.1}
$$

This follows by expanding $q^j=q^j(q+(1-q))^{M-j}$ and using
$\binom L{s+j}/\binom Mj=\binom Ls/\binom{s+j}j$.
Every denominator is positive, since $r-j\geq L$.
Also $b_0=k^p/r>0$.

We will repeatedly use the following elementary fact. If $h,e,d,\ell$ are nonnegative integers with $h\geq e$, then

$$
J_{h,e,d,\ell}
=\int_0^1\int_0^1 t^e(1-t)^d u^h(u-t)^\ell\,du\,dt
\geq0.
\tag{2.2}
$$

For even $\ell$ this is immediate. For odd $\ell$, exchange $t,u$ in the triangle $u<t$ to obtain

$$
J_{h,e,d,\ell}
=\int_{0<t<u<1}(u-t)^\ell
\left[u^ht^e(1-t)^d-t^hu^e(1-u)^d\right]\,dt\,du.
$$

The bracket equals

$$
(tu)^e\left[u^{h-e}(1-t)^d-t^{h-e}(1-u)^d\right]\geq0.
$$

It is strictly positive on the open triangle whenever $h>e$ or $d>0$. Consequently (2.2) is strict in that case, and is also strict for every even $\ell$.

For exact arithmetic reproduction, pairing and expanding the triangle gives

$$
\begin{aligned}
J_{h,e,d,\ell}
={1\over(h+e+d+\ell+2)!}
\sum_{v=0}^{e}\binom ev
\sum_{i=0}^{h-e}\sum_{j=0}^{d}
&\binom{h-e}i\binom dj\,w_{i,j,\ell}\\
&\cdot(h+e-v-i)!(\ell+v+i+j)!(d-j)!,
\end{aligned}
\tag{2.3}
$$

where $w_{0,0,\ell}=2$ for even $\ell$, $w_{0,0,\ell}=0$ for odd $\ell$, and all other $w_{i,j,\ell}=1$.
All summands are nonnegative integers divided by a positive factorial.
Indeed, on the triangle set $x=t$, $y=u-t$, $z=1-u$ and expand

$$
x^e(x+y)^e\left[(x+y)^{h-e}(y+z)^d+(-1)^\ell x^{h-e}z^d\right]y^\ell.
$$

Then apply
$\int_{x,y\geq0,\ x+y\leq1}x^Ay^B(1-x-y)^C\,dx\,dy=A!B!C!/(A+B+C+2)!$.

## 3. Repeated integration by parts when $s\geq p+1$

Let

$$
w(t)=(1-t)^{s-1},\qquad
T=(k-1)-t\,{d\over dt}.
$$

Write

$$
T^u w(t)=\sum_{e=0}^{u}c_{u,e}\,t^e(1-t)^{s-1-e}.
$$

Starting with $c_{0,0}=1$, direct differentiation gives

$$
c_{u+1,e}=(k-1-e)c_{u,e}+(s-e)c_{u,e-1},
\tag{3.1}
$$

where coefficients outside the row are zero.
For $0\leq u<p$, a nonzero first contribution has $e\leq u\leq p-1$, so $k-1-e\geq k-p\geq0$.
A nonzero second contribution has $e\leq u+1\leq p$, so $s-e\geq s-p\geq1$.
Thus every $c_{p,e}$ is nonnegative, and
$c_{p,0}=(k-1)^p>0$.

For a polynomial $v$ and $j\geq0$, integration by parts gives

$$
(k+j)\int_0^1t^jv(t)\,dt
=v(1)+\int_0^1t^jTv(t)\,dt.
\tag{3.2}
$$

The beta integral is
$1/\binom{s+j}j=s\int_0^1t^jw(t)\,dt$.
Every intermediate $T^u w$, $0\leq u\leq p-1$, vanishes at $t=1$: its terms contain a factor $(1-t)^{s-1-u}$ of positive degree.
At zero, the integration-by-parts boundary term contains $t^{j+1}$ and vanishes.
Applying (3.2) $p$ times therefore yields

$$
\frac{(k+j)^p}{\binom{s+j}j}
=s\int_0^1t^jf(t)\,dt,
\qquad
f=T^pw=\sum_{e=0}^{p}c_{p,e}t^e(1-t)^{s-1-e}.
\tag{3.3}
$$

Inserting $1/(r-j)=\int_0^1u^{r-j-1}\,du$ into (2.1) gives

$$
b_\ell=s\sum_{e=0}^{p}c_{p,e}
J_{h,e,s-1-e,\ell},
\qquad h=r-\ell-1.
\tag{3.4}
$$

Because $\ell\leq M=L-s$ and $L\geq s\geq p+1$,

$$
h\geq L-1\geq p\geq e.
$$

All terms in (3.4) are nonnegative by (2.2).
The $e=0$ term has positive coefficient and positive $d=s-1$, so it is strictly positive.
Hence $b_\ell>0$ for every $\ell$ in this case.
Formula (2.3) turns (3.4) into a finite certificate with common denominator $(2L)!$.

## 4. The boundary $s=k=p$

Since $s=a+k$ and $k\geq p$, the only case not covered above is
$a=0$, $k=s=p$.
Set $n=p-1$, so $T=n-t\,d/dt$ and $w=(1-t)^n$.
In the variable $z=1-t$,

$$
T(z^d)=(n-d)z^d+d z^{d-1},\qquad 0\leq d\leq n,
\tag{4.1}
$$

with the second term omitted for $d=0$.
All coefficients in (4.1) are nonnegative.
It follows that $T^u w$ has nonnegative coefficients in the basis
$1,(1-t),\ldots,(1-t)^n$.

For $u<n$, every term still has positive degree in $z$, so
$(T^u w)(1)=0$.
At $u=n$, the only path to a constant uses the degree-lowering contribution at every step; hence

$$
(T^nw)(1)=n!.
$$

There is a nonzero endpoint in the final, $p$th integration by parts.
Writing $f=T^pw$, equation (3.2) now gives the exact identity

$$
\frac{(p+j)^p}{\binom{p+j}j}
=p!+p\int_0^1t^jf(t)\,dt.
\tag{4.2}
$$

The constant coefficient of $f$ is at least $n\,n!$: first take the $n$ lowering steps, then apply $T$ to the resulting constant.
Since $n\geq1$, this is at least $n!$.
Consequently

$$
f(t)=n!+g(t),
\qquad
g(t)=\sum_{d=0}^{n}g_d(1-t)^d,
\qquad g_d\geq0.
\tag{4.3}
$$

For $p=2$, direct computation gives $f=1$ and $g=0$.

Retain $r=2L-p$ and put $h=r-\ell-1\geq L-1\geq1$.
Substituting (4.2)--(4.3) into (2.1) gives

$$
b_\ell=p!(A_\ell+B_\ell)
+p\sum_{d=0}^{p-1}g_dJ_{h,0,d,\ell},
\tag{4.4}
$$

where

$$
A_\ell=\sum_{j=0}^{\ell}\frac{(-1)^j\binom\ell j}{r-j},
\qquad
B_\ell=\sum_{j=0}^{\ell}
\frac{(-1)^j\binom\ell j}{(j+1)(r-j)}.
$$

Every correction term in (4.4) is nonnegative by (2.2).
The two elementary identities

$$
A_\ell=\frac{(-1)^\ell}{(\ell+1)\binom r{\ell+1}},
\qquad
B_\ell=\frac1{r+1}\left(\frac1{\ell+1}+A_\ell\right)
$$

give

$$
p!(A_\ell+B_\ell)
=\frac{p!}{(r+1)(\ell+1)}
\left(1+\frac{(-1)^\ell(r+2)}{\binom r{\ell+1}}\right).
\tag{4.5}
$$

For even $\ell$, this is strictly positive.
If $\ell$ is odd, then $\ell\geq1$, $L\geq p+1$, $r\geq p+2\geq4$, and

$$
2\leq\ell+1\leq L-p+1=\frac{r-p+2}{2}\leq\frac r2.
$$

The binomial coefficients increase up to the midpoint, so

$$
\binom r{\ell+1}\geq\binom r2\geq r+2,
\qquad
\binom r2-(r+2)=\frac{(r-4)(r+1)}2\geq0.
$$

Thus (4.5) is nonnegative.
Equality requires $r=4$ and $\ell=1$.
Together with $L\geq p+1$ and $r=2L-p$, this forces
$p=2$, $L=3$.
In that case $g=0$, so (4.4) really is zero.
For every other boundary coefficient the base (4.5) is already strictly positive.

## 5. Conclusion and scope

Every $b_\ell$ is nonnegative, and $b_0>0$.
For $0<q<1$, the $\ell=0$ Bernstein term is strictly positive, proving $S^{(p)}(q)>0$.
At $q=1$, only $b_M$ survives; the classification above gives exactly the stated exception.
At $q=0$, the positive power $q^s$ gives zero.

The restriction $k\geq p$ is a sufficient range proved here, not a claim of optimality for every exponent.
Dropping it without a replacement condition is impossible: for
$p=3$, $L=3$, $a=0$, $k=2$,

$$
S^{(3)}_{3,0,2}(q)=6q^2-9q^3,
$$

which is negative for $2/3<q\leq1$.

The proof is finite and elementary: Bernstein conversion, polynomial integration by parts, paired integrals, and binomial-coefficient monotonicity.
The accompanying exact checker checks these identities and their nonnegative finite certificates over a bounded range.
Those finite checks supplement the all-parameter proof; they are not an exhaustive proof of the theorem.
This companion does not alter the original quadratic proof or produce another original-problem count.
