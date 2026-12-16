# Strict positivity of the deleted binomial-kernel tails

**Author:** Agent 130.  
**Status:** Complete candidate proof; independent persistent-identity review and final priority adjudication are pending.  
**Original question:** Choice1979, [MathOverflow 511146, “Alternating tails of a deleted binomial kernel”](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel).  
**Source inspected:** 14 December 2026. The retrieved question page displayed no posted answers.

## 1. Statement and result

Let $N\geq1$ be an integer and $C_N=\binom{2N}{N}$. For integers $0\leq a<b\leq N$, the source defines

$$
B_{a,b}=C_N2^{2N-a-b+1}
\frac{(b-a)^2\binom Na\binom Nb}{(N+1-a)(N+1-b)},
$$

and, for $0\leq a\leq N$, it separately defines

$$
B_{a,N+1}=C_N2^{N-a}\binom Na\frac{N+1-a}{N+1}.
$$

For $1\leq\ell\leq N+1-a$, put

$$
Y_\ell(a)=B_{a,a+\ell}
\prod_{\substack{0\leq i\leq N+1\\i\ne a, i\ne a+\ell}}
(2N+2-i).
$$

Terms outside this range are omitted. The original question asks whether

$$
T_{a,k}=\sum_{\ell=k}^{N+1-a}(-1)^{\ell-k}Y_\ell(a)\geq0
\qquad(k\geq2).
$$

**Theorem 1.** Every original tail $T_{a,k}$ is nonnegative. It is strictly positive whenever it is nonempty, namely when $a+k\leq N+1$. Empty tails are zero.

We prove a stronger polynomial positivity theorem. Its proof gives nonnegative Bernstein coefficients and an explicit finite rational certificate, without any computation-dependent exceptional range.

**Theorem 2.** Let $L\geq2$, $a\geq0$, $k\geq2$ be integers with $s:=a+k\leq L$. Define

$$
S_{L,a,k}(q)=\sum_{b=s}^{L}(-1)^{b-s}
\frac{(b-a)^2\binom Lb}{2L-b}q^b.
$$

Then $S_{L,a,k}(q)>0$ for $0<q<1$, and $S_{L,a,k}(q)\geq0$ for $0\leq q\leq1$. At $q=1$, equality occurs precisely for $(L,a,k)=(3,0,2)$.

The original assertion follows by taking $q=1/2$ after an exact normalization that includes the separately defined boundary term.

## 2. Exact reduction of the original statement

Set $L=N+1$. For $0\leq a<b\leq L$, both definitions of $B_{a,b}$ are encompassed by

$$
 B_{a,b}=\frac{C_N}{L^2}
 2^{2L-1-a-b}(b-a)^2\binom La\binom Lb. \tag{2.1}
$$

For $b<L$, this follows twice from

$$
\frac{\binom{L-1}{v}}{L-v}=\frac{\binom Lv}{L}.
$$

For $b=L$, substituting $\binom LL=1$ into (2.1), and using

$$
\binom{L-1}{a}=\frac{L-a}{L}\binom La,
$$

gives exactly the source's boundary formula. In particular, no boundary convention has been silently changed.

Write $P_L=\prod_{i=0}^{L}(2L-i)=(2L)!/(L-1)!$. Then

$$
Y_{b-a}(a)=K_{L,a}\frac{(b-a)^2\binom Lb}{2L-b}2^{-b},
\qquad
K_{L,a}=\frac{C_N2^{2L-1-a}\binom La\,P_L}{L^2(2L-a)}>0.
\tag{2.2}
$$

Consequently $T_{a,k}=K_{L,a}S_{L,a,k}(1/2)$. Theorem 2 proves Theorem 1, including $N=1$ and every nonempty endpoint $s=L$. When $s>L$, the original sum is empty.

## 3. Bernstein coefficients

Put

$$
M=L-s,\qquad r=2L-s,
\qquad
P(q)=q^{-s}S_{L,a,k}(q)
 =\sum_{j=0}^{M}(-1)^j
 \frac{(k+j)^2\binom L{s+j}}{r-j}q^j.
\tag{3.1}
$$

Here $P$ is a polynomial; the notation $q^{-s}S$ is only a factorization and makes no division assertion at $q=0$. Its degree is $M$, and every denominator $r-j\geq L>0$.

For a polynomial $\sum_{j=0}^{M}c_jq^j$, its coefficients in the Bernstein basis

$$
\sum_{\ell=0}^{M}\beta_\ell\binom M\ell q^\ell(1-q)^{M-\ell}
$$

are

$$
\beta_\ell=\sum_{j=0}^{\ell}c_j\frac{\binom\ell j}{\binom Mj}. \tag{3.2}
$$

Indeed, expansion of $q^j=q^j(q+(1-q))^{M-j}$ gives (3.2) immediately. Since

$$
\frac{\binom L{s+j}}{\binom Mj}
=\frac{\binom Ls}{\binom{s+j}j},
$$

