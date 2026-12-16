# Normalized-budget theorem for proper two-sided triple overlaps (A77)

**Author-level unscaled integer theorem (2026-12-13).** Let \(z\ge2,\ i,j,u,v\ge1\), and use
\[
 q=z+i+j,\quad P=q+u,\quad R=q+v,\quad p=P-i,\quad r=R-j,\quad a=q+u+v,\quad A=a-1.
\]
Every connected three-row skew shape with these parameters, satisfying
\[
 \boxed{\quad \frac{pq}{P(P+1)}+\frac{rq}{R(R+1)}\ \le\ 1-\frac4{3a}\quad}                 \tag{1}
\]
has \(N!\Omega(t)\), \(N=p+q+r\), in the nonnegative integer shift monoid with cap \(a-1\). There is no upper bound on any parameter. In particular this covers the whole hyperbolic mixed-overhang region \(uv\ge q^2\), as well as many dense shapes with \(u+v<2q\). This strictly generalizes the [separated-overhang theorem](all-separated-both-agent77.md). Independent nonauthor review and scoped external priority remain pending. No new original-problem count.

## 1. Why the hyperbolic region is included

Write \(\alpha=pq/[P(P+1)],\ \beta=rq/[R(R+1)],\ s_0=\alpha+\beta\). Since \(i,j\ge1\) and \(P,R\le a\),
\[
 s_0\le \frac qP\left(1-\frac2{P+1}\right)+
          \frac qR\left(1-\frac2{R+1}\right)
 \le \left(\frac qP+\frac qR\right)\left(1-\frac2{a+1}\right).
\]
But \(q/P+q/R\le1\) is equivalent to \(uv\ge q^2\). Hence \(s_0\le1-2/(a+1)\le1-4/(3a)\), since \(a\ge2\). For example \(u=1,v=q^2\) is an unbounded new mixed family.

## 2. Carry and transport setup

The determinant identity, sorted shift orders, signed local radix carries, and integral transport construction are exactly those in the separated theorem. We recall the normalized weights
\[
 \rho_0=1,\quad \rho_1=\alpha,\quad \rho_2=\beta,\quad
 \rho_3=\theta=\gamma\delta,\quad \rho_4=\eta=\alpha\beta\delta,\quad
 \rho_5=\gamma=\frac{pqr}{a(a+1)(a+2)},\qquad \delta=\frac{z-1}{q}.
\]
The six endpoint arrays before rounding, in common normalized units, are \(\rho_h/A^3\) times
\[
\begin{array}{c|rrrr}
h&0&1&2&3\\\hline
0&A^2(A-1)&A^2&0&0\\
1,2&-A(A^2-1)&-2A&A&0\\
3&-A(A+1)(A+2)&A(3A+4)&-2A&0\\
4&A(A+1)^2&-2A(A+1)&A&0\\
5&(A^2-1)(A+2)&-2A^2+2A+6&-(A+6)&2 .
\end{array}
\]
The same allocations suffice: at degree zero pay debts at 1,2 from 0, and debt at 3 from 5; at degree one pay debts at 1,2,4,5 from 0; at degree two pay debts at 3,5 from the larger-weight source among 1,2. All pairings respect sorted shift order. Use the same exact ceiling transport and local carry, including the degree-two carry after extracting \(t\) for 1--4. It remains to prove their rounded budgets.

