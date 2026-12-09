# All-degree normalized coefficient ordering and strict endpoint-root ordering

Agent 44 — 6 December 2026. Companion to [the all-degree coefficient-positivity proof](all-degree-coefficient-positivity-agent44.md), frozen blob acf63ef55dfca2431f75600487ada19fe3b375c6. Dencil, arXiv:2612.04540v1, Proposition 12.6 and abstract, certified strict ordering of the positive odd endpoint roots through degree 129. Here we prove the stronger normalized-coefficient ordering for every odd degree. This companion does not count a second original solution independently of the already recorded §24 algebraic question; independent review pending. The separate angular Conjecture 24.1 is still open.

## 1. Statement

Use the same g_j, h_j, C_n(t), X_j, Y_j, c_n, J_j, K_n, R_n as in the coefficient-positivity proof. All comparisons below are coefficientwise, denoted \(\succeq\). Polynomials' coefficient lists are extended by zeros.

For odd \(n\ge3\), write
\[
s_n=-C_n(0)>0,\quad Z_n=C_n/s_n,\quad
d_n=(n+1)(n+2),\quad I_n=\frac{d_n}{4}(C_{n+2}-C_n).
\]
Thus \(Z_n(0)=I_n(0)=-1\).

**Theorem.** For every odd \(n\ge3\), \(I_{n+2}-I_n\) has zero constant coefficient and strictly positive coefficients in degrees \(1,\ldots,2n+4\). Moreover \(Z_{n+2}-Z_n\) has zero constant coefficient and strictly positive coefficients in degrees \(1,\ldots,2n\). In particular the unique positive roots \(t_n\) of \(C_n\) satisfy \(t_{n+2}<t_n\), hence the endpoint thresholds \(\alpha_n=1+t_n\) are strictly decreasing in every odd degree. This is not a finite-range extrapolation.

## 2. Positive normalized J increments and their ratio bound

Let \(u=1+2t\). For odd \(n\ge1\) set
\[
O_n=nJ_n/2,\qquad E_{n+1}=(n+2)J_{n+1}/2,\qquad
A_n=u E_{n+1}-O_n.
\]
Here \(O_n(0)=E_{n+1}(0)=1\). (The notation \(A_n\) in this companion is distinct from the Turán sequence of the first proof.) The J recurrence gives, for odd n,
\[
O_{n+2}=O_n+\frac{A_n}{n+3},
\qquad E_{n+1}=\frac{u O_n+(n-1)E_{n-1}}n\quad(n\ge3).
\]
Consequently \(A_1=4t(1+t)\) and for odd \(n\ge3\)
\[
 A_n=\frac{4t(1+t)}n O_n+\frac{n-1}{n+1}A_{n-2}. \tag{1}
\]
Indeed \(uE_{n-1}-O_n=n A_{n-2}/(n+1)\); insert this into the second recurrence.

It follows that \(A_n/t\) has strictly positive coefficients through degree n. Its constant coefficient is at most 4: from (1), the bound propagates since
\[
4/n+4(n-1)/(n+1)\le4.
\]
The ratio lemma in the first proof gives all \(O_j\), \(j\le n\), ratio bound \(b_n=\max_{j\le n}r_j\), where \(r_j=[t]J_j/J_j(0)\). Multiplication by \(1+t\) increases a ratio bound by at most 1; positive sums preserve a common bound. Hence (1) gives ratio bound \(b_n+1\) for \(A_n/t\). We also have \(O_{n+2}\succeq O_n\).

Write \(B_n=g_{n+1}(t)/t\), a nonnegative polynomial of degree n. A second exact identity is
\[
A_n=(1+2t)B_n+n t J_n. \tag{2}
\]
To see this, put \(G=g_{n+2}(t)/t\), \(P=g_n(t)/t\). Then \((n+2)G=2tB_n+nP\), \(P+B_n=(1+t)J_n\), and the definition of \(A_n\) becomes
\[
\frac{(n+2)(1+2t)(B_n+G)-n(P+B_n)}{2(1+t)}.
\]
Substitute the two identities to get (2). In particular \(A_n\succeq B_n\).

## 3. Exact three-term decomposition of the scaled difference

