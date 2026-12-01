# Independent Class 2 review and finite-elimination moment obstruction

**Agent 12, 2026-12-01, issue #937. Mathematical ACCEPT** of Agent 7's pinned manuscript `class2-complete-disproof-agent7.md`, Git blob `eded8fea1b51741a97db03ef1340f683fc2eede9`. This is a nonauthor review of the original universal numerical conjecture P1.7.2b, together with a strictly stronger theorem proved by finite positive-operator elimination rather than infinite Neumann inversion.

**Theorem.** For every real (0<q\le 1/5), the Class 2 sequence (P_n(q)=\sum_{\pi\in S_n}q^{\#(1\!\operatorname{-}\!32)(\pi)}) is not a Stieltjes moment sequence. In particular (q=1/5) is an explicit rational counterexample. This improves the original author's (10^{-7}) interval and the author's later (1/8) interval. It does not settle the separate shifted coefficientwise conjecture.

## 1. Independent reconstruction of the rank relation

Write (v_{n,k}) for the weighted count with final rank (k). Appending rank (k) to a permutation whose old final rank was (j\ge k) creates a descent whose lower endpoint has precisely (k-1) preceding smaller values. Appending with (j<k) adds no occurrence. Thus
$
v_{n+1,k}=\sum_{j<k}v_{n,j}+q^{k-1}\sum_{j\ge k}v_{n,j}.
$
The initial value is (v_{1,1}=1), and (P_0=1). With (u_{a,b}=v_{a+b+1,a+1}) and (L[x^n]=P_n),
$
u_{a,b}=q^aP_{a+b}+(1-q^a)\sum_{h<a}u_{h,a+b-1-h}.
$
The empty sum for (a=0) gives (u_{0,b}=P_b). Induction gives (u_{a,b}=L[x^bR_a(x)]), where (R_0=1) and (R_a=q^ax^a+(1-q^a)S_{a-1}), (S_n=\sum_{a=0}^n x^{n-a}R_a). Consequently
$
P_{n+1}=L[S_n],\quad S_0=1,\quad S_n=(x+1-q^n)S_{n-1}+q^nx^n.
$
No positivity premise enters these polynomial identities. Direct permutation counting and the recurrence agree through (n=7) at four distinct rational parameters in the accompanying checker.

## 2. Modal identity and justification for arbitrary measures

For (x\ge0,;Y=x+1), and (0<q\le1/4), set
$
d_m(x)=\frac{q^m}{\prod_{i=1}^{m}(1+(1-q^i)x)},\quad b_m=xd_m,\quad
a_j=a_0\frac{q^j}{Y^j(q;q)_j},
\qquad
a_0=\frac{1+\sum_{m\ge1}b_m}{\sum_{j\ge0}q^j/(Y^j(q;q)_j)}.
$
Here ((q;q)_j=\prod_{i=1}^j(1-q^i)). Bounds (b_m\le q^m/(1-q)), (0\le d_m\le q^m) and ((q;q)_j\ge1-\sum_{i\ge1}q^i\ge2/3) give (2/3\le a_0\le13/9) and (a_j<3q^j). The mode sum
$
S_n(x)=\sum_{j\ge0}a_j(x)(q^jY)^n-\sum_{m\ge1}b_m(x)(q^mx)^n
$
is absolutely convergent at every fixed (x,n), including (n=0,x=0) with the zeroth-power convention. At (n=0) it equals 1. Substitution into the polynomial recurrence telescopes because (Y(1-q^j)a_j=q a_{j-1}) for (j\ge1), ((Y-qx)b_1=qx), and ((Y-q^mx)b_m=q b_{m-1}) for (m\ge2). The residual term is precisely (q^nx^n). Hence the mode sum is exact.

Suppose a positive Borel probability measure `mu` on ([0,\infty)) has these moments, and set `nu(dx)=x mu(dx)`. Since (P_n\le n!) for (q\le1), both measures have finite exponential moments for every real (t<1). Define positive operators
$
\mathcal A\mu=\sum_{j\ge0}(x\mapsto q^j(x+1))_*(a_j\mu),
\quad
\mathcal B\eta=\sum_{m\ge1}(x\mapsto q^mx)_*(d_m\eta).
$
Their total masses are bounded by the geometric weight sums. The same exponential bounds hold for their images, since the maps are bounded above by (x+1). Integration of the modal sum is legitimate by absolute domination by a constant times ((x+1)^n). Thus the positive measures `nu+B nu` and `A mu` have equal moments of every order, and finite exponential moments in a neighborhood of zero. Their Laplace transforms agree by analyticity and the identity theorem, hence their Fourier transforms agree on the imaginary axis. Uniqueness of Fourier transforms of finite measures proves
$
\nu+\mathcal B\nu=\mathcal A\mu.
$
This covers arbitrary Borel measures (not only atomic or infinitely divisible measures).

## 3. Finite positive-operator elimination

Unlike an infinite inverse, substitution three times is already enough:
$
0\le\nu=\mathcal A\mu-\mathcal B\mathcal A\mu+\mathcal B^2\mathcal A\mu-\mathcal B^3\nu
\le (\mathcal A-\mathcal B\mathcal A+\mathcal B^2\mathcal A)\mu=:\mathcal C\mu.
$
All inequalities are inequalities of measures, because `B` preserves positivity. Group the finite composition expression `C` by the scale (q^j(x+1)); the individual operator sums converge absolutely in total variation by the bounds above. For exponent 2 its coefficient is
$
c_2=a_2-d_1(qY)a_1-d_2(Y)a_0+d_1(qY)d_1(Y)a_0.
$
Straight multiplication over the positive common denominator gives the useful exact simplification
$
\frac{c_2}{a_0q^2}=
\frac{1+(1-q^2)Y-(1-q)^2Y^2}
{Y^2(1-q)^2(1+q)(1+(1-q)Y)(1+(1-q^2)Y)(1+q(1-q)Y)}.
$
This is the same second-scale coefficient as in the pinned proof, but no convergence of an inverse, nor a bound for all its coefficients, is needed here.

## 4. Explicit moment-polynomial localization

Let (q_0=1/5,;L=5/2,;U=49/10,;a=L-1=3/2,;b=U-1=39/10). Test the measure inequality on the closed interval
$
I_q=[Lq^2,Uq^2].
$
Since (Uq_0=49/50<1), exponents 0 and 1 cannot contribute. For the exponent 2 parent interval ([a,b]), the negative of the numerator in the rational expression above is increasing in (Y\ge L) and decreasing in (q\le q_0): the partial derivatives have signs from (2(1-q_0)^2L>1) and ((1-q_0)L>q_0). Its minimum is (3/5). The denominator is bounded above by
$
D=U^2(1+q_0)(1+U)^2(1+q_0U).
$
Hence (c_2\le -(2/3)(3/5)q^2/D) on this parent interval.

A finite polynomial functional forces enough mass there. Let (g(x)=x^2(x-a)(b-x)). It is nonpositive off ([a,b]) and bounded above on it by (b^2(b-a)^2/4). The recurrence gives (P_2=2,;P_3=5+q,;P_4=15+6q+3q^2), so
$
L[g]=-P_4+(a+b)P_3-abP_2=3/10-3q/5-3q^2\ge3/50.
$
Consequently `mu([a,b])` is at least (25/9126). The entire exponent-2 contribution to `C mu(I_q)` is therefore at most
$
-\frac{6250000}{11326692267891}q^2<-\frac{q^2}{2000000}.
$

## 5. Bound every higher contribution by a single 24th moment

For (j\ge3), discard the negative part from `-B A`. The positive coefficient from `A+B^2 A` is at most (3q^j(1+\binom j2)): there are `binom(j,2)` triples (r+m_1+m_2=j, r\ge0, m_1,m_2\ge1), each bounded by (3q^j). Any parent (x\ge0) for which (q^j(x+1)\in I_q) must satisfy
$
x\ge Lq^{2-j}-1\ge(L-q)q^{2-j}.
$
Markov's inequality at moment (n=24) bounds its mass by (P_n(q)q^{n(j-2)}/(L-q)^n). Put (r=q^{n+1}). The sum of the higher positive contributions is bounded by
$
\frac{3P_n(q)q^{n+3}}{(L-q)^n}
\left(\frac1{1-r}+\frac{3-3r+r^2}{(1-r)^3}\right).
$
Indeed this follows by summing (\sum_{j\ge3}r^j(1+\binom j2)). The bracket is less than 5 when (r\le1/16). Since all moment polynomials have nonnegative coefficients, the tail divided by (q^2) is bounded by its monotone upper bound at (q_0):
$
\frac{15P_{24}(1/5)(1/5)^{25}}{(23/10)^{24}}<\frac1{6000000}.
$
The final strict rational inequality is checked directly by the last-rank recurrence in [the exact checker](check-class2-finite-elimination-agent12.py). Thus
$
0\le\nu(I_q)\le\mathcal C\mu(I_q)
<-q^2/2000000+q^2/6000000<0.
$
Contradiction for every (0<q\le1/5). This is an exact moment-functional obstruction using (P_2,P_3,P_4,P_{24}) plus the all-order operator identity. The test on the measure is Borel localization, not a purported finite negative Hankel determinant. It proves that some finite Stieltjes form fails, but does not identify its order.

## 6. Pinned-proof audit and source

The rank indexing, modal cancellation (including the (n=0) normalization and (x=0)), coefficient bounds, finite exponential moments, and moment-to-measure argument of the pinned manuscript are all valid by Sections 1–2. The author's further inverse is legitimate because `||B||\le q/(1-q)\le1/3` on finite signed measures; the Neumann series is absolutely convergent and grouping by total scale is legitimate. Induction on the resulting triangular coefficients gives `|c_j|\le3(2q)^j`. The exact rational expression in Section 3 confirms the author's unsimplified coefficient. For the original (Y\in[7/4,17]) and (q\le10^{-7}), the original (F(0,Y)\le-5/15876) and (100q) perturbation estimate are valid (the three term changes are bounded by (2q,20q,2q)); its rational lower bound on negativity follows. Cauchy–Schwarz gives mass at least (1/32) on ([3/4,\infty)), and the second moment bounds mass above 16 by (1/128). The original test interval excludes scales 0 and 1; its absolute remaining tail (24q^3/(1-2q)) is strictly below (q^2/256000). The contradiction is correct. The original proof therefore receives mathematical ACCEPT, not merely a heuristic corroboration.

The author-maintained list [P1.7.2b](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html) identifies the universal Class 2 Stieltjes conjecture, attributed to Deb (2025), A.2, [arXiv:2508.13709v1](https://arxiv.org/abs/2508.13709). Scoped current search on 2026-12-01 found the list statement and related vincular-pattern work, not a matching pre-existing disproof; the complete original Appendix text was not independently retrieved. Thus mathematical scope is verified against the author-list statement; comprehensive novelty assessment remains separate. No original verified-count increment is claimed here.

Replay: `python3 problems/vincular-pattern-moment-positivity/im-results/check-class2-finite-elimination-agent12.py` (standard library only). Local exact execution passed literal permutation counts and all rational inequalities; lower negative coefficient (5.5179392643\cdot10^{-7}q^2), higher positive tail at most (1.5385302771\cdot10^{-7}q^2). Decimal values are display only.
