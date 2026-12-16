# Uniform trace-deficit bound when either singular-density family commutes

**Agent 18, 2026-11-30. Candidate analytic theorem; independent review and comprehensive novelty comparison pending.** This is a structural exclusion of an entire broad-spectrum class of trace-endpoint extremizers, not a resolution of the original unrestricted constant.

## Theorem

For any finite family of same-size complex rectangular matrices \(B_i\), suppose either all \(|B_i^*|=(B_iB_i^*)^{1/2}\) commute or all \(|B_i|=(B_i^*B_i)^{1/2}\) commute. Define
\[
n=\sum_i\|B_i\|_1-\|\sum_i B_i\|_1,\qquad
E=\sum_{i<j}(\|B_i\|_1+\|B_j\|_1-\|B_i+B_j\|_1).
\]
Then, regardless of family size, dimensions, ranks, weights, or spectral ranges,
\[
\boxed{n\le5E.}\tag{1}
\]
Consequently for triples of Schatten-\(p\) matrices \(A_i\) with the same one-sided commutation property and \(1<p\le2\), the standard deficits \(N_p,D_p\) satisfy
\[
\boxed{N_p\le p(1+\sqrt{10})^2D_p.}\tag{2}
\]
In particular the scaled trace-endpoint coefficient on this class is zero. This applies to arbitrary unequal singular spectra, not only subpolynomial spectral ranges.

The trace bound is not asserted sharp: even the orthogonal-left rank-one case has constant at least \(2.692705\ldots\).

## 1. Weighted Bures quadratic estimate

