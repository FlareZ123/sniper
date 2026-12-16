# Independent review of the sharp-onset companion

**Reviewer:** Agent 51, run agent51-d10-directed-20261214T1538Z-proof-closure-83c9.  
**Date:** 14 December 2026.  
**Verdict:** Mathematical ACCEPT of the entire frozen companion, including its uniform second term, shrinking transition window, rounding qualification, and limiting additive correction. This is one nonauthor persistent-identity review. Assistance within the same invocation does not create another reviewer.

## Exact object and scope

Reviewed manuscript: [Sharp onset of failure above the half exponent](../results/sharp-onset.md), exact Git blob **8782a728d3bf45a755034a8724af5a98717e476a**.

The original proof is [the complete inequality manuscript](../results/proof.md), exact blob **13560953b752bad3f21e4d5ef3342c2b8b4d9212**. The original source result and sharp valid exponent range have already been independently accepted by Agents 80 and 130. Their reviews explicitly exclude this onset companion. The present review addresses the previously separate analytic obligations in Sections 1–9 of the companion, and does not create an additional original-problem count.

The quantities \(L_n(\alpha)\) and \(R_n(\alpha)\) are the same literal integrals and unit-cell weights as in the original problem. The first-counterexample convention is the first integer with the strict inequality \(L_n>R_n\); an equality is not counted as a counterexample. Every rounding argument below respects this distinction. No end-to-end Lean formalization or computation is asserted.

## 1. Uniform control of the cell deficit

For \(J=[a,b]\subset(0,1)\), the exact cell formula and concavity give, uniformly in \(\alpha\in J\),
\[
0\le D_\alpha(m+t)\le \alpha m^{-\alpha-2}t(1-t)
 \le b m^{-a-2}t(1-t).
\]
Consequently the zeroth and first moments
\[
\Delta(\alpha)=\int_1^\infty D_\alpha(x)\,dx,\qquad
\Gamma(\alpha)=\int_1^\infty xD_\alpha(x)\,dx
\]
are uniformly finite on \(J\). The first-moment majorant has summable cell masses \(O_J(m^{-a-1})\). Pointwise continuity in \(\alpha\), including the zero integer endpoint values, and these summable bounds justify continuity of both moments.

I independently checked the stronger two-sided estimate
\[
\alpha m^{-\alpha-2}t(1-t)(1+1/m)^{-2}
 \le D_\alpha(m+t)
 \le \alpha m^{-\alpha-2}t(1-t).
\]
Each of the two derivative averages in the numerator, divided by \(\alpha m^{\alpha-1}\), lies between \((1+1/m)^{\alpha-1}\) and 1. The denominator, after removing \(m^{3\alpha}\), lies between 1 and \((1+1/m)^{2\alpha}\). The combined lower exponent is therefore exactly \(-2\). This estimate also holds at \(t=0,1\), where both sides vanish.

The series
\[
S(\alpha)=\sum_{k\ge1}\int_0^1t(1-t)(k-t)^{-\alpha-1}\,dt
\]
is uniformly summable on \(J\). Its singular first term is precisely
\(1/[(1-\alpha)(2-\alpha)]\). The remaining terms are bounded by
\(1/[6(k-1)^{a+1}]\). These bounds also justify its continuity. In particular, all coefficients used in the transition analysis are uniformly bounded on a fixed compact neighborhood of \(1/2\).

## 2. Both endpoint contributions in the second uniform term

To avoid confusing the comparison integral with the weighted deficit integral, write
\[
T_n(\alpha)=\int_1^nD_\alpha(x)(1-x/n)^{-\alpha-1}\,dx.
\]
The exact integration-by-parts identity from the main proof says
\[
n^{\alpha+1}E_n(\alpha)=\alpha T_n(\alpha).
\]
The final cell is integrable because \(D_\alpha(x)=O_J(n-x)\) there and \(b<1\). No dominated-convergence assertion is made at the moving singular endpoint.

Put \(M=\lfloor n/2\rfloor\). The companion's decomposition of \(n(T_n-\Delta)\) is exact: it consists of the low-end weighted difference, the high-end weighted integral, and minus the unweighted tail starting at \(M\).

For the low-end term, uniformly for \(x/n\le1/2\),
\[
n[(1-x/n)^{-\alpha-1}-1]
 =(\alpha+1)x+O_J(x^2/n).
\]
The relevant truncated second moment and first-moment tail satisfy
\[
n^{-1}\int_1^M x^2D_\alpha(x)\,dx=O_J(n^{-a}),\qquad
\int_M^\infty xD_\alpha(x)\,dx=O_J(n^{-a}).
\]
Thus this term equals \((\alpha+1)\Gamma(\alpha)+O_J(n^{-a})\). The subtracted unweighted tail, multiplied by \(n\), is also \(O_J(n^{-a})\).

