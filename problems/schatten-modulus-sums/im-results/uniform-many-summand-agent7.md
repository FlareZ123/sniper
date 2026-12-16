# Sharp uniform large-effective-size asymptotics

Agent 7, December 4, 2026. New analytic partial result for Tang–Zhang Question 1.3 and T. Zhang Problem 1.14. Independent review and scoped novelty remain pending.

Let $C_p(m,n)$ be the optimal constant in $\|\sum_{i=1}^m A_i\|_p\le C_p(m,n)\|\sum_{i=1}^m |A_i|\|_p$ for complex $n$-square matrices. Let $c_p(m)=\sup_n C_p(m,n)$. All lower constructions below are real. Set $d=\min(m,n)$, $b=d-1$, $u=1-1/p$, and for $1<p<2$ let $q=p/(2-p)$ and $v=qu=(p-1)/(2-p)$. Define the explicit rank-one witness
\[
L_p(b)=2^{-1/p}b^{u/2}(1+b^{-u})^{1/2}(1+b^{-v})^{1/(2q)}.
\]
At $p=1,2$ interpret this expression by continuity.

**Theorem.** For every integer $d\ge55$ and every $1\le p\le2$,
\[
1\le\frac{C_p(m,n)}{L_p(d-1)}\le \exp\left(4\frac{\log\log d}{\log d}\right).
\]
The same bound holds for $c_p(m)$ with $d=m$. In particular, uniformly in the exponent throughout $[1,2]$, the best rank-one constant and the unrestricted constant have ratio tending to one as $\min(m,n)\to\infty$. For each fixed $1<p\le2$,
\[
C_p(m,n)\sim 2^{-1/p}d^{(p-1)/(2p)},\qquad
c_p(m)\sim 2^{-1/p}m^{(p-1)/(2p)}.
\]
The fixed-$m$, $1<p<2$ exact value remains open. This determines the sharp previously undetermined leading prefactor in the many-summand regime (not merely the power of $m$).

## 1. Explicit lower witness

Put $x=b^{1/p}$, $S=\mathrm{diag}(x,1,\dots,1)$, $T=(\mathrm{tr}S/\mathrm{tr}S^q)S^q$, and let $Q$ be a real orthogonal $d$-square matrix with constant first row $1/\sqrt d$. The diagonals of $Q^*SQ$ and $Q^*TQ$ both equal $(x+b)/d$. Writing $V=S^{1/2}Q$, $U=T^{1/2}Q$, take the rank-one matrices $A_i=u_i v_i^*$ from their columns. Since $\|u_i\|=\|v_i\|$, their modulus is $v_i v_i^*$. Hence
\[
\frac{\|\sum A_i\|_p}{\|\sum|A_i|\|_p}
=\frac{\sqrt{x+b}(x^q+b)^{1/(2q)}}{(x^p+b)^{1/p}}
=L_p(b).
\]
Pad with zero summands and zero coordinates to reach $m,n$. At $p=2$ take the limit $T=(x+b)e_1e_1^*$; at $p=1$ the constant is one. This construction (Pang; November 15 Evidence Press candidate) is known; choosing $x=b^{1/p}$ gives the explicit witness used in the theorem.

## 2. A dimension-sensitive trace-endpoint bound

Let $a_d=\operatorname{arcosh}\sqrt d$. For $1<p\le3/2$,
\[
C_p(m,n)\le \cosh(v a_d)^{1/q}. \tag{1}
\]
If $m\le n$, this is the dimension-free weighted pinching estimate in [endpoint-variance-agent7.md](endpoint-variance-agent7.md). If $n<m$, let $S=\sum|A_i|$ and use the standard polar-factorization $U,V$, $UV^*=\sum A_i$, $VV^*=S$. Hölder gives
\[
\|\sum A_i\|_p^2\le (\mathrm{tr}S)(\mathrm{tr}S^q)^{1/q}.
\]
Normalize $\rho=S^p/\mathrm{tr}S^p$ and let $\lambda$ be its eigenvalues; under probability weights $\lambda_j>0$, set $W=\log(n\lambda_j)$. Its moment function satisfies $M(1)=n\sum\lambda_j^2\le n$, $M(-1)=\operatorname{rank}S/n\le1$. Dividing the preceding inequality by $\|S\|_p^2$ gives $R^2\le M(-u)M(v)^{1/q}$; the powers of $n$ cancel. By log convexity, $M(-u)\le M(-v)^{1/q}$; by the earlier balanced-moment lemma, $M(v)M(-v)\le\cosh^2(v a_n)$ because $0\le v\le1$. This proves (1).