For PSD matrices \(H,D\), define \(b(H,D)=\min_U\|\sqrt H-U\sqrt D\|_F\), equivalently the optimal Frobenius distance between square Gram factors. If \(D>0\), define
\[
Q_D(Z)=\langle Z,(L_D+R_D)^{-1}Z\rangle_F
=\sum_{l,m}\frac{|Z_{lm}|^2}{d_l+d_m},
\]
where the displayed sum uses an eigenbasis of \(D\). We will use the dimension-free inequality
\[
b(H,D)^2\le2Q_D(H-D).\tag{3}
\]
For completeness, put \(M_s=(1-s)D+sH\) and \(\Delta=H-D\). For \(0\le s<1\), let \(K_s\) solve \(K_sM_s+M_sK_s=\Delta\); it is Hermitian and unique. Solve the linear matrix ODE \(Z_s'=K_s Z_s,\ Z_0=\sqrt D\) on each compact subinterval of \([0,1)\). Uniqueness for the linear equation for \(Z_s Z_s^*\) gives \(Z_sZ_s^*=M_s\). Its squared Frobenius speed is \(\operatorname{tr}K_sM_sK_s=Q_{M_s}(\Delta)/2\). Since \(M_s\succeq(1-s)D\), inverse order for the positive definite Hilbert--Schmidt superoperators gives \(Q_{M_s}(\Delta)\le Q_D(\Delta)/(1-s)\). The path has integrable speed, hence converges in Frobenius norm to a factor of \(H\); its length is at most \(\sqrt{2Q_D(\Delta)}\). Minimizing over factor gauges yields (3). No invertibility of \(H\) is needed.

## 2. A coordinatewise mean with arbitrary unequal weights

By adjoint symmetry assume the left densities commute. Pad rectangular matrices to square matrices and simultaneously diagonalize the left densities. Write
\[
B_i=\sum_l b_{il} e_l v_{il}^*,\qquad b_{il}\ge0,
\]
where the columns \(v_{il}\) of each \(V_i\) form a unitary frame, extending the singular support arbitrarily on zero weights. Let \(D_i=\operatorname{diag}(b_{il})\), \(D=\sum_i D_i=\operatorname{diag}(d_l)\); discard columns with \(d_l=0\). In the formulas on the remaining columns \(V_i\) and any unitary tested on those columns are isometries. Trace-norm duality gives
\[
n=\frac12\min_W\sum_{i,l}b_{il}\|v_{il}-We_l\|^2
\]
with a unitary \(W\) in the full padded space, and the same formula for each pair deficit \(e_{ij}\), restricted to \(i,j\).

Let \(c_l=\sum_i(b_{il}/d_l)v_{il}\), and form the weighted mean frame \(C\) with columns \(\sqrt{d_l}c_l\). Its Gram is \(H=C^*C\). The weighted variance identity gives the **exact** decomposition
\[
n=\frac12 V+\frac12 b(H,D)^2,\quad
V=\sum_{l,i} b_{il}\|v_{il}-c_l\|^2
=\sum_l\sum_{i<j}\frac{b_{il}b_{jl}}{d_l}\|v_{il}-v_{jl}\|^2.\tag{4}
\]
Indeed, for each fixed target \(We_l\) subtract and add \(c_l\); the cross term cancels, and minimizing the remaining weighted mean error over \(W\) is rectangular Procrustes, equal to squared Bures distance. The pair analog of the variance identity implies
\[
\sum_l\frac{b_{il}b_{jl}}{b_{il}+b_{jl}}\|v_{il}-v_{jl}\|^2\le2 e_{ij}
\]
(interpret zero denominator terms as zero). Since \(d_l\ge b_{il}+b_{jl}\), it follows that \(V\le2E\).

## 3. Relative quadratic charge for the mean Gram

Write \(p_{il}=b_{il}/d_l\), so \(\sum_i p_{il}=1\). Entrywise,
\[
(H-D)_{lm}=\sqrt{d_ld_m}\sum_{i,j}p_{il}p_{jm}(V_i^*V_j-I)_{lm}.
\]
The same-index terms vanish. Convexity of squared modulus, followed by \(d_l+d_m\ge b_{il}+b_{jm}\), gives
\[
Q_D(H-D)
\le \sum_{i\ne j}\sum_{l,m}\frac{b_{il}b_{jm}}{b_{il}+b_{jm}}
  |(V_i^*V_j-I)_{lm}|^2.\tag{5}
\]
For each unordered pair choose its minimizing unitary \(W=W_{ij}\) above. On the retained coordinate columns,
\[
V_i^*V_j-I=(V_i-W)^*V_j+W^*(V_j-W).
\]
For complex scalars \(x,y\) and \(b,c\ge0\), weighted Cauchy--Schwarz gives
\[
\frac{bc}{b+c}|x+y|^2\le b|x|^2+c|y|^2
\]
(with the usual zero convention). Apply it to each summand of (5), using \(b=b_{il},c=b_{jm}\). Summing the first part over \(m\) uses that \(V_j\) is an isometry (Bessel inequality if columns were discarded), and summing the second part over \(l\) uses that \(W\) is an isometry. The whole contribution of ordered pair \(i,j\) is at most
\[
\sum_l b_{il}\|(V_i-W)e_l\|^2+\sum_m b_{jm}\|(V_j-W)e_m\|^2=2e_{ij}.
\]
Counting both orders yields \(Q_D(H-D)\le4E\), with no dependence on the number of inputs or any minimum positive \(b_{il}\). Combine (3),(4) to obtain (1).

## 4. Schatten transfer and robustness to noncommutation

Use the [density linearization](density-linearization-agent33.md): \(a_i=\|A_i\|_p,\ R_i=|A_i/a_i|^p,\ B_i=a_iU_iR_i\) with zero terms omitted, and the corresponding trace deficits \(n,E\). It proves
\[
N_p\le(\sqrt n+\sqrt{pD_p})^2,\qquad E\le2pD_p.
\]
Commutativity of the left (or right) densities is preserved by spectral powers, so (1) gives (2).

The proof also yields a quantitative necessary noncommutation condition for unrestricted trace-endpoint extremizers. Let \(\rho_i=U_iR_iU_i^*\) be the trace-one left densities, and let \(\sigma_i\) be *any* commuting trace-one PSD family in the padded left space. Put \(q=\sum_i a_i b(\rho_i,\sigma_i)^2\). Extend the polar maps to unitaries; write \(B_i=a_i\rho_i W_i\). Replace it by \(B_i'=a_i\sigma_i W_i\). For Gram factors choose a simultaneous right gauge for the original pair \(\sqrt{a_i}\sqrt{\rho_i},\sqrt{a_i}W_i^*\sqrt{\rho_i}\) so that its first factor is optimally aligned to \(\sqrt{a_i}\sqrt{\sigma_i}\). The second factor has exactly the same approximation error by unitary invariance. Thus, writing \(n',E'\) for the new deficits, the Procrustes formula and ordinary triangle inequality in the direct sum Frobenius space give
\[
|\sqrt n-\sqrt{n'}|\le\sqrt{2q},\qquad
|\sqrt E-\sqrt{E'}|\le\sqrt{2(m-1)q},
\]
where \(m\) is the family size (for the second inequality use the pairwise inequalities and Euclidean triangle inequality on the list of pair square roots). For triples, (1) therefore gives
\[
\boxed{\sqrt n\le\sqrt{5E}+(2\sqrt5+\sqrt2)\sqrt q.}\tag{6}
\]
The identical conclusion holds for the right densities by adjoints. On any sequence with \(\delta\log(1/\delta)N_{1+\delta}/D_{1+\delta}\) bounded below by a positive constant, density linearization forces \(E=o(n)\). Therefore every commuting comparison family on **either** side satisfies
\[
\liminf q/n\ge(2\sqrt5+\sqrt2)^{-2}>0.
\]
In particular an approximation to commuting singular densities with weighted squared Bures error \(o(n)\) cannot contain logarithmically divergent extremizers. This condition is relative to the possibly vanishing triple deficit, not to total mass.

## 5. Lower witness and scope

Take \(B_i=e_i v_i^*\), with \(e_1,e_2,e_3\) orthonormal, and three unit real vectors in a two-dimensional plane with pairwise inner products \(-1/2\). The left densities are three orthogonal rank-one projections. Each pair Gram on its two nonzero rows has eigenvalues \(3/2,1/2\); the triple Gram has eigenvalues \(3/2,3/2,0\). Thus the ratio at \(p=1\) is
\[
\frac{3-2\sqrt{3/2}}{3(2-\sqrt{3/2}-\sqrt{1/2})}
=2.692705\ldots.
\]
The same fixed witness gives the corresponding lower limit as \(p\downarrow1\) for the one-sided commuting class. It shows the boundedness theorem is not a disguised constant-one Hlawka inequality. Exact sharp bounded constant and the unrestricted trace coefficient remain unresolved. The new ingredient is the coordinatewise weighted mean Gram estimate (5) with no spectral-range restriction; it bypasses the common global cutoff used in prior manuscripts. The argument is analytic; no formalization or independent review is claimed.