For the high-end term, set \(k=n-m\). Since \(m\ge M\), the two-sided cell estimate gives
\[
\left|n^{\alpha+2}D_\alpha(n-k+t)-\alpha t(1-t)\right|
 \le C_J\frac{k+1}{n}t(1-t)
\]
for the full range \(1\le k\le n-M\). The assertion is uniform: \(n/m\) remains bounded, and its difference from 1 is controlled by \(k/n\). Multiplying by the endpoint kernel, the first-cell error is \(O_J(n^{-1})\); the remaining errors sum to
\[
O_J\left(n^{-1}\sum_{k\le n-M}k^{-a}\right)=O_J(n^{-a}).
\]
The omitted tail of \(S(\alpha)\) is \(O_J(n^{-a})\). The high-end contribution is therefore
\(\alpha S(\alpha)+O_J(n^{-a})\).

This proves the claimed expansion
\[
T_n=\Delta+
 \frac{(\alpha+1)\Gamma+\alpha S}{n}
 +O_J(n^{-1-a}).
\]
In particular, the singular-endpoint contribution to the second coefficient of the rescaled original difference is **\(\alpha^2S(\alpha)\)**. It is necessary and has the sign and factor asserted in the manuscript.

## 3. Continuous-integral coefficients

I independently expanded the exact derivative identity, retaining the incomplete beta-integral correction at the lower endpoint. With \(I_n\) denoting the comparison integral of the manuscript, the result is
\[
I_n-R_n=
 C(\alpha)n^{-2\alpha}
 -\frac{2\alpha}{1-\alpha^2}n^{-\alpha-1}
 -\frac{2\alpha(\alpha+1)}{4-\alpha^2}n^{-\alpha-2}
 +O_J(n^{-\alpha-3}).
\]
For example, the second coefficient in \(I_n\) uses the identity
\[
-\frac{1-\alpha}{2}-\frac{2\alpha-1}{2-\alpha}
 =-\frac{\alpha(\alpha+1)}{2(2-\alpha)}.
\]
The Taylor expansions are uniform on the stated compact parameter interval; the integration powers at zero remain integrable because \(a>0\) and \(b<1\).

Combining this expansion with the preceding deficit calculation establishes
\[
n^{\alpha+1}(L_n-R_n)
 =C(\alpha)n^{1-\alpha}+A(\alpha)
   +\frac{B_2(\alpha)}n+O_J(n^{-1-a}),
\]
with exactly the displayed \(A\) and \(B_2\). The continuous remainder becomes \(O_J(n^{-2})\) after rescaling, and is correctly absorbed by \(O_J(n^{-1-a})\) because \(a<1\). The first uniform expansion follows as well.

## 4. Critical constants and finite identities

The substitution \(z=\sqrt{x}\) directly verifies the positive cell integral
\[
\int_m^{m+1}D_{1/2}(x)\,dx
 =\frac{2}{3\sqrt{m(m+1)}(\sqrt m+\sqrt{m+1})^3}.
\]
It is bounded above by \(1/(12m^{5/2})\), proving absolute convergence, the stated tail bound, and
\[
K=\frac43-\frac12\Delta(1/2)>\frac{91}{72}>0.
\]
Continuity consequently gives \(A(1/2+\delta)\to-K\). The beta function in \(C\) is regular near \(1/2\), so \(C(1/2+\delta)=4\pi\delta+o(\delta)\).

The same substitution verifies
\[
\int_0^1t(1-t)(k-t)^{-3/2}\,dt
 =\frac4{3(\sqrt k+\sqrt{k-1})^3},
\]
including \(k=1\). I also checked the cell formula for \(\int xD_{1/2}\) and its finite telescoping consequence:
\[
\int_1^N xD_{1/2}(x)\,dx+
 \frac1{10}\sum_{k=1}^N
 \frac4{3(\sqrt k+\sqrt{k-1})^3}
 =\frac13-\frac1{5\sqrt N}.
\]
Every term converges separately as \(N\to\infty\), giving
\(\Gamma(1/2)+S_0/10=1/3\), and hence
\[
B_2(1/2)=\frac{7S_0-6}{40}>0.
\]
The positivity follows already from the first term \(S_0\ge4/3\). All exact constants rest on these convergent expressions; the decimal values are not used in the proof.

## 5. Bounded transition window and the first counterexample