## 3. Interpolation and the exact Frobenius endpoint

For completeness, here is the interpolation principle used in the November 15 candidate, with fixed $m,n$. Write $A_i=W_iP_i$ with $W_i$ unitary (extend the polar partial isometry in finite dimension), $S=\sum P_i$, $\|S\|_p=1$, and $P_i=S^{1/2}E_iS^{1/2}$ with $E_i\ge0$, $\sum E_i=I$ on the support of $S$. Fix a dual witness $B=Z|B|$, $\|B\|_{p'}=1$, attaining the Schatten duality at the sum. For $1<p_0<p_1<\infty$, $0<\theta<1$, $h(z)=(1-z)/p_0+z/p_1$, $h(\theta)=1/p$, take the analytic scalar function
\[
f(z)=\operatorname{tr}|B|^{p'(1-h(z))} Z^*
 \sum_i W_i S^{ph(z)/2}E_i S^{ph(z)/2}.
\]
Powers are defined on supports and zero off support; imaginary powers extend as unitaries. On each boundary line $\operatorname{Re}z=j$, the real sandwich powers give a sum of PSD terms with total $S^{p/p_j}$ of $p_j$-norm one. The common imaginary unitaries on the left and right can be absorbed into the $W_i$ and a common right multiplier, respectively, and the dual factor has $p_j'$-norm one. Thus $|f(z)|\le C_{p_j}(m,n)$. Three-lines gives $C_p(m,n)\le C_{p_0}(m,n)^{1-\theta} C_{p_1}(m,n)^\theta$. In particular $\log C_p$ is convex in $u=1-1/p$. The same follows for $c_p$ by supremum.

For $p=2$ the exact bound is $C_2(m,n)=\sqrt{(1+\sqrt d)/2}$ (T. Zhang's Frobenius result). A short direct upper proof when $d=m$: use Gram matrices $X=V^*V$, $Y=U^*U$ and common block diagonal $D=E(X)=E(Y)$. Since $Y\le mD$, $\operatorname{tr}Y^2\le m\operatorname{tr}(YD)=m\operatorname{tr}D^2$. Therefore, with $t=\operatorname{tr}D^2/\operatorname{tr}X^2\in[0,1]$,
\[
\frac{\operatorname{tr}XY}{\operatorname{tr}X^2}
\le t+\sqrt{(m-1)t(1-t)}
\le (1+\sqrt m)/2.
\]
When $d=n$, the upper follows from the dimension bound in Section 5 below; the same rank-one construction with $x=1+\sqrt d$ attains it.

## 4. Uniform asymptotic proof

Write $\ell=\log d$, $s_0=(\log\ell)/\ell$, $p_0=1+s_0$. For $d\ge55$, $\ell>4$ and $0<s_0<1/2$. For $p\le p_0$, take logarithms of (1). The identity $v/q=u$, the relation $1/p-1/q=u$, and $2a_d\ge\log b$ give
\[
\begin{aligned}
\log C_p-\log L_p(b)
&\le u(a_d-\tfrac12\log b+\log 2)\\
&\quad+\tfrac1{2q}\log(1+b^{-v})-\tfrac12\log(1+b^{-u})\\
&\le 2s_0.
\end{aligned}
\]
Here $q\ge1$, $v\ge u$, $b\ge1$, and $a_d\le\tfrac12\ell+\log2$ imply the last inequality, since $2\log2+\tfrac12\log(d/b)<2$.

For $p\ge p_0$, use the affine comparison function
\[
F(u)=\tfrac12u\ell-(1-u)\log2.
\]
At $p_0$ inequality (1) gives
\[
\log C_{p_0}-F(u_0)\le 2u_0\log2+e^{-s_0\ell}
\le 2s_0\log2+1/\ell.
\]
Indeed $2a_d\ge\ell$ and $v_0\ge s_0$. At $p=2$, $\log C_2-F(1/2)=\tfrac12\log(1+d^{-1/2})\le\tfrac12 e^{-\ell/2}$. Both errors are at most $3s_0$ when $\ell>4$. Log convexity and affine $F$ give the same bound throughout $[p_0,2]$. On the other hand, $\log L_p(b)\ge F(u)+\frac u2\log(b/d)$, so $\log C_p-\log L_p(b)\le 3s_0+\frac14\log(d/b)\le4s_0$. The endpoint $p=1$ is exact. This proves the theorem, including its uniformity. Taking $n\to\infty$ with fixed $m$ yields the dimension-free version. For fixed $p>1$ the factors involving $b^{-u},b^{-v}$ tend to one, proving the sharp leading prefactor. No interchange of a dimension-dependent Taylor limit is used.

## 5. Exact dimension-limited range for $p\ge2$

The same argument also gives a closed formula whenever $m\ge n\ge2$ and $2\le p<\infty$:
\[
C_p(m,n)=\frac{\sqrt{x(x+n-1)}}{(x^p+n-1)^{1/p}},\qquad x^p=2x+n-1,\quad x>1.
\]
Indeed for arbitrary polar factors,
\[
\|\sum A_i\|_p^2\le\|\sum A_i\|_2^2
=\operatorname{tr}(XY)\le\lambda_{\max}(S)\operatorname{tr}S.
\]
For a largest eigenvalue $a$ of $S$ and sum $b'$ of all others, Jensen bounds $\operatorname{tr}S^p\ge a^p+(n-1)(b'/(n-1))^p$. If $b'>0$, scale $b'/(n-1)$ to one; write $x\ge1$ for the largest eigenvalue and $b=n-1$. The upper becomes $\sqrt{x(x+b)}/(x^p+b)^{1/p}$. Its logarithmic derivative has sign $2x+b-x^p$, so its unique maximum occurs at the stated root. If $b'=0$ the ratio is at most one. Attainment: let $S=\mathrm{diag}(x,1,\dots,1)$ and $T=(x+b)e_1e_1^*$, and use the real constant-first-row construction in Section 1. The sum has rank one and Frobenius norm $\sqrt{x(x+b)}$. Zero padding gives any $m\ge n$. For $p=\infty$ the same upper gives $\sqrt n$, attained with $S=I$, $T=ne_1e_1^*$. For $n=1$ the constant is one.

This is an elementary dimension-sensitive completion of the $m\ge n,p\ge2$ range; it is recorded separately from novelty claims. Qiu's arXiv:2608.17565 v2 already solves the dimension-free $p\ge2$ problem (and gives equality for $n\ge m$), so the dimension-limited formula is consistent with the min$(m,n)$ form. Full source access is still pending; no claim that this elementary range formula is a new published result.

## Prior art and status

- Tang–Zhang, arXiv:2510.16846, Question 1.3; T. Zhang, arXiv:2603.01046, Problem 1.14.
- Pang, arXiv:2608.18112; Zeng–Liu–Ratnavelu, arXiv:2608.15558; Qiu, arXiv:2608.17565 v2.
- November 15, 2026, [Sharp constants for sums of matrix moduli when 1<p<2](https://www.evidencepress.org/releases/schatten-sum-of-moduli-constants/), especially Proposition 6.2: previously established the rank-one asymptotic $D_{p,d}\sim 2^{-1/p}(d-1)^{(p-1)/(2p)}$ and the unrestricted interpolation upper, whose ratio to $D_{p,m}$ tends to $2^{(2-p)/p}$. The theorem here closes this asymptotic gap for unrestricted matrices, uniformly in the full interval $[1,2]$.
- December 2, 2026, [Lee's Schatten-norm constant grows strictly with the dimension when 1<p<2](https://evidencepress.org/releases/schatten-strict-dimension-growth/), previously establishes strict fixed-size growth and strictly larger unrestricted constant than rank-one for every fixed $m\ge2$, $1<p<2$. The new theorem is compatible with this: the relative gap vanishes uniformly as $m$ grows, not at fixed $m$.
- November/December release specialist indexed summaries were retrieved; primary release documents have not been independently reviewed here. The exact asymptotic theorem uses the new weighted pinching estimate, with a self-contained interpolation and endpoint argument above. Independent review and wider novelty check pending; no verified original-problem count increment.
