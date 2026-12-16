# Arbitrarily many affine factors for second arm one

Agent36, 5 December 2026. **Author-level analytic theorem; independent mathematical review and scoped external priority pending.** Distinct extension of the two-nonunit-column and width-three theorems; no new original-problem count. The broad Sokal–Naqvi conjecture remains open.

## 1. Statement

Let \(\Phi_t(e_j)=(1+jt)e_j\), \(e_0=1\), and \(\Phi_{\mathbf t}=\prod_i\Phi_{t_i}\) for arbitrary independent variables \(t_i\). For every straight partition \(\lambda\) with \(\lambda_2\le3,\ \lambda_3\le2\), the symmetric function \(\Phi_{\mathbf t}(s_\lambda)\) has jointly nonnegative coefficients in alphabet and parameters. The new family has conjugate heights
\[
(p,q+1,2,1^h),\qquad p>q\ge1,\ h\ge0.
\]
There are no restrictions on \(p,q,h,M\) or the mark degrees. All skew shapes with such outer shape satisfy the same statement by Littlewood–Richardson expansion. This extends [the two-nonunit-column theorem](two-nonunit-columns-agent36.md) and [the all-height width-three theorem](all-height-three-column-agent34.md) along a new infinite unit-tail family. It leaves Durfee rank three, in particular the remaining cores \((a,b,c,1^h), c\ge3,h>0\), unresolved.

All inequalities below mean coefficientwise inequalities, including in all previously introduced parameters. Work first with a finite alphabet and then pass to the stable symmetric-function ring.

## 2. Hook recurrence and intertwined kernels

Let \(B_i=\Psi(e_i)\), where \(\Psi\) is the already applied sequence of affine factors. Write
\[
F=\sum_{i\ge0}(-u)^i B_i,\ H=1/F,\ D=u\partial_u,\ P=-DF/F,\ A=P-D.
\]
For \(r\ge1\), put \(K_r=H\sum_{j\ge0}(-u)^j B_{r+j}\). By the hook identity, \([u^a]K_r=\Psi(s_{(a+1,1^{r-1})})\). In particular \(K_r(0)=B_r\), \(c_r=[u]K_r=B_1 B_r-B_{r+1}\). Put
\[
M_r=A K_r,\quad N_r=A(A+1)K_r/2,\quad W=(A+1)P=P^2+P-DP.
\]
For a fresh variable \(t\), let \(f_r=1+rt,\ R=(1-tP)^{-1},\ T_r=1+tR(D+r)=R(f_r-tA)\). Prime indicates the new specialization.

The identities \(F'=(1+tD)F,\ B_r'=f_r B_r,\ P'=T_0P,\ K_r'=T_rK_r\) follow directly from the definitions (for the hook numerator use \(D+r\)). Since \(DR=tR^2DP\), the product rule gives
\[
A'T_r=T_r A,\qquad A'(Rg)=R A g .
\]
Thus \(M_r'=T_r M_r,\ N_r'=T_r N_r,\ W'=T_0W\). The operators \(T_r\) preserve coefficientwise positivity when \(P\ge0\), and \(P\ge0\) persists by \(P'=T_0P\).

At the ordinary alphabet, put \(q_i=x_i/(1-u x_i)\). With the auxiliary variable \(v\), \(E(v)=\prod_i(1+v x_i)\),
\[
K(u,v)=\sum_{r\ge1}K_r(u)v^{r-1}=\frac{H(u)E(v)-1}{u+v}.
\]
The product \(HE(v)=\prod_i(1+(u+v)q_i)\) and \(P e_j(q)-D e_j(q)=u(j+1)e_{j+1}(q)\) give, by differentiation and induction,
\[
A^{\overline m}K(u,v)/m!=u^m\sum_{j\ge m+1}(u+v)^{j-m-1}e_j(q).
\]
Here \(A^{\overline m}=A(A+1)\cdots(A+m-1)\) with empty product 1. Thus the ordinary coefficient of a monomial of degree \(n+r\) with support size \(\ell\) in \([u^n]K_r,M_r,N_r\), respectively, is
\(\binom{\ell-1}{r-1},\binom{\ell-2}{r-1},\binom{\ell-3}{r-1}\), with binomials zero for negative upper indices or out-of-range lower indices. These kernels are nonnegative and stay so by intertwining. Also \(P=\sum_i z_i,\ W=2\sum_{i<j}z_i z_j\) at the ordinary alphabet, where \(z_i=u x_i/(1-u x_i)\). Consequently \(W\ge0\) at every stage.