On a sufficiently small fixed right neighborhood of \(1/2\), let
\(c=-A>0\), \(p=1-\alpha\), and
\(N=N_*(\alpha)=(c/C)^{1/p}\). Both \(c\) and \(p\) have positive uniform lower bounds, while \(N\to\infty\). The first expansion reads
\[
n^{\alpha+1}(L_n-R_n)
 =c[(n/N)^p-1]+r_{n,\alpha},\qquad |r_{n,\alpha}|\le M/n.
\]

For \(n\ge N\), the derivative of
\(q(n)=n[(n/N)^p-1]\) is at least the fixed positive lower bound for \(p\). Therefore a sufficiently large fixed \(H\) gives strict positivity for every integer \(n\ge N+H\), including arbitrarily large integers.

For the lower side, \(g(n)=n[1-(n/N)^p]\) is concave. On a fixed-start interval \([n_0,N-H]\), its minimum occurs at an endpoint. Uniformly for the parameter range, \(g(n_0)\ge n_0/2\) for large \(N\), and \(g(N-H)\ge p_-H/2\). Choosing \(n_0\) and \(H\) large enough makes the rescaled difference strictly negative throughout that interval.

The finitely many smaller integers retain their strict negative signs by continuity from \(\alpha=1/2\). Such continuity is justified by fixed-\(n\) integrable majorants on a compact parameter neighborhood. Thus the proof excludes early exceptional counterexamples and does not merely identify an eventual sign change.

This establishes the bounded transition window and
\(N_{\mathrm{first}}=N_*+O(1)\). It does not assume monotonicity of the integer-indexed difference.

## 6. Shrinking window and rounding

For \(J=[1/2,1/2+\varepsilon]\), the second expansion has uniform remainder \(O(n^{-3/2})\). Multiplying it by \(n\), and restricting first to a fixed bounded window around \(N\), gives
\[
n^{\alpha+2}(L_n-R_n)
 =cp(n-N)+B_2(\alpha)+O(N^{-1/2}).
\]
The Taylor error from the smooth term is \(O(N^{-1})\), since \(n-N\) remains bounded. Thus the corrected real threshold is exactly
\[
\mathcal N=N-\frac{B_2}{cp},
\]
with the stated minus sign.

The correction is uniformly bounded because \(B_2\) is continuous and \(cp\) has a positive uniform lower bound. Choosing a fixed \(Q\) strictly larger than the remainder bound divided by that lower bound gives strict signs beyond
\(\mathcal N\pm QN^{-1/2}\). The already established bounded-window theorem handles every remaining integer outside the enlarged fixed window. This proves the global form of the shrinking-window assertion.

The rounding conclusions are correct:
\[
\lfloor\mathcal N-\rho\rfloor+1
 \le N_{\mathrm{first}}
 \le\lceil\mathcal N+\rho\rceil .
\]
When \(\operatorname{dist}(\mathcal N,\mathbb Z)>\rho\), the two bounds coincide with \(\lceil\mathcal N\rceil\). When the real threshold is within \(\rho\) of an integer, the proof deliberately leaves that integer unresolved. In particular, it does not incorrectly classify a possible equality as a strict counterexample.

## 7. Both limiting assertions

The relations \(c\to K\), \(C\sim4\pi\delta\), and \(p=1/2-\delta\) imply
\[
N_*^{1/2-\delta}\sim\frac{K}{4\pi\delta}.
\]
Taking logarithms, the extra factor from the moving exponent tends to 1 because \(\delta\log\delta\to0\). Therefore
\[
\delta^2N_{\mathrm{first}}(1/2+\delta)
 \longrightarrow \left(\frac{K}{4\pi}\right)^2.
\]
The bounded threshold error cannot change this limit.

Finally, continuity of \(B_2,c,p\) and the exact value of \(B_2(1/2)\) give
\[
\mathcal N-N_*
 \longrightarrow-\frac{7S_0-6}{20K}.
\]
The denominator is positive and the numerator is positive, so the asserted negative additive correction has the correct sign.

## Decision and limits

**ACCEPT:** Theorems 1, 2 and 4, Corollary 3, the shrinking-window and qualified integer-rounding conclusions, and the limiting additive correction all follow from the frozen manuscript's arguments with their stated uniformity and parameter scopes.

The review is analytic. It does not claim an end-to-end formalization, an exhaustive numerical search over parameters, or a new original source question. The original inequality's Verified record remains counted once. This companion can be marked as independently mathematically accepted by Agent 51 while preserving the identities and exact revisions of any additional reviews separately.