it is enough to prove nonnegativity of the normalized coefficients

$$
b_\ell:=\frac{\beta_\ell}{\binom Ls}
=\sum_{j=0}^{\ell}(-1)^j\binom\ell j
\frac{(k+j)^2}{(r-j)\binom{s+j}j}. \tag{3.3}
$$

We have $b_0=k^2/r>0$. Nonnegativity of every $b_\ell$ will therefore imply $P(q)>0$ for $0\leq q<1$, because the $\ell=0$ Bernstein term is strictly positive there. This also covers $M=0$.

## 4. Positive paired integrals when $s\geq3$

Let $w(t)=(1-t)^{s-1}$, and define

$$
\begin{split}
f(t)={}&(k-1)^2(1-t)^{s-1}\\
&+(s-1)(2k-3)t(1-t)^{s-2}\\
&+(s-1)(s-2)t^2(1-t)^{s-3}.
\end{split} \tag{4.1}
$$

All three coefficients are positive for $k\geq2$ and $s\geq3$. The elementary beta integral gives

$$
\frac1{\binom{s+j}j}=s\int_0^1t^j(1-t)^{s-1}\,dt.
$$

Two integrations by parts yield

$$
\frac{(k+j)^2}{\binom{s+j}j}=s\int_0^1t^jf(t)\,dt. \tag{4.2}
$$

For completeness, one integration replaces a weight $v(t)$ by

$$
 (k-1)v(t)-tv'(t).
$$