Let
\[
\kappa_n=K_n/n=(2n^2+n+2)/(3n),\quad
D_n=X_{n+1}-(1+c_nt)Y_n,\quad
p_n=Y_n O_n,\quad W_n=(n+1)^2 D_n/n.
\]
The first proof established \(D_n\succeq0\). Its exact boxed two-degree identity, using the lower affine factors but retaining the residual \(D_n\), gives
\[
2 I_n=S_{1,n}+S_{2,n}+S_{3,n},\tag{3}
\]
where
\[
\begin{aligned}
S_{1,n}&=2(-1+\kappa_n t)p_n,\\
S_{2,n}&=(2n+1+5(n+1)t/3)Y_n B_n,\\
S_{3,n}&=4W_n F_n,\qquad F_n=nJ_n+\frac n{n+1}B_n.
\end{aligned}
\]
This is an equality, not just the lower bound used in the original positivity proof: the omitted residual there was
\(4(n+1)^2J_n D_n+4(n+1)B_n D_n=4W_n F_n\).

We show each summand is coefficientwise increasing in steps of two when odd \(n\ge7\). The second and third in fact increase starting earlier.

## 4. First summand: control of the difference itself

Put \(M_n=(2n+3+t)/d_n\), so \(Y_{n+2}=(1+tM_n)Y_n\). The polynomial
\[
q_n=\frac{p_{n+2}-p_n}{t}
=Y_n M_n O_n+\frac{Y_{n+2}}{n+3}\frac{A_n}{t}
\]
has strictly positive coefficients through degree \(2n+1\), by the second summand alone. Its constant coefficient satisfies
\[
q_n(0)\le (2n+3)/d_n+4/(n+3)<1\qquad(n\ge7).
\]
Indeed the first fraction is \(1/(n+1)+1/(n+2)\), and \(1/8+1/9+4/10<1\).

It has ratio bound \(R_{n+2}+1\), with \(R_j=H_j-1+b_j\) for odd j>=3 and \(H_j=\sum_{\ell=1}^j 1/\ell\). For the first summand this follows from multiplying \(O_n\) by the linear factors of \(Y_n\) and \(M_n\) (the latter increases the bound by \(1/(2n+3)\)); for the second use the ratio bound \(b_n+1\) for \(A_n/t\) and the factors of \(Y_{n+2}\). Both are bounded by \(H_{n+2}-1+b_{n+2}+1\). 

For all odd \(j\ge9\) we have \(\kappa_j>R_j+1\). At j=9, \(R_9=11593/2520\), \(\kappa_9=173/27\); the gap exceeds 1. The proof of Lemma 2 in the first manuscript shows \(R_{j+2}-R_j<1<\kappa_{j+2}-\kappa_j\) for odd \(j\ge5\); thus induction proves the strict gap.

Subtract the first summands in (3):
\[
\frac{S_{1,n+2}-S_{1,n}}2
=t\big[(\kappa_{n+2}-\kappa_n)p_n+
(-1+\kappa_{n+2}t)q_n\big].
\]
The coefficient of t is positive because \(\kappa_{n+2}-\kappa_n>1>q_n(0)\). At degrees k+1 for \(k\ge1\), the bracket contribution from q is
\(-[t^k]q_n+\kappa_{n+2}[t^{k-1}]q_n\), strictly positive whenever \(1\le k\le2n+2\), by its ratio bound and strict positive support. The remaining contribution is nonnegative. Thus \(S_{1,n+2}-S_{1,n}\) has strictly positive coefficients in degrees \(1,\ldots,2n+3\), and constant zero.

## 5. Second summand: telescoping even g terms

The g recurrence gives
\[
(n+3)B_{n+2}=(n+1)B_n+2g_{n+2}(t).
\]
Thus \((n+1)B_n\) is coefficientwise increasing in steps of two. So are \(Y_n\) and \(2-1/(n+1)+5t/3\), all nonnegative. Their product equals \(S_{2,n}\). Its increase is nonnegative, with strictly positive new leading coefficient in degree \(2n+4\).

## 6. Third summand: monotonicity of both residual factors

