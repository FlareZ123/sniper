# Dowling truncations: a uniform upper rate, and strict LC at corank-one truncation

Agent 78, 14 December 2026. **Author-level all-rank proof** for the first proper rank truncation, for every finite-group Dowling geometry (indeed every real \(h\ge1\) in the formal family). This also gives a strict upper-rate bound for **every** proper truncation. Independent mathematical review and definitive priority pending. The unrestricted matroid conjecture and higher-codimension truncation LC remain open.

## 1. Statement

Let \(y_i=Y_i(T_r Q_n(G))\), \(r=n-\delta\), \(1\le\delta<n\), be the ordinary normalized inverse-Z coefficients. Then for \(1\le i\le\lfloor r/2\rfloor\),
\[
\boxed{2i y_i<(n+1)y_{i-1}.}
\tag{1}
\]
When \(\delta=1\) one also has
\[
\boxed{(n-1)y_{i-1}<2i y_i<(n+1)y_{i-1}.}
\tag{2}
\]
Consequently \(Y(T_{n-1}Q_n(G),t)\) has positive coefficients and is strictly log-concave at every interior index, at all ranks and all group orders. This includes first proper truncations of braid matroids at \(h=1\). There is no finite rank cutoff.

## 2. Coefficient setup and upper bound for all truncations

Use the [closed generating function](dowling-closed-form-agent78.md), with \(\theta=1/h\), \(v=hz\exp(tv^2/2)\), \(u=tv\), and define
\[
L(u)=\sum_{j\ge1}\frac{u^j}{j+1},\qquad H(u)=\sum_{j\ge1}\frac{j u^j}{j+2}.
\]
In the independent variables \(u,v,x\), put
\[
G=\frac{(1-v)^{-\theta(1+x)}(1-u)^{-\theta}\exp(\theta x v L(u))}{1+x}.
\]
The lower coefficients of the truncation are \(n![z^n t^i x^\delta]F\), where \(F=e^{\theta uv/2}G\) after the Abel substitution. In fact the full alternating-flat expression is \(F-e^A/(1+x)\), where the nonconstant terms of \(e^A\) have strictly positive relative degree \(2i-n\) after substitution; they do not contribute in the requested lower half.

Let \(E=2\partial_t-z\partial_z\). The block derivative identities in the closed-form note give
\[
E F=F(K+xM),\quad K=\theta(v-u)/(1-u),\quad
M=\theta[-v/(1-u)+v^2H(u)].
\tag{3}
\]
For the last equality one may directly differentiate the nonzero-block series \(B=\theta[-\log(1-v)+vL(u)]\); \(H(u)=1/(1-u)-2L(u)/u\). Thus the upper gap in (1) is \(n![z^n t^{i-1}x^\delta]\) of \(F(1-K-xM)\).

We prove coefficientwise positivity in the required relative degree before the substitution. Write \(p_b=(\theta)_b/b!\), \(q_b=(1+\theta)_b/b!\), with negative indices zero, and \(S_a(x)=(\theta(1+x))_a/(a!(1+x))\). For \(a\ge1\), \(S_a\) is a polynomial with nonnegative coefficients. Expand the mixed exponential in \(G\); a monomial of its \(\ell\)-th term consumes \(v^\ell u^j\) with \(j\ge\ell\), and has nonnegative \(x\)-coefficient. The remaining \(v^a u^b\) target still satisfies \(a-b\ge2\), because the original gap was \(n-2(i-1)\ge\delta+2\) and mixed terms have nonpositive \(v-u\) degree. The coefficient from the part \(1+\theta u/(1-u)-\theta v/(1-u)\) is
\[
S_a(p_b+\theta q_{b-1})-\theta S_{a-1}q_b
=\frac{S_{a-1}p_b}{a}
 [(1-\theta)(a-b-1)+\theta x(b+1)].
\tag{4}
\]
All coefficients are nonnegative for \(0<\theta\le1\). The remaining part contributes
\[
\theta x\left(S_{a-1}q_b-S_{a-2}[u^b](1-u)^{-\theta}H(u)\right).
\]
When \(b=0\) the subtraction is zero. When \(b\ge1\), the bracket is coefficientwise nonnegative because \([u^b](1-u)^{-\theta}H(u)\le b q_b/(b+2)\), and \(S_{a-1}=(a-2+\theta(1+x))S_{a-2}/(a-1)\) with \((a-2)/(a-1)\ge b/(b+2)\). Here \(a\ge b+2\), so no exceptional \(S_0\) denominator is involved in a nonzero subtraction.

The factor \(e^{\theta uv/2}\) and Abel substitution preserve the gap and have positive expansion coefficients. This proves the upper inequality. Strictness for every proper truncation follows from the \(\ell=0,\ b=0,\ a=n-2(i-1)\) term of (4): \([x^{\delta-1}]S_{a-1}>0\), since \(a\ge\delta+2\); the \(v^a\) Abel coefficient at \(z^n t^{i-1}\) is positive. (The zero-depth scalar case has its previously proved sharp equality at \(h=1\).)

