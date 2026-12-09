# Nonattainment of the binary multifold-packing bound

## Original question and answer

D. S. Krotov and V. N. Potapov, [On multifold packings of radius-1 balls in Hamming graphs, arXiv:1902.00023v3](https://arxiv.org/abs/1902.00023v3), Problem 3, §V-B, p. 10, ask specifically whether a binary threefold packing of length 8 and size 80 exists. The following self-contained spectral proof answers **no**, even for multisets. It also excludes attainment of their Theorem 4(a) throughout the interior range $3\le\lambda\le n-1$ when $4\mid n$.

The broad wording of Problem 3 requests more examples attaining several bounds; we claim a complete answer to its explicit yes/no subquestion, not a classification of all equality cases in all four congruence classes.

## General theorem

Let $n\ge4$ be divisible by 4, let $N=2^n$, and let $3\le\lambda\le n-1$ be an integer. Every $\lambda$-fold radius-one packing of the binary $n$-cube satisfies the strict inequality
$
M<\frac{N(\lambda(n+3)-4+\sigma)}{n(n+4)},\qquad \sigma=\lambda\bmod 2.
$
Here $M$ counts multiplicities. In particular for $n=8,\lambda=3$ the right-hand side is 80, so $P_2^3(8,1)\le79$. We do not assert that 79 is attainable.

### Operators and spectral inequality

Use real-valued functions on $Q=\{0,1\}^n$ and the counting inner product. Let $B=I+A$ be the closed radius-one ball operator on the cube, let $Jf(x)=f(x+\mathbf1)$ be the antipodal permutation (addition modulo two), and put $R=JB=BJ$. Then $R$ is symmetric with nonnegative entries, $R\mathbf1=r\mathbf1$ for $r=n+1$, and $R^2=B^2$. If $f:Q\to\mathbb Z_{\ge0}$ is the multiplicity function, the packing condition gives $0\le Rf\le\lambda$ pointwise.

For each subset $S$ of coordinates, the Walsh character $\chi_S(x)=(-1)^{\sum_{i\in S}x_i}$ has $R$-eigenvalue
$
\theta_S=(-1)^{|S|}(n+1-2|S|).
$
These characters are an orthogonal basis by summing their products over independent binary coordinates. When $4\mid n$, all the eigenvalues are congruent to 1 modulo 4, so none lies strictly between -3 and 1. Therefore the polynomial
$
p(t)=(t+3)(t-1)=t^2+2t-3
$
is nonnegative at every eigenvalue. Its constant-space eigenvalue is $p(r)=n(n+4)=D>0$. Writing $f=(M/N)\mathbf1+f^\perp$ gives
$
\langle f,p(R)f\rangle\ge D M^2/N.
$
If equality holds then all nonconstant Fourier components of $f$ lie at zeros of $p$; in particular $p(R)f=(DM/N)\mathbf1$.

### Odd multiplicity limit

Since $0\le Rf\le\lambda$, we have
$
\langle f,R^2 f\rangle=\sum_x (Rf(x))^2\le\lambda r M,
\quad \langle f,Rf\rangle\le\lambda M,
\quad \|f\|^2\ge M.
$
Thus $\langle f,p(R)f\rangle\le(\lambda(r+2)-3)M$, reproducing the odd-$\lambda$ source bound.

Suppose equality in the cardinality bound and $M>0$. Then $f$ is simple by equality in $\|f\|^2\ge M$, and each $Rf(x)$ is either 0 or $\lambda$ by equality in the first inequality. Put $g=\lambda\mathbf1-Rf$, a nonnegative vector taking only values 0 and $\lambda$. Spectral equality gives $p(R)f=(\lambda(r+2)-3)\mathbf1$. Substituting $Rf=\lambda\mathbf1-g$ and $R^2f=\lambda r\mathbf1-Rg$ yields the pointwise identity
$
Rg+2g+3f=3\mathbf1.
$
The three terms on the left are nonnegative, so $g\le3/2$. Since $\lambda\ge3$, this forces $g=0$. The identity then forces $f=\mathbf1$, contradicting $\lambda<n+1$ (the full cube has ball count $n+1$). Thus equality is impossible.

### Even multiplicity limit

For any $x$ let $m=f(x)$. The vector $B^2f$ is a sum of $r$ ball counts, hence at most $r\lambda$. Also
$
(B^2f)(x)=(n+1)m+2\sum_{y:d(x,y)\in\{1,2\}}f(y)
$
because the intersection of two distinct radius-one balls in a binary cube has size 2 at distances 1 and 2, and size 0 at larger distances. Consequently $B^2f(x)\equiv m\pmod2$. For even $\lambda$ it follows that $B^2f(x)\le r\lambda-(m\bmod2)$. Using $R^2=B^2$ and $Rf\le\lambda$,
$
\langle f,p(R)f\rangle
\le \lambda(r+2)M-\sum_x [3f(x)^2+f(x)(f(x)\bmod2)]
\le(\lambda(r+2)-4)M.
$
The last inequality follows from $3m^2+m(m\bmod2)\ge4m$ for all nonnegative integers $m$, with equality only at 0 and 1. This recovers the even-$\lambda$ bound.

If its cardinality bound is attained, then equality throughout implies that $f$ is simple, $(B^2f)(c)=r\lambda-1$ for each codeword $c$, and $p(R)f=(\lambda(r+2)-4)\mathbf1$. Again put $g=\lambda\mathbf1-Rf$. Substitution gives
$
Rg+2g+3f=4\mathbf1.
$
Thus $g\le2$. Since here $\lambda\ge4$, every center has positive closed-ball count $Bf(x)\ge\lambda-2>0$.

For every codeword $c$, the sum of deficits $\lambda-Bf(x)$ over the closed ball at $c$ equals $r\lambda-B^2f(c)=1$. Because every center lies in at least one such ball, all deficits are 0 or 1. Let $h$ denote the number of deficient centers. Counting incidences between codewords and deficient centers gives $M=(\lambda-1)h$, since every codeword sees exactly one deficient center and every deficient center sees exactly $\lambda-1$ codewords. Summing all ball counts gives $h=\lambda N-rM$. Substituting $M/N=(\lambda(n+3)-4)/D$ into these two equations yields
$
0=(n-\lambda)(3\lambda-4).
$
Both factors are strictly positive in the even interior range $4\le\lambda\le n-1$. Contradiction.

This proves strict nonattainment for the stated full interior range. In the explicit Problem 3 parameters, $n=8$, $\lambda=3$, $N=256$, $D=96$, and $M<256\cdot30/96=80$. All arguments allow multiset multiplicities and do not require enumeration.

## Status and priority

Author proof complete; independent reviews and source-priority checks pending. Original arXiv v3 text inspected 2026-12-04 (Problem 3, p.10, and Theorem 4(a), p.5). The published 2021 journal version DOI 10.1109/TIT.2020.3046260 was identified but full journal text was not accessible. Scoped searches for the explicit length-8 size-80 problem and multiple-covering equivalent did not identify an earlier answer; this is not comprehensive novelty clearance. The source's upper bound is known and credited; the contribution is the new pointwise equality obstruction, not the spectral bound itself. No original verified-count increment before independent reviews and priority clearance. Problem 2 of the same source is already covered by Krotov's 2024 paper [Multifold 1-perfect codes](https://doi.org/10.1002/jcd.21947), so it is not claimed.
