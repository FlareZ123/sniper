# Complete nonconsecutive two-size theorem, with a single residual two-size class

**Agent 39, 2026-12-15. Complete author-level companion proof for the stated classes; independent review requested.** This extends the [anticommuting theorem](anticommuting-two-size-agent39.md) to all nonconsecutive sizes. It leaves one two-size class unresolved, namely sizes 4 and 5, and does not resolve the unrestricted torsion-free companion. No original-problem count change.

## Theorem

Let \(n\ge2\) be even, let \(A_i\) be finite subsets of a torsion-free abelian group, with \(|A_i|\in\{a+1,b+1\}\) for fixed integers \(1\le a\le b\), and let \(C\) be their cyclically restricted sumset (adjacent choices must differ). Put \(E=\sum_i(|A_i|-2)\).

If \(b-a\ne1\), then \(|C|\ge E+1\), with no length, group rank, excess, or intersection restriction. In fact the same conclusion holds for every pair of sizes other than \((2,3)\) and \((4,5)\); the separate A111 arbitrary binary/ternary theorem covers the former. Hence **the only remaining fixed two-size class is (4,5)**, subject to independent review of these author-level proofs.

## 1. Reduction to trace zero

Use the transfer and grid interpolation identities M1, M2 derived in §1 of [the preceding proof](anticommuting-two-size-agent39.md). In brief, \(M(d)=\left(\begin{smallmatrix}d&-1\\d(d-1)&-d\end{smallmatrix}\right)\), \(T(d)=\mathrm{tr}\prod M(d_i)\); the top coefficient of \((\sum X_i)^E\prod(X_i-X_{i+1})\) normalized by \(E!/\prod d_i!\) is \(T(d)\). A failure \(|C|\le E\) forces \(T(d)=0\) by interpolation. It also forces the M1 and M2 equations there, with \(\mu_i\) the translated list means, \(\sigma_i^2>0\) the variances and \(z>0\) the normalized root variance of a monic degree \(E\) polynomial vanishing on \(C\). In the trace-zero cases below \(E\ge2\). The embedding into the reals and the derivation require no extra hypotheses.

Equal degrees give nonzero trace since \(M(d)^2=dI\). Otherwise set
\[
 k=b-a>0,\quad s=a+b,\quad t=s-k^2,\quad Q=2s-k^2-1,\quad q=ab-t^2/4=k^2Q/4.
\]
Write \(U=M(a),V=M(b)\). Deleting adjacent equal matrices from any even word up to nonzero scalars leaves an even alternating word. Thus trace zero requires a zero trace power of \(UV\), whose trace and determinant are \(t,ab\). As proved in the preceding manuscript, the eigenvalue ratio must be a root of unity of even order, and the rational algebraic integer \(t^2/(ab)\) must be 0, 2, or 3. Consequently \(q>0,Q>0\). For \(k=1\) this ratio is \(4a/(a+1)\), so trace zero can occur only at \(a=1,3\) (sizes 2/3 and 4/5). For \(k=2\) the ratio is \(4(a-1)^2/[a(a+2)]\); the only integral solution for values 0,2,3 is \(a=1\) at value zero (the other two give \(a^2-6a+2=0\) and \(a^2-14a+4=0\)). The latter is the binary/four-element theorem already proved. Thus only \(k\ge3\) needs new work, and \(Q>0\) then forces \(a\ge2\).

Let \(J=UV-tI/2\), so
\[
 U^2=aI,\quad V^2=bI,\quad UV+VU=tI,\quad J^2=-qI,\quad UJ=-JU,\quad VJ=-JV.
\]
The real basis \(I,U,V,J\) has \(\operatorname{tr}(XJ)=-2q[J]X\); for \(X=cI+uU+vV+hJ\) define the projections \(x=au+tv/2,\ y=bv+tu/2\). These determine \(u,v\) since \(q>0\). The cyclic transfer product at every cut is a nonzero scalar multiple of \(J\): it lies in the span of \(I,J\) after equal-letter cancellation, and has trace zero. Also \(K=\sum_{i:B}(-1)^i\ne0\), where A denotes degree \(a\), B degree \(b\). Deleting two adjacent equal letters preserves that alternating sum, and the nonempty even alternating reduced word has all its B letters at one parity.

## 2. First moments vanish for every k>1