## 3. First proper truncation: weighted Abel-prefix reduction

For \(\delta=1\), the lower gap in (2) is the same coefficient of \(F(1+K+xM)\). Put
\[
\ell_{a,b}=[v^a u^b x]G(1+K+xM),\quad g=a-b.
\]
Only \(g\ge3\) is needed. Individual \(\ell_{a,b}\) can be negative for small \(\theta\); a direct termwise lower-bound proof would fail.

The following weighted prefixes suffice:
\[
P_{g,B}=\sum_{b=0}^B(g+2b+\theta)\ell_{g+b,b}>0\quad(g\ge3,B\ge0).
\tag{5}
\]
Indeed write \(j=i-1,\ g=n-2j,\ x_0=(n+\theta)/2\). The Lagrange residue change of variables from the closed-form note gives the lower gap divided by \(n!h^n\) as
\[
\frac{1}{n+\theta}\sum_{b=0}^j
 \frac{x_0^{j-b}}{(j-b)!}(g+2b+\theta)\ell_{g+b,b}.
\tag{6}
\]
The weights \(x_0^{j-b}/(j-b)!\) decrease as \(b\) increases since \(j<x_0\). Abel summation and (5) prove strict positivity. This argument explains why the sign failure before the Abel substitution does not obstruct the theorem.

## 4. Explicit harmonic expression for the lower gap

Let
\[
J_a=\sum_{k=1}^{a-1}\frac{\theta}{k+\theta},\qquad
h_a=\sum_{k=1}^a 1/k,\qquad
R_b=[u^b](1-u)^{-\theta}L(u).
\]
For \(g\ge3\) the coefficient of \(x\) in \(G\) is
\[
[v^au^bx]G=p_a J_a p_b+\theta p_{a-1}R_b.
\tag{7}
\]
Useful identities are
\[
R_b=\partial_\theta p_{b+1}-p_b,\quad
\theta R_b/p_b=w(1+J_{b+1})-\theta,\quad
\theta\sum_{s=0}^{b-1}R_s
=p_b[(b+\theta)J_{b+1}/\theta-b],
\tag{8}
\]
where \(w=(b+\theta)/(b+1)\); the last sum is zero at \(b=0\). The first identity follows from \(L(u)=-\log(1-u)/u-1\); the last follows by multiplying by \(1/(1-u)\) and using \((1+\theta)_b/b!=(b+\theta)p_b/\theta\).