## 3. Single-index positive differences

Define
\[
X_r=B_1M_r-P B_{r+1},\quad V_r=M_r+K_r-(1+P)B_r,\quad
G_r=(r-A)X_r-B_{r+1}W=(r+1)X_r-2B_1N_r.
\]
The last equality follows from \(AM_r=2N_r-M_r\) and \(AP=W-P\).

At the ordinary alphabet their \(u^0,u^1\) coefficients vanish. For \(n\ge2\), a monomial of degree \(n+r+1\), support size \(\ell\), with \(b\) repeated letters (multiplicity at least two) and \(s=\ell-b\) singletons, has coefficient
\[
[u^n]X_r:\quad s\binom{\ell-3}{r-1}+b\binom{\ell-2}{r-1}-I,
\]
where \(I=1\) exactly on the two multiplicity patterns \((n+1,1^r)\), \((n,1^{r+1})\). This is because \(p_n e_{r+1}\) has precisely those patterns and unit coefficient. On the first pattern \(X_r=B_1N_r=0\) coefficientwise; on the second their coefficients are \(2r,1\). Off these patterns \(X_r=B_1M_r\ge B_1N_r\). Thus \(X_r,G_r\ge0\). Similarly the coefficient of \([u^n]V_r\) on a monomial of degree \(n+r\) is
\[
\binom{\ell-2}{r-1}+\binom{\ell-1}{r-1}-I',
\]
where \(I'=1\) exactly on \((n+1,1^{r-1})\), \((n,1^r)\); the second binomial is at least one there. Hence \(V_r\ge0\).

Exact fresh-factor recurrences are
\[
\begin{aligned}
X_r'&=f_1T_rX_r+r t^2 R B_{r+1}W,\\
V_r'&=T_rV_r+r t^2 R B_rW,\\
G_r'&=f_1T_rG_r+r(r+1)t^2 R B_{r+1}W.
\end{aligned}
\]
For the first two use \(f_1T_r-f_{r+1}T_0=r t^2 R(A+1)\) and \(T_r(1+P)-f_r(1+T_0P)=r t^2 RW\); the third follows from the second expression for \(G_r\) and the intertwining identity for \(N_r\). Therefore all three series, and \((r-A)X_r=G_r+B_{r+1}W\), stay nonnegative.

## 4. Two-index auxiliary series and ordinary coefficient comparisons

Fix \(p>q\ge1\), let \(d=p-q\), \(B=B_p,\ C=B_q,\ E=B_{p+1},\ F_*=B_{q+1}\), and \(\Delta=BF_*-EC\). Initially \(\Delta\ge d EC/(q+1)\): for any content of \(EC\) with \(k\) doubled letters, the ratio of \(BF_*\) to \(EC\) is \((p+1-k)/(q+1-k)\ge(p+1)/(q+1)\). Contents absent from \(EC\) do not obstruct the inequality. In particular \(p\Delta\ge EC\), since \(pd\ge q+1\). Both inequalities persist, because
\[
\Delta'=f_p f_{q+1}\Delta+d t^2 EC,\qquad f_p f_{q+1}-f_{p+1} f_q=d t^2.
\]

Put \(J=C K_p-B K_q\). The coefficients are Giambelli determinants with arms \((a,0)\), legs \((p-1,q-1)\) for \(a\ge1\); \(J(0)=0,\ [u]J=\Delta\). The known two-column-core recurrence is \(J'=f_q T_pJ+d t^2 R B M_q\), from \(f_qT_p-f_pT_q=d t^2 RA\).

Use the auxiliary series
\[
\begin{aligned}
U&=B_1 J-P\Delta,\\
Q&=B X_q-E V_q,\\
Y_1&=pq U+pB X_q-qC X_p,\qquad Y=qU+d Q.
\end{aligned}
\]
We establish their ordinary nonnegativity; it suffices to do so for \(U,Q,pB X_q-qC X_p\).

### 4.1. The tableau injection for \(U\)

For \(n\ge1\), the ordinary coefficient difference is \(e_1[u^n]J-p_n\Delta\). Given a tableau of the shape for \([u]J\) and a letter \(i\) of \(p_n=\sum_i x_i^n\), insert \(n-1\) copies of \(i\) into the first row in sorted order; lower rows are unchanged. The first two first-row entries weakly decrease, so column strictness remains. Keep \(i\) as the distinguished extra \(e_1\) letter. This is weight-preserving and injective (remove \(n-1\) copies of the distinguished letter in the first row). At \(n=0\) the series vanish. Thus \(U\ge0\).

### 4.2. The weighted subset transfer for \(Q\)

Fix \(n\ge2\) and a target monomial. In the coefficient of \(e_{p+1}[u^n]V_q\), an allocation consists of a \((p+1)\)-set \(S\) of letters and residual multiplicities \(\nu\). Write \(k=|\operatorname{supp}\nu|\). Distribute its nonnegative weight \(V_q(\nu)\) equally among choices of \(a\in S\setminus\operatorname{supp}\nu\) if \(k\le p\), and equally among all \(a\in S\) if \(k>p\). There is always at least one choice. Transfer \(a\) to the residual, obtaining \(p\)-set \(T=S\setminus\{a\}\) and \(\eta=\nu+1_a\), an allocation in \(e_p[u^n]X_q\). We show the total incoming weight at every \((T,\eta)\) is at most \(X_q(\eta)\).

First, when \(a\) is a new singleton, \(X_q(\nu+1_a)\ge V_q(\nu)\). If \(k<q\), \(V_q=0\). If \(k=q\), \(V_q\le1\) and positivity requires at least two repeated letters (the sole repeated-letter pattern is excluded by \(I'\)); \(X_q\) then has coefficient at least one. If \(k\ge q+1\), put \(a_0=\binom{k-2}{q-1}\ge1,\ b_0=\binom{k-1}{q-1}\le(k-1)a_0\). The new \(X_q\) is at least \((k+1)a_0-1\ge a_0+b_0\ge V_q\).

Now let \(\ell=|\operatorname{supp}\eta|,\ h=|T\cap\operatorname{supp}\eta|,\ b\) the number of repeated letters, \(s=\ell-b\).
* If \(\ell\le p\), only singleton predecessors are allowed. There are at most \(\ell-h\), each with probability \(1/(p+1-h)\), so the assertion follows from the preceding comparison.
* If \(\ell=p+1\ge q+2\), put \(a_0=\binom{\ell-3}{q-1}, b_0=\binom{\ell-2}{q-1}, c_0=\binom{\ell-1}{q-1}\). Let \(m\le b\) be the number of repeated letters outside \(T\). If \(\ell=h\) there is no predecessor. Otherwise there are \(\ell-h-m\) eligible singleton predecessors with weights at most \((a_0+b_0)/(\ell-h)\) and \(m\) repeat predecessors with weights at most \((b_0+c_0)/\ell\). The sum is at most \(a_0+b_0+(b/\ell)(c_0-a_0)\). This is at most \(X_q(\eta)=\ell a_0+b(b_0-a_0)-I\), because \((\ell-1)a_0-b_0\ge1\) and \(\ell(b_0-a_0)\ge c_0-a_0\). The first follows from \(b_0/a_0=(\ell-2)/(\ell-q-1)\le\ell-2\). For the second, when \(q=1\) both differences vanish, and otherwise Pascal gives \((c_0-b_0)/(b_0-a_0)=(\ell-2)/(\ell-q)\le\ell-1\).
* If \(\ell\ge p+2\), both types of predecessor have denominator \(p+1\). With the same binomials, total weight is at most \([s(a_0+b_0)+b(b_0+c_0)]/(p+1)\le s a_0+b b_0=X_q(\eta)\), since \(I=0,\ b_0\le p a_0,\ c_0\le p b_0\) by their successive binomial ratios and \(\ell\ge q+3\).

This proves the coefficient inequality \(Q\ge0\). The coefficients for \(n=0,1\) were zero.

### 4.3. A normalized monotone subset weight for \(Y_1\)

For fixed \(n\ge2\), let \(\xi\) be any multiplicity vector of degree \(n+1\). For a set \(S\) of \(j\ge1\) letters put \(\eta=\xi+1_S\), \(\ell=|\operatorname{supp}\eta|,\ x=\ell-j=|\operatorname{supp}\xi\setminus S|\), and let \(b\) count repeats of \(\eta\). Define
\[
v_j(S;\xi)=\frac{X_j(\eta)}{j\binom{\ell}{j}},
\]
where \(X_j(\eta)\) denotes the ordinary coefficient at \(u^n\). We claim this weight is nonincreasing under adjoining a new letter to \(S\).

For \(\ell\ge3\), the uncorrected weight (before subtracting \(I/(j\binom{\ell}{j})\)) simplifies to
\[
\frac{x[\ell(x-1)+b(j-1)]}{\ell(\ell-1)(\ell-2)}.
\]
When \(x=0\) the weight is zero. When \(x=1\) the formula simplifies to \((b-I)/(j(j+1))\), also valid for \(\ell=2\) by direct binomial evaluation; adjoining an exterior letter preserves \(b\) and only increases the denominator, and adjoining a support letter gives \(x=0\) (the exceptional subtraction is treated below). For \(x\ge2\):
* Adjoining a letter outside the support of \(\xi\) preserves \(x,b\), increases \(\ell,j\) by one. After cancelling positive common factors, the old-minus-new uncorrected comparison is \(2(\ell+1)(x-1)+b(2j-x-1)\ge0\). If the coefficient of \(b\) is negative, use \(b\le\ell\) to bound below by \(\ell(x+2j-3)+2(x-1)\ge0\).
* Adjoining an old repeated letter reduces \(x\) by one, keeps \(\ell,b\), and reduces the bracket \(\ell(x-1)+b(j-1)\) by \(\ell-b\ge0\).
* Adjoining an old singleton reduces \(x\) by one, keeps \(\ell\) and increases \(b\) by one. The numerator difference is \((j+2x)(x-1)+b(j-x)\ge0\). If \(j<x\), use \(b\le\ell=j+x\); the lower bound is \(x^2-2x+jx+j^2-j\ge0\).

If only the new weight has \(I=1\), the correction helps. If the old weight has \(I=1\), there are two cases. At \(x=1\) it is the one-repeat pattern \((n+1,1^j)\) with weight zero; adding an outside letter stays in that pattern with larger \(j\), or adding an inside letter makes \(x=0\). At \(x=2\) it is \((n,1^{j+1})\) with weight \(4/[(j+2)(j+1)]\). An outside letter stays in that pattern with larger \(j\). An inside repeated letter gives the weight-zero \(x=1\) pattern, and an inside singleton gives \(x=1,b=2\) of weight \(2/[(j+2)(j+1)]\). This also covers the small support boundaries. The claimed monotonicity follows.

Now expand \(e_p[u^n]X_q/q\) as a weighted sum over \(\xi\) of degree \(n+1\), a \(p\)-set \(T\), and a \(q\)-set \(S\): the weight is \(v_q(S;\xi)\). Indeed, for each original residual monomial \(\eta\), the splitting \(\eta=\xi+1_S\) has exactly \(\binom{\ell}{q}\) possibilities and the denominator was chosen accordingly. For the reversed product \(e_q[u^n]X_p/p\) use the same pairs of sets but the weight \(v_p(T;\xi)\). Fix \(\xi\) and the multiplicities of \(1_S+1_T\). The doubled letters are forced into both sets and the single letters split uniformly between the two prescribed sizes. A uniform random permutation of the single letters couples a uniform \(q\)-set with a uniform \(p\)-set containing it (include the common forced letters in both). Monotonicity then gives average \(v_q\ge v_p\). Summing establishes \(p e_p X_q\ge q e_q X_p\), hence \(Y_1\ge0\) initially.

## 5. Positive induction for the two-index series

Write \(L(t)=p+(p+pq-q)t\). The exact identities
\[
\begin{aligned}
U'={}&f_1 f_qT_p U+t^2R\{d f_1 B X_q+L(t)\Delta W+d t EC W\},\\
Q'={}&f_{p+1}T_q Q+p t^2 T_q(B X_q)+q t^2 R(f_p\Delta-t EC)W,\\
Y_1'={}&f_1 f_qT_p Y_1+t^2R\{pd f_1 B(q-A)X_q\\
&\hspace{35mm}+pq W[(L(t)+f_p)\Delta+2d t EC]\}
\end{aligned}
\]
follow from the recurrences in Sections 2–3 and \(\Delta'\). For clarity, the first is obtained by expanding \(B_1'J'-P'\Delta'\), using \(T_p-f_pT_0=p t^2RA\), \(AP=W-P\), and \(B_1 B M_q-P EC=B X_q+P\Delta\). The second follows by using the recurrences for \(X_q,V_q\), \(f_1 f_p-f_{p+1}=p t^2\), and \(f_p B B_{q+1}-f_{p+1}EC=f_p\Delta-tEC\). For the third subtract the updates of \(p B X_q\) and \(q C X_p\) using \(f_pT_q-f_qT_p=-d t^2RA\), then add \(pq U'\). Each right side preserves positivity, since \(p\Delta\ge EC\), \((q-A)X_q=G_q+B_{q+1}W\ge0\) and \(L(t)\ge0\). Thus \(U,Q,Y_1,Y\) are jointly nonnegative at every stage.

## 6. The target recurrence and conclusion

Define
\[
J_1^+=c_q K_p-c_p K_q+\Delta.
\]
Its \(u^0,u^1\) coefficients vanish. For \(a\ge2\), \([u^a]J_1^+\) is precisely the specialized Giambelli determinant for Frobenius arms \((a,1)\), legs \((p-1,q-1)\), i.e. conjugate heights \((p,q+1,2,1^{a-2})\). Hence it is initially monomial-positive.

The exact fresh-factor recurrence is
\[
(J_1^+)'=f_{q+1}T_p J_1^+ +t^2R(Y+tY_1).
\]
Here is a derivation avoiding any assumed total positivity of \(R\). Since \(c_r'=f_{r+1}c_r+r t^2B_1B_r\), \(f_{q+1}T_p-f_{p+1}T_q=d t^2R(A+1)\), and \(qT_p-pT_q=-d(1+tRD)\), writing \(J_1=c_qK_p-c_pK_q\) gives
\[
J_1'=f_{q+1}T_pJ_1+q t^2 B_1T_p J+d t^2R[(c_p+t B_1B)M_q-E K_q].
\]
Add \(\Delta'\) and subtract \(f_{q+1}T_p\Delta\). Factoring \(t^2R\), the extra term becomes
\[
q B_1(f_p-tA)J+d(Q+P\Delta)+dt(BX_q+P\Delta)-p f_{q+1}P\Delta.
\]
This uses \(c_pM_q-E(K_q-C)=Q+P\Delta\). The constant in \(t\) is \(qU+dQ=Y\), and the linear coefficient is \(pqU+pBX_q-qCX_p=Y_1\), because \(B_1AJ=C X_p-B X_q-P\Delta\). All terms of the target recurrence are nonnegative by Section 5, so induction gives all independent affine factors, all arm lengths, and all leg lengths.

Combining with the prior two-nonunit theorem covers every \(\lambda_2\le3,\lambda_3\le2\). For a skew shape the LR expansion only involves straight partitions contained in the outer shape. Homogenizing each independent factor separately to the determinant width gives the original \(\alpha_i+\beta_i n\) formulation (including zero \(\alpha_i\)).

## 7. Exact diagnostics and remaining scope

The standard-library [checker](../sims/rank2_core3_agent36.py) independently represents symmetric functions in the elementary-product basis, applies each fresh coefficient operator directly by elementary degree weights, and checks the recurrences, initial differences and selected multi-factor profiles. Local execution: 6,480 exact recurrence coefficients, 58,954 ordinary monomial coefficient checks, 7,435 selected composed coefficient checks, PASS. These are diagnostics, not finite bounds in the proof. All comparisons and fresh-factor induction above are analytic. The main new ingredient is the positive weighted transfer and normalized monotone subset comparison supporting \(Q,Y_1\), not an assumption that all hook minors or all cubic operators preserve positivity. The remaining three-nonunit cores with third height at least three and nonempty unit tail are not covered. Independent mathematical review and scoped priority remain pending.