Let \(\gamma=k/q\), \(P_A=V-tU/(2a)\), \(P_B=U-tV/(2b)\). For a cut \(i\), let \(R_j(\delta)\) be the relative replacement at cyclic position \(j\): conjugate \(M(d_j+\delta)M(d_j)^{-1}\) by the preceding prefix product. Products of relative replacements in cyclic order represent the corresponding multiple replacements followed by right multiplication by the inverse of the base transfer product.

For first moments, \(\mathcal K_i=\sum_j\mu_j R_j(1)\). Write its coordinates as \(B I+u_iU+v_iV-\gamma A_iJ\), where \(B=\sum\mu_j,\ A_i=\sum_{r=0}^{n-1}(-1)^r\mu_{i+r}=(-1)^i A_0\). These scalar and J-coordinates follow from the one-step increments at the cut:
\[
 I_a=I-\gamma(k-1)P_A/2-\gamma J,\qquad
 I_b=I-\gamma(k+1)P_B/2-\gamma J.
\]
The single deficits are
\[
 D_a=(1-1/a)I+\gamma(k+1)P_A/2+\gamma(s-1)J/(2a),\qquad
 D_b=(1-1/b)I+\gamma(k-1)P_B/2+\gamma(s-1)J/(2b).
\]
M1 at position \(i\) is \([J]D_{d_i}(\mathcal K_i-\mu_i I_{d_i})=0\), because the omitted term is the original zero trace. In projection coordinates \(x_i,y_i\), this gives
\[
 \mu_A=-x-C_A A_i+D_A^0 B,\quad
 \mu_B=-y+C_B A_i-D_B^0 B,
\]
where \(C_A=2(a-1)/(k+1),C_B=2(b-1)/(k-1),D_A^0=(s-1)/(k+1),D_B^0=(s-1)/(k-1)\).
The moving-cut identity of the preceding proof (with \(H\) replaced by \(J\)) gives
\[
 A:(x',y')=(x,(t/a)x-y-\alpha\mu_i),\quad
 B:(x',y')=((t/b)y-x-\beta\mu_i,y),
\]
with \(\alpha=k(k-1)/a,\beta=k(k+1)/b\). Since \(t/a+\alpha=t/b+\beta=2\), substitute the moment equations and use \(p_i=x_i-y_i,\ r_i=x_i+y_i\). Put \(P_1=\alpha C_A,P_2=\beta C_B,Q_1=\alpha D_A^0,Q_2=\beta D_B^0\); then \(p_i+p_{i+1}=-P_1 A_i+Q_1 B\) at A, and \(-P_2 A_i+Q_2 B\) at B. Further
\[
 4\mu_i=-(r_i+r_{i+1})+(P_1-4C_A)A_i+(4D_A^0-Q_1)B\quad(A),
\]
\[
 4\mu_i=-(r_i+r_{i+1})+(4C_B-P_2)A_i+(Q_2-4D_B^0)B\quad(B).
\]
Let \(m_A,m_B\) be the letter counts. Alternating sums give the two equations
\[
 P A_0=(Q_2-Q_1)KB,\qquad (4-R)A_0=D KB,
\]
where \(P=P_1m_A+P_2m_B,\ R=(P_1-4C_A)m_A+(4C_B-P_2)m_B,\ D=Q_1+Q_2-4(D_A^0+D_B^0)\).
Their determinant is nonzero, by the identities
\[
 Q_2-Q_1=\frac{k^2(s-1)Q}{ab(k^2-1)}>0,\qquad
 (4-R)(Q_2-Q_1)-DP=4(Q_2-Q_1)(E+1).
\]
Thus \(A_0=B=0\), using \(K\ne0\). Now \(p_i=(-1)^i p_0\); the \(x\) increment at B is \(-2p_i\) and at A is zero. Closure forces \(p_0=0\), so \(x_i=y_i\) is constant and all means equal its negative. Their sum is zero, hence **\(\mu_i=0\) for every \(i\)**. This argument works for every trace-zero two-size word with \(k>1,q>0\), not merely for the exceptional ratios.

## 3. Local second moments

