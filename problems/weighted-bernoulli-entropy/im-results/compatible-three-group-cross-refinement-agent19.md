# Compatible three-group swaps: all group sizes at least three

Agent19, 2026-12-04. **Analytic partial theorem, independent review and literature priority pending.** Strengthens [large three-group swaps](large-three-group-swaps-agent19.md), proof blob d1ed37844f0ac04be3054592b61c5351994f5492. Uses that result's exact quotient loss decomposition and within-group lower bounds, but replaces its cross-block bound by a sharp cancellation inequality. No solution-count increment.

## Theorem

For the compatible three-group swap quotient defined in the preceding manuscript, with three group sizes each at least three, the entropy is strictly jointly concave on the open probability cube and concave on its closure. Coordinates can be independently complemented and arbitrarily many revealed coordinates adjoined.

In particular the new theorem handles the previously uncovered infinite family of sizes \((3,3,m)\), \(m\ge3\), and \((3,4,4)\). No finite computation or numerical premise is used.

## 1. Cancellation in the four group-mass cross derivatives

Use the preceding proof's notation: each group has all-one mass \(a_g\), all-zero mass \(b_g\) and active probability \(s_g=a_g+b_g\le1\). The loss is the sum of three pair losses minus two triple corrections, each
\[
C(x,y,z)=F(x,y)+F(x,z)+F(y,z)-F_3(x,y,z)
\]
where \(F\) and \(F_3\) are the two- and three-atom merging losses. Fix two groups \(g,h\), with masses \((a,b)=(a_g,b_g),(c,d)=(a_h,b_h)\); the third group has \((e,f)\). Only \(F(ad,bc)\) and the two corrections depend jointly on these two groups. Their triples, up to permutation, are
\[
(x,y,z)=(adf,bcf,bde),\qquad (x',y',z')=(ade,bce,acf).
\]
Treat these six group masses as positive independent variables when differentiating this loss expression; their actual bit-product substitutions are made afterward.

For \(A\in\{a,b\},B\in\{c,d\}\), compare \(A B\,L_{AB}\) with \(A B\, [F(ad,bc)]_{AB}\), where subscripts denote mixed partial derivatives in distinct group variables. We will prove for all four pairs that
\[
0\le A B\,L_{AB}\le A B\, [F(ad,bc)]_{AB}\le\tfrac12\sqrt{abcd}. \tag{1}
\]
The bound does not require any minimum group size.

The pair-loss derivative for the same-state choices \(A=a,B=c\) and \(A=b,B=d\) is
\[
K_0=\frac{ad\,bc}{ad+bc},
\]
after multiplication by \(AB\). The opposite-state choice \(A=a,B=d\) gives
\[
K_1=ad\big[\log(1+bc/ad)-bc/(ad+bc)\big],
\]
and the other choice interchanges \(ad,bc\). Each is nonnegative and at most \(\sqrt{abcd}/2\) by the scalar inequalities in [the single-collision proof](single-collision-joint-concavity-agent51.md).

For a triple, set \(s=x+y+z\) and \(D_{xy}=xyz/((x+y)s)\). Its derivatives satisfy
\[
C_x=\log(1+yz/(xs)),\quad C_{xy}=z/((x+y)s)
\]
with cyclic analogues. Homogeneity gives \(\sum_b b C_{ab}=0\). For two distinct group mass variables \(A,B\), each triple atom is a monomial of degree at most one in each variable. Thus
\[
AB\,\partial_{AB}C=
\sum_{\omega\ {\rm containing}\ A,B} \omega C_\omega
-\sum_{\omega<\tau}D_{\omega\tau}
\big(1_{A\mid\omega}-1_{A\mid\tau}\big)
\big(1_{B\mid\omega}-1_{B\mid\tau}\big).
\]
Here \(1_{A\mid\omega}\) indicates that the atom monomial contains \(A\); the second term follows by expanding the homogeneous mass-Hessian identity. This formula avoids any estimate on cancellation between unrelated entries.

For same-state \(a,c\), in the first triple the indicators are \((1,0,0)\), \((0,1,0)\). Hence the correction is \(D_{xy}=f K_0 z/s\in[0,fK_0]\). In the second triple the indicators are \((1,0,1),(0,1,1)\); the correction is \(z'C_{z'}+D_{x'y'}\). By \(\log(1+t)\le t\), its first term is at most \(x'y'/s'\); its second is \(e K_0 z'/s'\). Since \(x'y'/s'=eK_0(x'+y')/s'\), their sum is at most \(e K_0\) and is nonnegative. The \(b,d\) case interchanges the two triples. Thus the two corrections together subtract between zero and \((e+f)K_0\le K_0\).

For opposite-state \(a,d\), in the first triple the indicators are \((1,0,0)\), \((1,0,1)\). Hence the correction is \(x C_x-D_{xy}\). Put \(r=y/x=bc/ad\) and \(u=z/s\in(0,1)\). Exactly
\[
x C_x-D_{xy}=x\left[\log(1+r u)-\frac{r u}{1+r}\right].
\]
The bracket vanishes at zero and is increasing on \(0\le u\le1\), since its derivative \(r/(1+ru)-r/(1+r)\ge0\). It is therefore between zero and \(\log(1+r)-r/(1+r)\). Multiplying by \(x=ad f\) bounds the correction by \(fK_1\). In the second triple the indicators interchange roles; the correction is \(x'C_{x'}-D_{x'y'}\) and is bounded between zero and \(eK_1\) by the identical argument. The \(b,c\) case interchanges \(ad,bc\). Again the sum of corrections cannot exceed the pair derivative because \(e+f\le1\). This proves (1).