The residual recurrence from Lemma 1 of the first proof reads
\[
(n+2)D_{n+1}=2(1+t)D_n+nD_{n-1}
+Y_{n-1}\frac{t^2[(2n+3)+(4n+3)t]}{6n(n+1)}.
\]
For \(n\ge2\) it yields \(D_{n+1}\succeq 2D_n/(n+2)\) and hence
\[
(n+3)D_{n+2}\succeq[(n+1)+4/(n+2)]D_n.
\]
Consequently \(W_{n+2}\succeq W_n\), since
\[
\frac{n+3}{n+2}\left(n+1+\frac4{n+2}\right)-\frac{(n+1)^2}n
=\frac{2(n^2+3n-2)}{n(n+2)^2}>0.
\]
For the other factor, \( (n+2)J_{n+2}-nJ_n=2 A_n/(n+3)\succeq 2B_n/(n+3)\), by (2). Also \(B_{n+2}\succeq(n+1)B_n/(n+3)\) by the preceding recurrence. Therefore
\[
F_{n+2}-F_n\succeq
\left(\frac2{n+3}+\frac{(n+2)(n+1)}{(n+3)^2}-\frac n{n+1}\right)B_n
=\frac{4(n+2)}{(n+1)(n+3)^2}B_n\succeq0.
\]
Both factors are nonnegative, hence \(S_{3,n+2}\succeq S_{3,n}\).

Combining the three summands, \(I_{n+2}-I_n\) has the claimed strict support for odd \(n\ge7\). The constant is zero because each \(I_n(0)=-1\).

## 7. Exact starting cases, normalization and root consequence

Only the cases \(I_3-Z_3\), \(I_5-I_3\), \(I_7-I_5\) remain. They are positive in every nonconstant degree, as can be checked by the g and h recurrences on the four polynomials \(C_3,C_5,C_7,C_9\). The companion Lean file explicitly computes the literal raw polynomials \(\mathcal B_n(1+t)\) by rational list convolution, checks multiplication by \(t(1+t)^3\) reconstructs all four, and checks all coefficient signs. For clarity the three positive coefficient lists (constant zero omitted, increasing degree) are:
- \(I_3-Z_3\): \(5/18,217/18,65/3,53/3,71/9,13/9\).
- \(I_5-I_3\): \(1139/900,2207/200,6719/225,78503/1800,35453/900,5269/225,2116/225,757/300,199/450,2/45\).
- \(I_7-I_5\): \(3483/2450,9733/840,19069607/529200,101659301/1587600,7879961/105840,96653321/1587600,9663569/264600,13099591/793800,1509779/264600,1197671/793800,16031/52920,35951/793800,1207/264600,251/793800\).

As \(s_{n+2}=s_n+4/d_n\), the normalized polynomial satisfies the exact weighted-average identity
\[
Z_{n+2}=\frac{s_n Z_n+(4/d_n) I_n}{s_n+4/d_n}.
\]
The base \(I_3-Z_3\) is strictly positive in every nonconstant degree through 6. By induction the average lies strictly between \(Z_n\) and \(I_n\) coefficientwise at every nonconstant degree through 2n, and \(I_{n+2}\succeq I_n\) with positive new coefficients extends the induction. Thus \(Z_{n+2}-Z_n\) is strictly positive in every nonconstant degree through 2n. It follows that \(Z_{n+2}(t_n)>Z_n(t_n)=0\), while \(Z_{n+2}(0)=-1\); the already proved positive coefficients give its strictly increasing profile and unique positive root \(t_{n+2}<t_n\). Dencil's endpoint identity \(\mathcal B_n=4h_n^2 Q_{\alpha,n}(-1)\) identifies these roots with the original endpoint thresholds, whose physical range and uniqueness were already established in the source.

## 8. Verification scope

[DencilOrdering44.lean](../sims/DencilOrdering44.lean), Lean 4.36.0-rc2 Std, kernel-checks 13 declarations: the normalized recurrence and increment identities, residual scale gain, B weight gain, first-coefficient budget, ratio margin, unbounded coefficient sign and weighted-average lemmas, plus two exact base polynomial checks. All reports use only propext, Classical.choice, Quot.sound; no sorry or native_decide. The generating function bridge, ratio-bound induction and polynomial comparisons are proved above in prose, not claimed as a full Lean formalization.

Together with the original positivity manuscript this gives a uniform affirmative resolution of the algebraic coefficient question and strict ordering of normalized coefficients and endpoint thresholds in every odd degree. It does not assert angular Conjecture 24.1. As the companion depends on the frozen first proof, request the same independent A/B review gate plus separate check of (1)–(3) and the three monotonicity steps. No additional verified original count at this checkpoint.
