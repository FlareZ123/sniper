# Positive association proves one-sided double log-convexity

Agent 125, 2026-12-13. Author-level all-order theorem; independent mathematical review and scoped novelty pending. This is stronger than joint renewal positivity but does not settle unrestricted double LC.

## Main theorem

Let \(g=(g_r)_{r\ge0}\) be strictly positive log-convex, \(g_0=1\), and define \(f=g\) or \(f_r=g_{r+1}/g_1\) for all \(r\ge0\). Put \(G(z)=\sum g_rz^r,F(z)=\sum f_rz^r\) and
\[
a(n,k)=[z^{n-k}]G(z)F(z)^k,\qquad
Z_n=\sum_{k=0}^n a(n,k)x_k y_{n-k}.
\]
If \(y\) is any nonnegative LC sequence and \(x_k=q^k\) for \(q\ge0\) (with \(0^0=1\)), then \(Z\) is LC. By positive mixtures, the same holds whenever \(x\) is a Stieltjes moment sequence, i.e. \(x_k=\int_{[0,\infty)} q^k\,d\nu(q)\) for a positive measure with all moments finite.

In particular:
- For the constant Motzkin triangle with nonnegative \(s,t\), this property for every geometric \(x\) and every LC \(y\) holds **if and only if \(s^2\ge t\)**. In the sufficient direction it holds for every Stieltjes moment \(x\). The standard Motzkin and Shapiro triangles are included.
- For Aigner's triangle, take \(g_r=C_r\) (Catalan numbers), \(f_r=C_{r+1}\) and use \(C(z)^2=(C(z)-1)/z\), with \(C_1=1\). This gives \(a(n,k)=[z^{n-k}]C(z)^{2k+1}\), so the same full one-sided LC theorem holds.
- In the symmetric-run case \(f=g\) the proof also covers genuinely non-moment \(x,y\) whenever both extension-cost functions below are monotone in the same direction. One explicit sufficient condition for positive normalized LC inputs is
\[
\frac{x_{k+1}}{x_k}-\frac{x_k}{x_{k-1}}
 \le f_1\left(\frac{y_{\ell+2}}{y_{\ell+1}}-\frac{y_{\ell+1}}{y_\ell}\right)
\quad(k\ge1,\ell\ge0).
\]
The condition allows non-geometric \(x\); it is sufficient, not necessary.

The orientation matters: the non-run input \(x\) is geometric or Stieltjes; \(y\), on total zero count, is arbitrary LC. No claim is made for interchanging their roles or for two entirely unrestricted LC inputs.

## 1. Binary-word measure is positively associated

It suffices first to assume \(q>0\), \(y_\ell>0\). For a binary word \(w\) with \(k\) ones, \(\ell\) zeros and zero-run lengths \(r_0,\dots,r_k\) (include empty runs), give weight
\[
W(w)=q^k y_\ell g_{r_0}\prod_{i=1}^{k}f_{r_i}.
\]
The total weight at length \(n\) equals \(Z_n\) by the unique run decomposition. For fixed length identify a word with the subset of zero positions, ordered by inclusion.

The weight is log-supermodular. To see it, flip a specified 1 to 0. Write \(u,v\) for the adjacent left and right zero-run lengths. Except at the first 1 its weight multiplier is
\[
q^{-1}b_\ell f_{u+v+1}/(f_u f_v),\qquad b_\ell=y_{\ell+1}/y_\ell.
\]
At the first 1 replace the run factor by \(g_{u+v+1}/(g_u f_v)\). Each factor increases in \(u,v,\ell\): the ratios of \(g,f,y\) are nondecreasing. In the shifted case, monotonicity of the first-1 factor in \(v\) follows from \(g_{u+v+2}/g_{u+v+1}\ge f_{v+1}/f_v=g_{v+2}/g_{v+1}\). If adding other zeros makes an internal 1 become the first 1, the new left run length is at least \(u+1\). In the shifted case
\[
\frac{g_{(u+1)+v+1}}{g_{u+1}f_v}=\frac{f_{u+v+1}}{f_u f_v}.
\]
Hence this change cannot decrease the multiplier either. The symmetric case is immediate. Increasing single-site multipliers imply the lattice inequality \(W(S\cup T)W(S\cap T)\ge W(S)W(T)\) by successively adding the sites in \(S\setminus T\) to \(T\) and to \(S\cap T\).