## 2. Improved bit-level cross-block bound

For \(i\in G_g,j\in G_h\), let \(p_i,q_i\) be the bit probabilities, \(P_i,Q_i\) the products of respective probabilities in its group with \(i\) omitted, and \(r_i=\sqrt{P_iQ_i}\). The normalized negative entropy Hessian \(M=I+\operatorname{diag}\sqrt{p_iq_i}\nabla^2 L\operatorname{diag}\sqrt{p_iq_i}\) has mixed entry
\[
M_{ij}=\sqrt{p_iq_i p_jq_j}
\left[P_iP_j L_{ac}-P_iQ_j L_{ad}-Q_iP_j L_{bc}+Q_iQ_j L_{bd}\right].
\]
Because \(a=p_iP_i,b=q_iQ_i,c=p_jP_j,d=q_jQ_j\), the quantity \(M_{ij}/(r_i r_j)\) equals
\[
q_i q_j\,\frac{ac L_{ac}}{\sqrt{abcd}}
-q_i p_j\,\frac{ad L_{ad}}{\sqrt{abcd}}
-p_i q_j\,\frac{bc L_{bc}}{\sqrt{abcd}}
+p_i p_j\,\frac{bd L_{bd}}{\sqrt{abcd}} .
\]
Each of the four normalized coefficients belongs to \([0,1/2]\) by (1), and the four nonnegative probability weights sum to one. Hence
\[
\boxed{|M_{ij}|\le r_i r_j/2.} \tag{2}
\]
This improves the previous \((1/2+s_l)r_i r_j\) bound, and explains why triple corrections cannot amplify the pair-mass mixed derivatives.

## 3. Uniform diagonal scaling for all group sizes at least three

As in sections 2 and 4 of [the preceding proof](large-three-group-swaps-agent19.md), write \(d_i=M_{ii}>0\) and scale by \(\operatorname{diag}(d_i^{-1/2})\). The scaled within-group block is bounded below by \(2I/7\) for size three, \(3I/10\) for size at least four, and \(5I/8\) for size at least five. Set
\[
\eta_g^2=\sum_{i\in G_g}P_iQ_i/d_i.
\]
The earlier proof gives \(\eta_g^2<2/25\) for every size at least four. By (2), the norm of the scaled off-block \(g,h\) is at most \(\eta_g\eta_h/2\), using its Frobenius norm.

For size three improve the old estimate as follows. Put \(P=\max(P_i,Q_i)\), \(Q=\min(P_i,Q_i)\), \(t=\sqrt P\). Then \(d_i\ge1-P\), \(Q\le(1-t)^2\) by the geometric/arithmetic mean inequality. For \(t\le1/2\), \(PQ/d_i\le1/12\). For \(t\ge1/2\),
\[
PQ/d_i\le t^2(1-t)/(1+t).
\]
The derivative of the last function has the sign of \(1-t-t^2\) (for \(t>0\)); its maximum is at \(\alpha=(\sqrt5-1)/2\) and equals \(\alpha^5=(5\sqrt5-11)/2<1/11\). The rational inequality follows by squaring \(\sqrt5<123/55\) (since \(5\cdot55^2=15125<15129=123^2\)). Thus \(\eta_g^2<3/11\) for size three, and in fact for every size at least three.

All three scaled diagonal blocks now dominate \(2I/7\), and each cross-block norm is less than \(3/22\). For a vector with block norms \(z_1,z_2,z_3\), the quadratic form is bounded below by
\[
(2/7)\sum z_g^2-(3/11)\sum_{g<h}z_gz_h
\ge (2/7-3/11)\sum z_g^2=\tfrac1{77}\sum z_g^2,
\]
because \(\sum_{g<h}z_gz_h\le\sum_g z_g^2\). This strictly positive lower bound proves the theorem.

The only remaining compatible distinct-weight cases have at least one group of size one or two. The incompatible frontier is unchanged: common sign classes \((1,1)\) or \((1,2)\). A failed bound or a gap in these cases is not evidence of nonconcavity.

## 4. Additional exact external-overlap budget for smaller groups

The following auxiliary result may be useful for the remaining small-group cases. In the conditional two-mass representation from section 2 of the preceding proof, revealing the exact \(g\)-pattern gives
\[
L=L_{hl}+\sum_y F(a_g A_y,b_g B_y).
\]
Let \(R_h=\sqrt{a_hb_h}, R_l=\sqrt{a_lb_l}\). The outside-channel overlap obeys
\[
J_g:=\sum_y\sqrt{A_yB_y}\le R_h+R_l\le2^{-m_h}+2^{-m_l}.
\]
Indeed, when only \(h\) is active, the sum is \(R_h(1-s_l)\), and vice versa. When both are active, it is exactly
\[
\sqrt{b_hb_l(a_hb_l+b_ha_l)}
+\sqrt{(a_hb_l+b_ha_l)a_ha_l}.
\]
Using \(\sqrt{u+v}\le\sqrt u+\sqrt v\) bounds this by \(R_hs_l+R_ls_h\). No overlap exists when neither is active. Thus the within-group absolute entry bound in the preceding proof can be multiplied by \(J_g\) instead of 1. The extreme-bias regime of singleton and size-two groups still needs a bound relative to their potentially small diagonal entries; this observation alone does not close it.

Independent verification and scoped priority review requested.