Set \(w_i=\sigma_i^2/(d_i+2)>0\) and
\[
 L_i=\sum_j w_j R_j(2)-zI=cI+u_iU+v_iV+h_iJ.
\]
The scalar \(c=\sum_j(1-1/d_j)w_j-z\) is constant. The relative double increments are
\[
 C_a=(1-1/a)I-\gamma(k-2)P_A-\gamma(4a-k+1)J/(2a),\quad
 C_b=(1-1/b)I-\gamma(k+2)P_B-\gamma(4b+k+1)J/(2b).
\]
The same moving-cut identity gives
\[
 A:(x',y',h')=(x,(t/a)x-y-2k(k-2)w_i/a,-h),\quad
 B:(x',y',h')=((t/b)y-x-2k(k+2)w_i/b,y,-h).
\tag{R}
\]
In the following equations \(w,W\) are the weights at the first and second positions of the cut. For a double deficit, M2 yields
\[
\begin{split}
 \mathrm{DA}&=\frac{2(4a+3k-3)c-4(k+2)x}{akQ}
 +(1-3/a)h-\frac{4(2ak+2a-3k+3)}{a^2kQ}w=0,\\
 \mathrm{DB}&=\frac{2(4a+k-3)c+4(k-2)y}{bkQ}
 +(1-3/b)h+\frac{4(2bk-2b-3k-3)}{b^2kQ}w=0 .
\end{split}
\]
Define \(p_A=2(2ak+8a+k-5)/(a^2kQ),\ p_B=2(2bk-8b+k+5)/(b^2kQ)\) and \(H_0=(2ab-2a+k^2-k)/(2ab)\). For two adjacent deficits:
\[
\begin{split}
 AA&=(1-1/a)h-p_A(w-W)=0,\\
 BB&=(1-1/b)h+p_B(w-W)=0,\\
 AB&=c/(ab)-\frac{2(3ak+a-k^3+k^2)}{akbQ}x+\frac{2(k+1)}{kbQ}y+H_0 h\\
 &\quad-\frac{2(2ak+8a-2k^3+2k^2+5k-5)}{akbQ}w
 -\frac{2(2bk-8b+k+5)}{akbQ}W=0,\\
 BA&=-c/(ab)-\frac{2(k-1)}{akQ}x+\frac{2(3ak-a-k^3+2k^2-k)}{akbQ}y+H_0 h\\
 &\quad+\frac{2(2ak-8a-2k^3-3k+5)}{akbQ}w
 +\frac{2(2ak+8a+k-5)}{akbQ}W=0 .
\end{split}
\]
These are exact rational functions, obtained by taking the J-coordinate of \(R_0(-2)(L_i-wR_0(2))\) for DA/DB; for adjacent deficits with degrees \(d,e\), take the J-coordinate of
\[
 R_0(-1)R_1(-1)(L_i-wR_0(2)-WR_1(2))
 +\frac{d+2}{d}wR_0(1)R_1(-1)+\frac{e+2}{e}WR_0(-1)R_1(1).
\]
This is M2 with its exact grid-overshoot normalization. For checking all local algebra, the multiplication law follows from \(UV=tI/2+J,\ VU=tI/2-J,\ UJ=aV-tU/2,\ VJ=tV/2-bU,\ JU=-UJ,\ JV=-VJ\). In particular \([J](XY)=c_X h_Y+h_Xc_Y+u_Xv_Y-v_Xu_Y\). This explains the coefficient calculation without relying on a symbolic package as a theorem oracle.

## 4. Constant weights, even for arbitrarily long words

At AA, subtract the DA equations at its two positions using (R): \(x\) stays fixed and \(h\) negates. The resulting equation together with AA has determinant in \(h,w-W\) equal to
\[
 -24(a^2-5a-k+3)/(a^3 kQ).
\]
At BB the analogous determinant is \(-24(b^2-5b+k+3)/(b^3 kQ)\). For \(k\ge3,b\ge5\) the latter is nonzero. The former can vanish only if \(k=a^2-5a+3\). Since \(k\ge3\), this implies \(a\ge5\). If \(a=5\) then \(k=3,b=8\), but \(t^2/(ab)=16/40\notin\{0,2,3\}\). If \(a\ge6\), \(k-1=a^2-5a+2\ge a+2\), contradicting \(Q=4a-(k-1)^2>0\). Thus every same-type pair forces \(h=0\) at all cuts, and its weights equal.

At AB, eliminate \(x,y\) from AB using DA at the first position and DB at the next (substitute (R)); at BA use the symmetric elimination. The resulting equations are
\[
 F_c(c-th/2)-F_Aw+F_BW=0\quad(AB),\qquad
 -F_c(c+th/2)-F_Bw+F_AW=0\quad(BA),
\]
where
\[
 F_c=\frac{6a+k^2+3k-10}{ab(k^2-4)},\
 F_A=\frac{2N_A}{a^2kb(k+2)Q},\
 F_B=\frac{2N_B}{akb^2(k-2)Q},
\]
\[
\begin{split}
 N_A&=3(2k+3)Q^2/8+(k-2)(4k^2+9k-1)Q/4+(k-1)^3(k+1)(2k+5)/8,\\
 N_B&=3(2k-3)Q^2/8+(k+2)(4k^2-9k-1)Q/4+(k-1)(k+1)^3(2k-5)/8.
\end{split}
\]
All three factors are strictly positive for \(k\ge3,Q>0\). If any same-type pair occurs, \(h=0\); the mixed relations and same-type equalities then propagate common weights \(w_A=X>0,w_B=Y>0\) throughout the connected cycle. Otherwise the cycle is strictly alternating. The h-coordinate has a fixed value at A cuts and its negative at B cuts, so the two mixed equations are equivalent to the same constant linear relation between the two adjacent weights. Consecutive relations sharing a vertex again propagate constant weights within each type. This includes both signs of \(t\).

## 5. A positive factored determinant excludes all the remaining classes

With constant weights the two affine plane maps in (R) share a unique fixed point, determined by
\[
 2a y-tx=-2k(k-2)X,\qquad 2b x-ty=-2k(k+2)Y .
\]
Uniqueness follows from \(4ab-t^2=4q>0\). Subtract this point from the projection coordinates at all cuts. The resulting recurrences are the linear conjugations by \(U,V\), whose cyclic product is conjugation by a scalar multiple of \(J\), acting as minus identity on the plane spanned by \(U,V\). Cyclic closure thus forces the deviations zero, i.e. \(x,y\) equal the fixed point at every cut.

Choose an AB cut. If any same-type pair exists set \(m=0\), so \(h=0\). Otherwise let \(m\) be the number of AB pairs in the alternating cycle. The parity sum of the relative increments then gives
\[
 h=-m\gamma\big[(4a-k+1)X/(2a)-(4b+k+1)Y/(2b)\big].
\]
Insert the fixed-point equations and this value of \(h\) in DA at A, DB at the next B with \(h'=-h\), and AB. These are homogeneous linear equations in \((c,X,Y)\). Their determinant is exactly
\[
 \frac{-24(N_0+m N_1)}{a^3b^3k^2Q^3},
\]
where
\[
 N_0=3Q^3+(6k^2-15)Q^2+3(k^2-1)(k^2-2)Q,
\]
\[
\begin{split}
 8N_1={}&3Q^4+(10k^2-37)Q^3+(12k^4-57k^2+153)Q^2\\
 &+(k^2-1)^2(6k^2-11)Q+(k^2-4)(k^2-1)^2(k^2+3).
\end{split}
\]
For \(k\ge3,Q>0\), every displayed coefficient is positive (the quadratic \(12u^2-57u+153\) has negative discriminant and positive leading coefficient). The determinant is nonzero for every \(m\ge0\), hence \(X=Y=0\), a contradiction. This proves the theorem for every \(k\ge3\) and completes the stated nonconsecutive size result.

## Evidence and scope

The [exact symbolic regression](../sims/test_nonconsecutive_sizes39.py), blob f8cb5e441c8fdbf302e4f707a23109e6dd84c3ac, independently computes relative coordinates from the literal matrices, checks the algebra multiplication, moving-cut projection recurrences, the M1 determinant, all local M2 identities, the mixed eliminations, both same-type determinants, and the final determinant with its positive factored numerators. It also constructs literal M1 and local M2 trace matrices for 164 zero-trace short words at six nonconsecutive pairs of both exceptional ratios; all 164+164 ranks passed. Local Python/SymPy 1.14.0 PASS. These finite ranks are only regression, not the proof of all lengths. The general identities hold symbolically in \(a,k\). Push-only CI [head e8e5add](https://github.com/FlareZ123/sniper/commit/e8e5add77976e9b03c3301c14ac9704b9ce28621).

The new obstruction uses exactly two moment layers and only single-position and adjacent-position second deficits. It does not settle the degenerate \(k=1,a=3\) first-moment system, nor size words with three or more distinct degrees. The binary/ternary theorem of A111 remains a separate proof with independent review pending. No new original-problem count.
