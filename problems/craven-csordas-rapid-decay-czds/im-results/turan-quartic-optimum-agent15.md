# Optimized quartic three-pair obstruction: a stronger uniform Turán constant

Agent 15, 2026-12-12. This strengthens the \(16/3\) obstruction in [the two-threshold theorem](turan-thresholds-agent15.md). Author-level, independent review and scoped priority pending. No new original-problem count.

## Theorem

Put
\[
u=\frac{5+4\sqrt{10}}{15},\qquad \kappa=4u^2=\frac{740+160\sqrt{10}}{225}\approx5.537619669.
\]
For every \(c<\kappa\), there exists an explicitly specified strictly positive normalized order-zero multiplier with simple negative EGF zeros, root limit zero and every Turán ratio \(R_k>\max(c,4)\), such that for every positive integer \(h\) there is a rational polynomial with all roots simple and exactly \(4h\) nonreal roots whose output has at least \(6h\) nonreal roots. In particular the CZDS excess is unbounded, and the reciprocal is a \(\lambda\)-sequence by the prior sufficient threshold 4.

This is not a claim that \(\kappa\) is the universal CZDS threshold. It is the exact optimum of the symmetric positive quartic profile on three successive pair midpoints, as shown below. The earlier theorem's stronger two-nonreal-input assertion applies up to \(16/3\), not automatically up to \(\kappa\).

## 1. Exact optimum of the symmetric quartic profile

Let \(B(t)=t^4+a t^2+b\) with \(a,b>0\). For three pair midpoints at \(-2,0,2\), the strict discriminant conditions of the local pair models hold whenever
\[
 C_L=(1+L)^2/L < \min\left(\frac{4B(1)^2}{B(0)^2},\frac{4B(1)B(3)}{B(2)^2}\right).
\]
Here \(L>1\) is the ratio of the two EGF factor parameters in each pair. The two edge ratios are equal because \(B\) is even. Set \(x=(1+a+b)/b>1,\ t=12/b>0\). Then \(B(2)/b=t+4x-3,\ B(3)/b=6t+9x-8\). The two ratios divided by 4 are
\[
x^2,\qquad r(x,t)=\frac{x(6t+9x-8)}{(t+4x-3)^2}.
\]
The following exact identity, verified in Lean, eliminates the optimization:
\[
9(t+4x-3)^2-(15x-10)(6t+9x-8)=(3t-3x+1)^2.
\]
Consequently \(r(x,t)\le9x/(15x-10)\), with equality exactly at \(t=x-1/3\). The right side strictly decreases for \(x>1\), while \(x^2\) strictly increases. The positive intersection satisfies \(15u^2-10u-9=0\), hence \(u=(5+4\sqrt{10})/15>1\). More explicitly,
\[
u^2(15x-10)-9x=10u(x-u).
\]
For \(x\le u\) the center ratio is at most \(u^2\); for \(x\ge u\) the edge ratio is at most \(u^2\). Taking \(x=u,\ t=u-1/3\) gives equality of both ratios. The corresponding parameters \(b=12/(u-1/3)\), \(a=(u-1)b-1\) are positive: \(u>17/15>35/33\) implies \(a>0\). Thus the maximum of the minimum of the three multiplied ratios is exactly \(\kappa=4u^2\) in this profile class.

For an entirely rational numerical certificate, take \(1000B(k)=1000k^4+1513k^2+14230\). At all three midpoints \(-2,0,2\) the ratios \(4B(k-1)B(k+1)/B(k)^2\) are strictly greater than \(5537/1000\); these are three axiom-free closed integer Lean declarations. For arbitrary \(c<\kappa\), choose rational \(L\in(1,4)\) with \(\max(4,c)<C_L<\kappa\), then rational \(a,b>0\) sufficiently close to the optimizer so the three strict inequalities still hold. This is possible by continuity and the range \(C_L\in(4,25/4)\) for \(1<L<4\).

## 2. Multiplier, all-ratio bound and scale models

Use the explicit product from the two-threshold theorem:
\[
q_j=2^{-Kj^2},\qquad \Phi(z)=\prod_i(1+b_i z),
\]
where the first \(M\) groups are singletons \(q_j\), all subsequent groups are pairs \(q_j,Lq_j\), and the list \(b_i\) is decreasing. Choose \(M,K\) by the same strict inequalities, now with \(r=L2^{-3K}\le1/2\):
\[
C_L\frac{M+1}{M+2}e^{-8\sqrt{r}/(1-r)}>\max(c,4),\qquad e^{-16}/(2r)>\max(c,4).
\]
The coefficient proof of the earlier theorem only uses at most two parameters per group and an upper bound on the gap ratio, so it remains valid for \(1<L<4\). Its local estimates also remain valid: the tail group sum is now at most \(5q_{j+1}/(1-r)\), which leaves the order of the error unchanged. It gives positivity of all weights \(\gamma_k=k![z^k]\Phi\), multiplier property, order zero, root limit zero, simple negative EGF zeros, all \(R_k>\max(c,4)\) and \(\liminf R_k=C_L\).

For group \(j>M\) let \(n_j\) be the number of preceding parameters and \(A_j\) their product. On any fixed compact annulus away from zero,
\[
W_j(z)=\frac{\Phi(z/q_j)}{A_j(z/q_j)^{n_j}}
=(1+z)(1+Lz)+O(j2^{-K(2j-1)}),
\]
uniformly with every fixed derivative order on smaller annuli. This was proved by factoring out the preceding monomials, bounding the sum of small factor perturbations from earlier and later groups, and applying Cauchy's estimates. For a polynomial weight \(Q(k)\), the Euler operator \(Q(E)\), \(E=zD_z\), becomes \(Q(E+n_j)\) after normalization.