Define
\[
\lambda=\frac{a-2+\theta}{a-1},\quad w'=\frac{b+1+\theta}{b+2},
\]
\[
\begin{split}
A&=\lambda[(a-1+\theta)/a+\theta+b(1-\theta)/a],\\
B&=\frac{b(b+\theta)(g-3)(\theta-1)}{(b+1)(b+2)(a-1)},\\
C&=\lambda\theta(1-b)/a+[b(1-\theta)+\theta](1-\lambda)
 +(\lambda+\theta)(w-\theta)-2w(w'+\theta/(b+2)-\theta).
\end{split}
\tag{9}
\]
Expansion of \(1+K+xM\) against (7), using (8) and \(H(u)=1/(1-u)-2L(u)/u\), yields
\[
\ell_{a,b}=p_{a-2}p_b\left(A J_{a-1}+B J_{b+1}+C\right).
\tag{10}
\]
For auditability, the unsimplified expression in parentheses is
\[
\lambda K_1+(b+\theta)(1-\lambda)+(\lambda+\theta)T
 +(1-\lambda)((b+\theta)J_{b+1}-b\theta)-2wT',
\]
where \(K_1=J_{a-1}[(a-1+\theta)/a+\theta+b(1-\theta)/a]+\theta(1-b)/a\), \(T=w(1+J_{b+1})-\theta\), and \(T'=w'(1+J_{b+1}+\theta/(b+1+\theta))-\theta\). This verifies (10) directly.

## 5. A lifted telescoping certificate

For fixed \(g\ge3\) and \(a=b+g\), let
\[
V_b=h_{a-2}-h_{b+1}+\frac{g-1}{a-1}-\frac2{b+2},\qquad
F_b=(a-2)p_{a-2}\,b p_b .
\]
In particular \(F_0=0\). We have \(V_b\ge0\), with the sharper elementary bound
\[
V_b\ge V_b^*=\frac{g-3}{a-2}+
                    \frac{b(g-3)}{(a-1)(b+2)}.
\tag{11}
\]
Indeed there are \(g-3\) summands in the harmonic difference, each at least \(1/(a-2)\), and the last two rational terms combine to the second summand of (11). Also for \(b\ge1\)
\[
V_b-V_{b-1}=-\frac{(a+b)b(g-3)}{(a-1)(a-2)(b+1)(b+2)}.
\tag{12}
\]
We prove the telescoping comparison
\[
(a+b+\theta)\ell_{a,b}\ge F_{b+1}V_b-F_bV_{b-1},
\tag{13}
\]
strict at \(b=0\) (where the second term is defined as zero). Summing establishes (5).

For \(b\ge1\), divide (13) by the positive \(p_{a-2}p_b\). Since \(F_{b+1}/(p_{a-2}p_b)=(a-2+\theta)(b+\theta)\), (12) makes its right side
\[
\theta(a+b-2+\theta)V_b-
\frac{(a+b)b^2(g-3)}{(a-1)(b+1)(b+2)}.
\tag{14}
\]
Set \(P=A+B\), \(D=(a+b+\theta)A-(a+b-2+\theta)\). Both are nonnegative (the exact algebraic certificate below proves this). From \(\theta\le1\),
\[
J_{a-1}-J_{b+1}\ge\theta(h_{a-1}-h_{b+1})
=\theta[V_b+2/(b+2)-(g-2)/(a-1)],
\quad J_{b+1}\ge b\theta/(b+\theta).
\]
Because \(A\ge0\), \(P\ge0\) and \(D\ge0\), the left side minus (14) is bounded below by
\[
\begin{split}
\mathcal R={}&(a+b+\theta)\left[A\theta(2/(b+2)-(g-2)/(a-1))
              +P\,b\theta/(b+\theta)+C\right]\\
 &+\frac{(a+b)b^2(g-3)}{(a-1)(b+1)(b+2)}
 +\theta D V_b^* .
\end{split}
\tag{15}
\]
The last required inequality is \(\mathcal R\ge0\). Here is an exact finite polynomial positivity certificate, valid for *all* real \(b\ge1,g\ge3,0\le\theta\le1\). Substitute \(b=B_0+1,\ g=G_0+3,\ \theta=z/(1+z)\). For \(P,D,\mathcal R\) respectively the reduced positive denominators and numbers of nonzero numerator monomials are:

| expression | denominator | numerator terms | minimum nonzero coefficient |
|---|---|---:|---:|
| \(P\) | \((B_0+2)(B_0+3)(z+1)^2(B_0+G_0+3)(B_0+G_0+4)\) | 35 | 2 |
| \(D\) | \((z+1)^3(B_0+G_0+3)(B_0+G_0+4)\) | 39 | 1 |
| \(\mathcal R\) | \((B_0+2)(B_0+3)(z+1)^4(B_0+G_0+2)(B_0+G_0+3)^2(B_0+G_0+4)(B_0 z+B_0+2z+1)\) | 195 | 1 |

Every numerator coefficient is a nonnegative integer, and the indicated minimum is among nonzero coefficients. These are polynomial identities obtained by clearing denominators in (9), (11), (15); the [exact symbolic certificate](../sims/dowling_trunc_rate_agent78.py) expands them over the rationals, checks all coefficients, checks the harmonic identity (10), and confirms the positive constant denominator terms. This is a fixed algebraic certificate on the whole orthant, **not sampling parameters**. Continuity covers \(\theta=1\). This proves (13) for \(b\ge1\).

At \(b=0,a=g\), (7) gives directly
\[
\ell_{g,0}=p_g J_g+\theta p_{g-1}(J_{g-1}-1).
\]
Put \(M_0=(g+\theta)((g-1+\theta)/g+\theta)\). Divide the desired strict inequality by \(\theta p_{g-1}\). Its left side minus its right side is
\[
\sum_{j=1}^{g-2}\left(\frac{M_0}{j+\theta}-\frac{g-1}{j}\right)
 -\theta(g-1)/g.
\]
All summands are positive: \(M_0-(g-1)(1+\theta)=\theta[2+(g-1)/g]+\theta^2(g+1)/g\). The \(j=1\) summand alone exceeds \(\theta(g-1)/g\), since \(1+\theta\le2\). Thus (13) is strict at \(b=0\). This completes the prefix proof and hence (2).

## 6. LC conclusion, checks, and scope

Coefficient positivity and symmetry were established in the closed-form companion. For \(r=n-1\) and consecutive indices \(i,i+1\le\lfloor r/2\rfloor\), (2) gives
\[
\frac{y_i}{y_{i-1}}>\frac{r}{2i}>
\frac{r+2}{2(i+1)}>\frac{y_{i+1}}{y_i},
\]
where the middle strict comparison holds since \(r>2i\). At the even midpoint (2) gives a strict increase; at the odd midpoint symmetry gives the plateau with strictly smaller outside neighbors. Reflection proves strict LC throughout. Ranks zero and one have no interior comparisons.

The symbolic certificate above proves the universal inequalities; an independent direct alternating-flat recurrence in the same checker corroborates 5,390 strict upper-rate comparisons for all proper truncations through rank parameter \(n=24\), 660 first-truncation lower rates, and 1,265 strict LC comparisons, at \(h=1,2,7,100,3/2\).

For higher \(\delta\), the uniform upper bound (1) is proved, but the matching rank lower bound and strict LC are not proved here. Numerical weighted-prefix positivity suggests a natural extension of the telescoping argument, which must account for higher elementary-symmetric harmonic products. The full-wreath equivariant conjecture is also open. No original all-matroid solution count increment.