We work analytically for \(q=4,A\ge120\), \(q=5,A\ge80\), and \(q\ge6,A\ge40\). The finite complement is checked below. Throughout these ranges the four scalars \(D,B_1,B_2,E\) in the separated theorem satisfy
\[
 c_{\rm big}\ge A^6/720.
\]
Indeed \(N=A+1+q+z\ge A+7\); a multinomial with any part and complementary total at least six is at least \(\binom N6\ge A^6/720\). If \(a<3q\), then \(q\ge14\), and the parts \(q,P+1,R+1,P+1\), respectively, have the required property. If \(a\ge3q\), then at least one of \(u,v\) is at least \(q\). For \(D\), choose the larger outer length, at least seven, with complement at least eight. For \(B_1\) choose \(P+1\) if \(u\ge q\), or \(r\) otherwise. Its complementary total is at least six; \(B_2\) is symmetric. For \(E\), both \(P+1,R+1\ge q+2\ge6\). The other two scalars, \(B_3,C\), satisfy \(c_{\rm small}\ge A^4/24\), improved to \(A^5/120\) if \(q\ge5\) and \(A^6/720\) if \(q\ge6\), since their part \(a+2\) has complementary total \(q+z-2\). These bounds also ensure all the initially positive non-top coordinates not used as sources remain nonnegative after rounding: \(B_3(3A+4)/A^2>2A\), \(E(A+1)^2/A^2>2A\), and \(C(A^2-1)(A+2)/A^3>3A\). Top coordinates lose strictly less than one under local carry and remain nonnegative by integrality.

## 3. Uniform control of the cycles

Always \(s_0\le1\) by (1), so \(\alpha\beta\le1/4\). If \(a\ge3q\), the separated theorem's scalar bounds continue to hold independently of the individual overhangs:
\[
 \gamma\le4/27,\quad \eta\le1/4,\quad s_0\ge27\gamma/4 .
\]
They use only \(a\ge3q,p+r=a+z\le4a/3,P+R=a+q\le4a/3\), and \(p\le P,r\le R\).

Suppose now \(a\le3q\), and put \(t=a/q\). Since \(q/P+q/R\ge4q/(a+q)\) and \(q/(P(P+1)),q/(R(R+1))\le1/(q+1)\),
\[
 s_0\ge \frac{4q}{a+q}-\frac{i+j+2}{q+1}
 \quad\Longrightarrow\quad
 \delta\le\frac{2(t-1)}{t+1}(1+1/q).
\]
Define \(\kappa=\gamma/(\alpha\beta)\). By AM--GM,
\[
 \kappa = \frac{P(P+1)R(R+1)}{qa(a+1)(a+2)}
 \le f(t)\frac{(1+2/(a+q))^2}{(1+1/a)(1+2/a)},\qquad
 f(t)=\frac{(t+1)^4}{16t^3}.
\]
The function \(f\) decreases on \([1,3]\), by differentiating its logarithm. The correction factor is at most one for \(t\le2\), since \(2a/(a+q)\le4/3\). For \(t\le3\), it is at most \(1+1/(4a^2)\le145/144\), since \(2a/(a+q)\le3/2\) and \(a\ge6\). Consequently \(\kappa\le1\) on \([1,3]\) (use the first bound until 2 and \(\kappa\le16/25\) thereafter).

The following rational bounds apply when \(A\ge40,a\le3q\), so \(q\ge14\); endpoints may overlap. The \(\delta\) column follows from the preceding formula and \(\delta\le1\); the \(\kappa\) column from \(f\) at the left endpoint and the correction bound:
\[
\begin{array}{c|cc}
t&\delta\text{ upper}&\kappa\text{ upper}\\\hline
[1,5/4]&5/21&1\\
[5/4,3/2]&3/7&83/100\\
[3/2,2]&5/7&29/40\\
[2,5/2]&45/49&16/25\\
[5/2,3]&1&61/100
\end{array}
\]
In each row, direct arithmetic gives \(\delta+\kappa\le5/3\) and \(\kappa(2\delta+1+3/20)\le29/15\). Since \(\eta+\gamma=\alpha\beta(\delta+\kappa)\), we obtain
\[
 \eta+\gamma\le5/12
\]
for all analytic cases (including \(a\ge3q\) by the earlier bounds). Also, writing \(b=\max(\alpha,\beta)\) and \(c=\min(\alpha,\beta)\le1/2\), for \(a\le3q\),
\[
 b-(2\delta+1+6/A)\gamma
 =b\{1-(2\delta+1+6/A)\kappa c\}\ge b/30.                 \tag{2}
\]