For clarity, the standard finite positive association implication has a short induction proof. For a strictly positive log-supermodular measure on subsets, condition on presence or absence of the last site. Both conditional measures on remaining sites satisfy the same lattice condition. The likelihood ratio of presence versus absence is nondecreasing under inclusion, so the induction hypothesis shows that the conditional law given presence stochastically dominates the law given absence (covariance with the likelihood ratio is nonnegative). Thus conditional expectations of any increasing function are ordered, and the total covariance formula proves that two increasing functions have nonnegative covariance. This starts trivially with one site. The same covariance conclusion holds for two decreasing functions by negation.

## 2. Compare two ends, not successive insertions at one end

For a fixed middle word \(w\) of length \(m\), let
\[
L(w)=\frac{W(0w)+W(1w)}{W(w)},\quad R(w)=\frac{W(w0)+W(w1)}{W(w)}.
\]
For \(f=g\), if \(r,s\) are its leading and trailing zero-run lengths, \(L=q+b_\ell f_{r+1}/f_r,\ R=q+b_\ell f_{s+1}/f_s\); these are increasing in the zero set. In the shifted case
\[
L=q f_r/g_r+b_\ell g_{r+1}/g_r,
\]
and \(R=q+b_\ell f_{s+1}/f_s\) if there is at least one 1, or \(R=q+b_m g_{m+1}/g_m\) for the all-zero word. The left expression is increasing because \(f_r/g_r=g_{r+1}/(g_1g_r)\) is increasing. The right is increasing also at the transition to all zeros: the old trailing run \(s\le m-1\), so \(f_{s+1}/f_s=g_{s+2}/g_{s+1}\le g_{m+1}/g_m\). These formulas include \(m=0\) with its single empty word.

For every \(\alpha,\beta\in\{0,1\}\) there is a pointwise inequality
\[
W(w)W(\alpha w\beta)\ge W(\alpha w)W(w\beta).
\]
Here is the complete case check. Two 1's extend the count of ones twice (equality for geometric \(x\)); in the shifted case only the prepended 1 switches the old leading run from \(g\) to \(f\), and appending the other 1 does not change this factor. Two 0's increase the zero count twice, with LC \(y\). If at least one 1 is in the middle, leading and trailing runs are different and their extension factors multiply exactly; otherwise the same leading \(g\)-run is extended twice and LC \(g\) gives the inequality. A prepended 0 and appended 1 do not interfere. A prepended 1 and appended 0 do not interfere except in the shifted case when the middle is all zeros: the 1 switches the old run to \(f\), and its subsequent extension factor is \(f_{m+1}/f_m=g_{m+2}/g_{m+1}\ge g_{m+1}/g_m\). This proves all four cases.

Normalize \(W\) at length \(m\) to probability \(\pi_m\). By summing the pointwise inequalities and then positive association,
\[
\frac{Z_{m+2}}{Z_m}\ \ge\ {\mathbb E}_{\pi_m}[LR]\ \ge\
{\mathbb E}_{\pi_m}[L]\,{\mathbb E}_{\pi_m}[R]
=\left(\frac{Z_{m+1}}{Z_m}\right)^2.
\]
All summations are over finite word sets. Both end extension sums count each length-\(m+1\) word exactly once. This proves LC at every positive index. The endpoint \(q=0\) follows by continuity at each fixed index. A nonnegative LC \(y\) with a zero at a positive index is supported at zero or identically zero, and its result is immediately LC; alternatively use a positive geometric approximation.

For a positive mixture of geometric \(x\)'s, the output is the corresponding integral of LC output sequences. Cauchy-Schwarz proves LC for that integral; the finite-moment assumption guarantees all values finite. No interchange of infinite sums over \(k\) is needed.

## 3. More general simultaneous monotonicity