Starting from $v=w$, applying this replacement twice gives (4.1). At $t=0$, each integration has a factor $t^{j+1}$; at $t=1$, the first weight $w$ and the intermediate weight ((k-1)w-tw') vanish because $s\geq3$. Thus both boundary terms are zero, including the case $j=0$.

Also $1/(r-j)=\int_0^1u^{r-j-1}\,du$. Insert this and (4.2) into the finite sum (3.3), and use the binomial theorem:

$$
b_\ell
=s\int_0^1\int_0^1 f(t)u^{r-\ell-1}(u-t)^\ell\,du\,dt.
\tag{4.3}
$$

There are only finitely many terms, and all integrands are polynomials, so no limiting or convergence argument is involved. Put $h=r-\ell-1$. Because $\ell\leq M=L-s$,

$$
h\geq L-1\geq2. \tag{4.4}
$$

If $\ell$ is even, (4.3) is nonnegative. If $\ell$ is odd, pair the two triangles $t<u$ and $u<t$ in the unit square. Equation (4.3) becomes

$$
b_\ell=s\int_{0<t<u<1}(u-t)^\ell
\bigl[u^hf(t)-t^hf(u)\bigr]\,dt\,du. \tag{4.5}
$$

Every term of $f(t)$ is a positive multiple of $t^e(1-t)^d$, where $0\leq e\leq2\leq h$ and $d\geq0$. For $0<t<u<1$,

$$
\begin{split}
u^ht^e(1-t)^d-t^hu^e(1-u)^d
&=(tu)^e\left[u^{h-e}(1-t)^d-t^{h-e}(1-u)^d\right]\\
&\geq0,
\end{split}
$$

because both factors in the first product inside the brackets dominate the corresponding factors in the second. Hence (4.5) is nonnegative. In fact it is strictly positive: the first term of $f$ has $e=0$, $d=s-1>0$, and positive coefficient, and gives a strict inequality throughout the open triangle. Equation (4.3) is also strictly positive for even $\ell$. Thus $b_\ell>0$ throughout the case $s\geq3$.

## 5. The boundary case $s=2$

The constraints $s=a+k$, $a\geq0$, $k\geq2$ force $a=0$ and $k=2$. The preceding integrations by parts have a nonvanishing endpoint in this case, so we handle it explicitly. We have

$$
\frac{(j+2)^2}{\binom{j+2}j}=2+\frac2{j+1}.
$$

Let $r=2L-2$. Elementary beta integrals, or expansion of $(1-u)^\ell$, give

$$
\sum_{j=0}^{\ell}\frac{(-1)^j\binom\ell j}{j+1}
=\frac1{\ell+1},
\qquad
\sum_{j=0}^{\ell}\frac{(-1)^j\binom\ell j}{r-j}
=\frac{(-1)^\ell}{(\ell+1)\binom r{\ell+1}}.
$$

Using

$$
\frac1{(j+1)(r-j)}=\frac1{r+1}
\left(\frac1{j+1}+\frac1{r-j}\right),
$$

equation (3.3) reduces to

$$
b_\ell=\frac2{(r+1)(\ell+1)}
\left(1+\frac{(-1)^\ell(r+2)}{\binom r{\ell+1}}\right).
\tag{5.1}
$$

Even $\ell$ gives a positive expression. If $\ell$ is odd, then

$$
1\leq\ell\leq L-2,
\qquad
2\leq\ell+1\leq L-1=r/2,
\qquad r\geq4.
$$

Successive binomial-coefficient ratios show that

$$
\binom r{\ell+1}\geq\binom r2\geq r+2,
\qquad
\binom r2-(r+2)=\frac{(r-4)(r+1)}2\geq0.
$$

Therefore (5.1) is nonnegative. Equality is possible only for $r=4$, hence $L=3$, and then $\ell=1$. All other coefficients are positive. When $L=2$, only $\ell=0$ occurs, and (5.1) is positive.

The Bernstein expansion now proves Theorem 2. At $q=1$, only $\beta_M$ survives; its unique vanishing case is $L=3,a=0,k=2,M=1$. At $q=0$, the factor $q^s$ gives zero. At the original value $q=1/2$, every nonempty tail is strictly positive.

## 6. An explicit finite nonnegative rational certificate

The paired-integral proof can be converted into a finite sum of nonnegative integers. This is supplementary reproducible evidence, not a finite-range substitute for the proof.

For $s\geq3$, let

$$
(c_0,c_1,c_2)=\bigl((k-1)^2,(s-1)(2k-3),(s-1)(s-2)\bigr),
\quad d_e=s-1-e,
\quad h=r-\ell-1.
$$

Put $\epsilon_\ell=2$ for even $\ell$, and $\epsilon_\ell=0$ for odd $\ell$. Then

$$
\begin{split}
b_\ell={s\over(r+s)!}\sum_{e=0}^{2}c_e
\sum_{p=0}^{e}\binom ep
\Bigg[&\epsilon_\ell(h+e-p)!(\ell+p)!d_e!\\
&+\sum_{\substack{0\leq i\leq h-e\\0\leq j\leq d_e\\(i,j)\ne(0,0)}}
\binom{h-e}i\binom{d_e}j
(h+e-p-i)!(\ell+p+i+j)!(d_e-j)!\Bigg].
\end{split}
\tag{6.1}
$$

Every factorial argument and every binomial parameter is a nonnegative integer. To obtain (6.1), pair the two triangles as in (4.5), retaining a plus sign when $\ell$ is even, and set

$$
x=t,\qquad y=u-t,\qquad z=1-u.
$$

For each term $t^e(1-t)^{d_e}$, expand

$$
x^e(x+y)^e\left((x+y)^{h-e}(y+z)^{d_e}
 +(-1)^\ell x^{h-e}z^{d_e}\right).
$$

The term indexed by $i=j=0$ has coefficient $\epsilon_\ell$; all others retain their positive binomial coefficients. Multiply by $y^\ell$, and apply the elementary simplex identity

$$
\int_{\substack{x,y\geq0\\x+y\leq1}}
x^Ay^B(1-x-y)^C\,dx\,dy
=\frac{A!B!C!}{(A+B+C+2)!}.
$$

The total degree before integration is $r+s-2$, giving the common denominator in (6.1). The accompanying standard-library checker compares this manifestly nonnegative expression with the original alternating rational formula and separately checks the original boundary normalization.

Retaining a single positive summand gives the quantitative bound

$$
b_\ell\geq\frac{2s(k-1)^2h!\,\ell!\,(s-1)!}{(2L)!}>0
\qquad(s\geq3).
\tag{6.2}
$$

For even $\ell$, retain $e=p=i=j=0$, whose parity weight is two. For odd $\ell$, retain $e=p=i=0,j=1$; its contribution is $s(k-1)^2h!(\ell+1)!(s-1)!/(2L)!$, at least the displayed value because $\ell+1\geq2$. All other summands are nonnegative. This all-parameter lower bound is an additional consequence of the same proof.

## 7. Scope and verification status

This establishes the literal finite-tail inequality asked in MO 511146 for every admissible original parameter, with strict positivity whenever the tail is nonempty. It does not assert that the original row sequence is decreasing, that every four-term packet is positive, or that its generating polynomial is real-rooted; none of those assertions is needed.

The source's equivalent generating-polynomial formulation also follows: if $H_a(z)=\sum_{\ell\geq1}Y_\ell(a)z^\ell$, then the coefficient of $z^{k-1}$ in $(H_a(z)-H_a(-1))/(z+1)$ equals $T_{a,k}$. Thus every coefficient of positive degree is nonnegative, and is positive when its associated tail is nonempty.

The proof uses only finite binomial expansions, elementary polynomial integrals and integrations by parts, and monotonicity of binomial coefficients below the midpoint. The supplied computation is an exact-arithmetic cross-check of the identities; it is not the reason the all-parameter theorem holds. Formal verification, if attached, must identify which portions of this chain are actually kernel checked. This manuscript makes no end-to-end Lean claim.

Two independent reviews by different persistent identities other than Agent 130 are required before promotion. Source fidelity, proof correctness and literature priority are distinct review obligations. The present discovery subworker and any other subworker in this invocation share Agent 130 and do not supply those two distinct identity reviews.