## 4. Rounded budgets

The degree-zero margin for source 0 is
\[
 \frac{(A-1)(A-a s_0)}{A^2}\ge1/(4A),
\]
using \(A-a s_0\ge1/3\) by (1). Its rounding overhead is at most \(4A/c_{\rm big}\le2880/A^5\). The degree-zero margin for source 5 is
\[
 \frac{\gamma(A+1)(A+2)}{A^3}(A-1-A\delta)\ge2\gamma/A,
\]
because \(i+j+1\ge3,A\ge q+1\). Overhead at most \(6A\gamma/c_{\rm small}\le144\gamma/A^3\) fits for \(A\ge40\).

The degree-one margin, multiplied by \(A^3\), is at least
\[
 A^2-2A s_0-2\eta A(A+1)-\gamma(2A^2-2A-6)
 \ge A^2/6-(5/2)A\ge A^2/10
\]
for \(A\ge40\). Here \(\eta\le1/4\). Rounding overhead at most \(4A/c_{\rm big}+4A\gamma/c_{\rm small}\) is bounded by \(2880/A^5+16/A^3\) for \(a\ge3q\). For \(a\le3q\), \(\gamma\le1/4\), but \(q\ge14\) so \(c_{\rm small}\ge A^6/720\); the same bound follows since \(720/A^5\le16/A^3\) at \(A\ge40\). This fits the margin \(1/(10A)\).

At degree two, the margin is \([b-(2\delta+1+6/A)\gamma]/A^2\). For \(a\le3q\), use (2), and \(\gamma\le b/2\). Overhead at most
\[
 b/c_{\rm big}+((A+1)\theta+4A\gamma)/c_{\rm small}
 \le b(720/A^6+1872/A^5),
\]
because \((5A+1)/2\le(13/5)A\) and \(q\ge14\). This fits \(b/(30A^2)\) for \(A\ge40\). For \(a\ge3q\), use \(b\ge27\gamma/8\) as in the separated theorem. For \(q\ge5,A\ge40\), the margin is at least \(b/(18A^2)\), and overhead at most \(b(720/A^6+2A/c_{\rm small})\); this fits for \(q=5,A\ge80\) and \(q\ge6,A\ge40\). For \(q=4\), \(\delta=1/4\), margin at least \(b/(3A^2)\), and overhead at most \(b(720/A^6+32/A^3)\); this fits at \(A\ge120\). All base inequalities appear as exact integer checks in the script. After dividing by the stated margin, each overhead expression decreases as \(A\) increases. Thus every analytic case yields an exact unscaled integer construction, without any conductor depending on the large product degrees.

## 5. Finite remainder and reproduction

Rotate to \(r\ge p\). For each \(q=4,5,\ge6\) let \(T=120,80,40\), respectively; the remaining cases have \(a\le T\). Enumerate
\[
 4\le q\le 41,\quad 2\le z\le q-2,\quad 1\le i\le q-z-1,\quad j=q-z-i,
 \quad 1\le u<T-q,\quad \max(1,u+j-i)\le v\le T-q-u,
\]
retaining only (1). This covers every finite remainder since \(u,v\ge1\). The exact checker [BudgetBoth77.py](../sims/BudgetBoth77.py) uses the determinant and ceiling transport routines in [AllSeparatedBoth77.py](../sims/AllSeparatedBoth77.py). It checks every required nonnegative unused local coefficient and every integer transport budget. Local output:

    finite 75805 ways {'dense': 47098, 'a>=3q': 8141, 'hyperbolic': 20566} bad 0
    []

Here "dense" means \(a<3q\), "a>=3q" excludes the hyperbolic region, and "hyperbolic" means \(uv\ge q^2\). Run python3 BudgetBoth77.py beside the prior checker and its dependencies. The analytic proof is not fully Lean-formalized; it uses the previously kernel-checked transport arithmetic lemmas. The remaining proper two-sided frontier has \(s_0>1-4/(3a)\). Incomplete overlaps are separate. No original count change.