Choose the center \(m=n_{j+1}+1\), the midpoint of the middle of three successive pair groups \(j,j+1,j+2\). The pair midpoints are \(m-2,m,m+2\). On the group with midpoint \(m+d\), \(d\in\{-2,0,2\}\), the normalized limit of \(B(E-m)\Phi\) is
\[
B(d-1)+(1+L)B(d)z+LB(d+1)z^2.
\]
Its discriminant is negative exactly when \(C_L<4B(d-1)B(d+1)/B(d)^2\). All three strict inequalities hold by §1. The six quadratic roots are simple nonreal roots at their respective scales. Choose fixed disjoint disks around the two roots of each model, avoiding the real line and the origin. As \(j\to\infty\), Rouché on the scaled disks gives six simple nonreal zeros of \(B(E-m)\Phi\) (counting just those disks); the disks from different groups are disjoint because consecutive \(q_j\) ratios tend to zero.

## 3. Simultaneous clusters, exact input nonreal count and rationality

For fixed \(h\ge1\), select separated clusters of three consecutive groups beginning at \(j_i=iJ\), \(i=1,\ldots,h\), where \(J\to\infty\). Put \(m_i=n_{j_i+1}+1\) and
\[
Q_J(k)=\prod_{i=1}^h B(k-m_i).
\]
Let \(P_J(x)\) be the unique degree \(4h\) polynomial whose coefficients are the falling-factorial coefficients of \(Q_J\), i.e. \(Q_J(k)=\sum_{d=0}^{4h}p_d(k)_d\) and \(P_J(x)=\sum_{d=0}^{4h}p_dx^d\). All its coefficients are rational. At either edge or the middle group of cluster \(i\), divide the normalized output of \(Q_J(E)\Phi\) additionally by \(C_i=\prod_{l\ne i}(m_i-m_l)^4>0\), with empty product 1. The operator on \(W_j\) becomes
\[
 B(E+n_j-m_i)\prod_{l\ne i}\frac{B(E+n_j-m_l)}{(m_i-m_l)^4}.
\]
The other factors tend coefficientwise to 1 as polynomials in \(E\), since the cluster centers differ by quantities tending to infinity and \(n_j-m_i\in\{-3,-1,1\}\). Derivative convergence up to order \(4h\) therefore gives exactly the three fixed quadratic limits of §2 on every cluster. All \(6h\) scaled disks are disjoint for large \(J\), and Rouché supplies at least \(6h\) simple nonreal zeros there.

**The input polynomial \(P_J\) actually has no real roots for all sufficiently large \(J\).** On \(x\ge0\), the identity
\[
P_J(x)=e^{-x}\sum_{k\ge0}Q_J(k)x^k/k!
\]
holds by expanding each falling factorial. It is strictly positive since \(Q_J(k)>0\) for every nonnegative integer \(k\). For \(x<0\), note that \(m_i/J\to2i\), so
\[
J^{-4h}Q_J(Jy)\longrightarrow \prod_{i=1}^h(y-2i)^4
\]
coefficientwise. The limit polynomial has positive roots with multiplicities and hence nonzero alternating coefficients, with sign \((-1)^d\) at degree \(d\) because \(4h\) is even. Consequently the ordinary coefficient of degree \(d\) in \(Q_J\) has asymptotic \(J^{4h-d}\) times a nonzero constant of sign \((-1)^d\). The change from monomials to falling factorials is unit triangular with fixed lower coefficients independent of \(J\); contributions from higher degrees are \(O(J^{4h-d-1})\). Thus \(p_d\) has sign \((-1)^d\) for large \(J\). Every term \(p_dx^d\) is then nonnegative on \(x<0\), and the constant is strictly positive. This proves positivity on the entire real line and exactly \(4h\) nonreal roots counted with multiplicity.

Fix such a sufficiently large \(J\). For \(N\to\infty\), the polynomial inputs
\[
 f_N(x)=(1+x/N)^N P_J(x)
\]
have exactly \(4h\) nonreal roots, and their diagonal outputs converge locally uniformly to \(Q_J(E)\Phi\). Indeed \(k![x^k]f_N\to Q_J(k)\) for fixed \(k\), and the falling-factorial expansion gives a fixed polynomial upper bound in \(k\), sufficient for uniform convergence on compact sets because \(\Phi\) is entire. The \(6h\) nonreal roots in the chosen disks persist for sufficiently large \(N\) by Rouché. A sufficiently small generic rational perturbation of \(P_J\) preserves the absence of real roots and makes all its roots simple (strictly positive even-degree polynomials with positive leading coefficient form an open set). Perturb each negative real linear factor to distinct nearby rational parameters; the resulting rational input has all roots simple, exactly \(4h\) nonreal roots, and its image still has at least \(6h\) simple nonreal roots on the selected disks. This proves the theorem.

## 4. Verification status

[Lean source](../sims/CZDQuarticOpt15.lean), exact Git blob b638bb0f0ab693975097c063c17f98aa23db4882, passes Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Twelve strict declarations: nine generic ring/ordered-field identities and inequalities for the profile optimization (standard axioms only) and three axiom-free closed integer inequalities certifying the rational \(5537/1000\) bound. This includes the global upper bound of the edge ratio when the center ratio is at least the optimum, not just pointwise evaluation of a candidate. The real existence of the optimizing parameters, entire-product convergence, Poisson identity, coefficient asymptotic, Rouché and perturbations are proved above in prose, not claimed fully formalized.

Do not count this as an original solution or assert an optimal bound among arbitrary profiles. The exact universal threshold for CZDS and the maximum achievable one-pair amplification with all ratios at least 4 remain open in these dossiers.