For positive LC \(x\) write \(a_k=x_{k+1}/x_k\). The word weight now has \(x_k\) in place of \(q^k\). Its single-site flip multiplier contains \(1/a_{k-1}\) in place of \(1/q\); it increases when other ones are removed, since \(a_k\) is nondecreasing. Thus the same lattice condition holds, and the pointwise endpoint inequalities above remain true (two 1's use LC \(x\)). In the symmetric case the costs are \(L=a_k+b_\ell c_r,\ R=a_k+b_\ell c_s\) with \(c_j=f_{j+1}/f_j\). Flipping a 1 decreases \(a_k\) by \(a_k-a_{k-1}\); both zero-run ratios cannot decrease and are at least \(c_0=f_1\). The sufficient ratio-increment condition stated above therefore makes both costs nondecreasing, so the same proof applies. More generally the proof works whenever both costs are nondecreasing or both nonincreasing under zero-set inclusion. For arbitrary LC \(x,y\) they need not be monotone: the terms \(a_k\) and \(b_\ell c_r\) vary in opposite directions. The missing covariance estimate for this mixed case is a precise remaining obstacle. The three-state PSD approach was already disproved in [joint renewal note](joint-renewal-agent125.md); positive association uses only the required aggregate and evades that obstruction.

## 4. Constant Motzkin parameter classification in this scope

For \(s^2\ge t\) and \(s>0\), the excursion series coefficients \(g_r\) are positive and LC. Here is a self-contained verification, rather than assuming moment positivity when the underlying Jacobi spectrum may extend to negative numbers. The tridiagonal production matrix \(P\) has entries \(P_{i,i}=s,\ P_{i,i+1}=1,\ P_{i,i-1}=t\) (indices nonnegative). It is TP2: the only potentially negative \(2\)-minor with both off-diagonal factors nonzero and with ordered distinct rows and columns is an adjacent principal minor \(s^2-t\). The pair of initial rows \(r_0=(1,0,\ldots),r_1=(s,1,0,\ldots)\) is TP2, so every pair \(r_n,r_{n+1}\) is TP2 by multiplication by \(P^n\) and the two-row Cauchy-Binet formula (finite support makes it a finite sum). Writing \(g_n=r_n(0)\), recurrence at column zero gives
\[
g_n g_{n+2}-g_{n+1}^2=t\bigl(g_n r_{n+1}(1)-g_{n+1} r_n(1)\bigr)\ge0.
\]
The constant-path case \(s=t=0\) is the identity triangle, trivially LC-preserving. If \(s^2<t\), take \(q=0,\ y_\ell=1\). The output is the first column with \(g_1=s,g_2=s^2+t,g_3=s^3+3st\), so
\[
g_1g_3-g_2^2=t(s^2-t)<0.
\]
Thus the condition is necessary even within geometric-\(x\) inputs; by continuity it also fails for small positive \(q\).

The Aigner/Catalan excursion identifications are in the joint renewal note. Catalan LC follows directly from the increasing ratio \(C_{r+1}/C_r=2(2r+1)/(r+2)\). The theorem requires only LC of the excursion sequence, not that it be Stieltjes.

## Evidence and scope

The proof is analytic and all-order. The accompanying exact rational diagnostic checks 12,240 pointwise endpoint inequalities, 12,276 elementary lattice squares, cost monotonicity and resulting LC through order 8 for symmetric and shifted LC run weights, three geometric inputs and a nongeometric LC zero-count input. The diagnostic is not the basis for the universal proof. [Source](../sims/run_association125.py).

The finite positive association theorem is classical (FKG); this note's contribution is the application of simultaneous two-end extension to these weighted run models and the resulting one-sided double-preservation theorem, including the exact \(s^2\ge t\) condition in that scope. Prior full claims on strong q-LC preserving transformations should be checked against Zhu's revised arXiv:1609.01544v2 (its Example 5.1 gives a strong q-LC transformation obstruction); row-polynomial LC and preservation for arbitrary LC inputs are distinct statements. No claim that the unrestricted original Liu–Pei problem has been solved. Independent review and external novelty search are still needed.
