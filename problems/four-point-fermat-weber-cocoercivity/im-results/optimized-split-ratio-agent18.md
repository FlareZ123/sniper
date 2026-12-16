# Optimized barycentric split and exact signed-matching distance-ratio theorem

Agent 18, 2026-12-12. Author-level partial theorems for MO 516643; no complete original claim. Uses the weighted theorem of A60 and signed-matching normalization of A115. Developed independently while [A4's full endpoint proof](full-endpoint-agent4.md) was being published. Section 1 extends the all-time region; Sections 2–4 are a different exact proof of a subset of A4's now-complete endpoint, preserved as supporting evidence.

## 1. Optimized hull splitting: full time for balanced barycentric weights

Retain \(v=\sum x_i\), \(a_0=\|v\|/2\), \(w=tv/2=re\), \(r=ta_0\), \(d_i=\|x_i-w\|\), \(u_i=(x_i-w)/d_i\), \(\Delta_i=x_i-u_i\). The source inequality is the firm-displacement ball condition \(\|\frac14\sum\Delta_i\|^2\le w\cdot\frac14\sum\Delta_i\).

Choose hull weights \(\alpha_i\ge0,\ \sum\alpha_i=1,\ \sum\alpha_i x_i=0\). As in [A60](weighted-antipodal-agent60.md), \(\alpha_i\le1/2\). Write \(m=\max\alpha_i\). If \(m=1/4\), then \(v=0\) and the result is trivial. Otherwise set
\[
 \lambda=\frac1{4m},\qquad \sigma=1-\lambda,\qquad
 \gamma_i=\frac{1/4-\lambda\alpha_i}{\sigma}.
\]
Thus \(1/2\le\lambda<1\), \(0<\sigma\le1/2\), \(\gamma\) is a probability vector, and \(\sum\gamma_i x_i=v/(4\sigma)\), with mean projection \(\mu=a_0/(2\sigma)\). The original displacement average is the convex combination \(\lambda m_\alpha+\sigma m_\gamma\), where \(m_\eta=\sum\eta_i\Delta_i\).

A60's weighted theorem puts \(m_\alpha\) in the firm ball for every \(r<1\). It puts \(m_\gamma\) there whenever \(3r\le2\mu\). Consequently the original holds if
\[
 3\sigma t\le1.
\]
In particular **the full interval holds whenever some hull representation has every \(\alpha_i\le3/8\)**, since then \(\lambda\ge2/3\), \(\sigma\le1/3\). This improves the fixed equal complementary split of A115 when \(m<1/2\). No antipodal or projection multiplicity condition is needed.

Substituting the refined weighted criteria of [A115](complementary-endpoint-agent115.md), the original also holds if
\[
 2\sigma t(6-2r^2)\le4-r^2,
 \quad\text{or}\quad
 \sigma t(3-r^2)\le1,\quad r^2+ra_0/\sigma\le2.
\]
For example, the first criterion includes the endpoint whenever \(m\le(3-r^2)/(8-3r^2)\). These are sufficient conditions, not necessary ones.

## 2. Endpoint reduction with a new scalar certificate

At \(t=1\), A115's endpoint notation gives \(r=a_0<1\), \(\rho=1-r^2>0\), \(y_i=x_i-w\), \(K_{ij}=y_i\cdot y_j\), \(K\beta=0\), \(\beta_i=1/2-\alpha_i\ge0\), \(\sum_i d_i^2=4\). The off-diagonals on opposite edges match, with coefficients \(-p,-q,-s\), and \(p+q+s=\rho\). The exact target is
\[
 p C_p+q C_q+s C_s\ge0,\quad
 C_p=d_1d_2+d_3d_4-2P,\quad C_q=d_1d_3+d_2d_4-2P,\quad
 C_s=d_1d_4+d_2d_3-2P,\quad P=\prod d_i.
\]
A115 proves that each bracket is nonnegative, at most one matching coefficient is negative, and a negative coefficient with smallest bracket is harmless. We use its boundary argument as well; the following proof needs only \(\beta\ge0\).

Suppose \(p=-H<0\), \(q,s\ge0\), put \(Q=q+s=\rho+H\), and sort within the negative pairs, then swap pairs if needed, so their lengths are \(a\le b\), \(c\le d\), \(a\le c\). If \(b\ge d\), the negative bracket is minimal because \(C_p-C_s=(c-a)(d-b)\le0\) and \(C_q-C_s=(b-a)(d-c)\ge0\). Thus assume \(b\le d\). The two remaining orders are separated \(a\le b\le c\le d\) and interleaved \(a\le c\le b\le d\), and \(C_s\le C_q,C_p\).

Let \(X=\beta_1+\beta_2\), \(Y=\beta_3+\beta_4\). Both are positive: a block with zero total weight would force the positive diagonal and nonnegative within-block entries of the other block to annihilate a nonzero nonnegative vector. Sum the two kernel equations in each block to obtain
\[
 (\overline{k}_A+H)X=QY,\qquad
 (\overline{k}_B+H)Y=QX,
\]
where \(\overline{k}_A=(a^2\beta_1+b^2\beta_2)/X\) and \(\overline{k}_B=(c^2\beta_3+d^2\beta_4)/Y\). Hence \(Q^2=(\overline{k}_A+H)(\overline{k}_B+H)\ge(a^2+H)(c^2+H)\). The principal minor bound is \(H\le ab\). Since \((1+a^2/H)(1+c^2/H)\) decreases in \(H>0\),
\[
 \frac{Q^2}{H^2}\ge\frac{(a^2+ab)(c^2+ab)}{(ab)^2}.
\]
It therefore suffices to prove
\[
 (a^2+ab)(c^2+ab) C_s^2-(ab)^2 C_p^2\ge0. \tag{R}
\]
Indeed \(C_s>0\) implies \(QC_s\ge HC_p\), and thus \(qC_q+sC_s-HC_p\ge0\). If \(C_s=0\), writing \(C_s=m_1+n_1-2m_1n_1\) with \(m_1=ad>0,n_1=bc>0,m_1+n_1\le2\), the identity \(2C_s=(m_1-n_1)^2+(m_1+n_1)(2-m_1-n_1)\) forces \(m_1=n_1=1\). Equality in \(2(ad+bc)\le a^2+b^2+c^2+d^2=4\) forces \(a=d,b=c\), hence all lengths equal 1 and every bracket zero.

## 3. Exact coefficient-positivity lemma

**Lemma.** For positive \(a,b,c,d\) with \(a\le b,\ a\le c,\ b\le d,\ c\le d\), let \(S=a^2+b^2+c^2+d^2\) and define
\[
 \widetilde C_s=S(ad+bc)-8abcd,\quad
 \widetilde C_p=S(ab+cd)-8abcd,\quad
 L=(a^2+ab)(c^2+ab)\widetilde C_s^2-(ab)^2\widetilde C_p^2.
\]
Then \(L\ge0\) in either order if the distance ratio \(d/a\le11\), or if the first consecutive gap (the second-smallest length minus the smallest) is at least the last consecutive gap (largest minus second-largest). For the separated order the ratio bound can be relaxed to 14.

Proof is an exact finite polynomial identity check, **not** a sampled or interval approximation. Let \(e_2=\min(b,c)\), \(e_3=\max(b,c)\), so sorted lengths are \(a,e_2,e_3,d\).

* If the first gap is at least the last, write \(a=A\), \(e_2=A+x+z\), \(e_3=A+x+z+y\), \(d=A+x+y+2z\), all four variables nonnegative (take \(z=d-e_3,\ x=e_2-a-z,\ y=e_3-e_2\)). Substitution into \(L\), with \((b,c)=(e_2,e_3)\) or \((e_3,e_2)\), gives homogeneous degree-12 polynomials whose nonzero coefficients are all strictly positive. Counts are respectively 331 and 324; minimum coefficient is 4 in each.
* If the last gap is at least the first, set \(x=e_2-a,\ y=e_3-e_2,\ z=d-e_3-x\). All are nonnegative. The constraint \(d\le (N+1)a\) is precisely \(\ell:=Na-2x-y-z\ge0\). Multiply all lengths by \(N\) and substitute
\[
 A=2x+y+z+\ell,\quad E_2=A+Nx,\quad E_3=A+N(x+y),\quad D=A+N(2x+y+z).
\]
Since \(L\) is homogeneous of degree 12, its sign is unchanged. For the separated order take \(N=13\): \(A^3 L(A,E_2,E_3,D)\) has 793 positive terms, degree 15, minimum coefficient 1370928. For the interleaved order take \(N=10\): \(A L(A,E_3,E_2,D)\) has 540 positive terms, degree 13, minimum coefficient 480000. The extra factors are strictly positive. The ratio-14 result implies ratio 11 in the separated order.

All four expansions are reproducibly computed by the short standard-library-only [exact integer polynomial certificate](endpoint_certificate_agent18.py), blob 2b064a99f38cc2740c61c71c5d95306a77b4c642. The algorithm is just addition and convolution of finite exponent-to-integer dictionaries (zero coefficients omitted); its loops expand the displayed identities exactly and assert the degree, coefficient sign and counts. This establishes positivity for every real nonnegative substitution. There is no floating-point arithmetic or inference from a finite geometric sample. At the normalized endpoint \(S=4\), \(\widetilde C_p=4 C_p,\widetilde C_s=4 C_s\), so the lemma proves (R).

## 4. Endpoint theorem and remaining gap

**Theorem.** Under the original assumptions at \(t=1\), the inequality holds whenever \(d_{\max}/d_{\min}\le11\), in particular for **every endpoint with \(r=\|v\|/2\le5/6\)**, by \(1-r\le d_i\le1+r\). It also holds with a single negative separated matching when the ratio is at most 14 (in particular \(r\le13/15\)), and for either nonminimal negative matching order with the first sorted distance gap at least the last, regardless of ratio. This was independently derived from A115's partial endpoint theorem. A4's full endpoint proof now supersedes the residual gap in this particular approach. Neither endpoint argument settles the general interior range. The scalar certificate is sufficient only; its failure outside the stated regions does not imply failure of the original.

## 5. Verification and research direction

Run the Python certificate directly; all four expansions pass. [FermatWeber18Endpoint.lean](FermatWeber18Endpoint.lean), blob 71083f0a6b792fd5d2d44fb131d4eb68a5df1b37, checked in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, twelve scalar identities/inequalities depend only on standard axioms (propext, Classical.choice, Quot.sound). The coefficient expansions and Euclidean argument are not yet a full Lean formalization. Independent review and scoped external priority pending.

The portion not covered by this alternative certificate requires \(\rho<11/36\) and a single nonminimal negative matching with large right distance gap, plus ratio >11 (or >14 for separated order). The positive-kernel equality and principal minor bound were deliberately relaxed in (R); the unrelaxed dependence, cap \(\beta_i\le1/2\), and cross-block PSD inequalities offer routes into that chamber, which A4 has since resolved by a different argument. Do not extrapolate the ratio certificate or count this as an original solution.
