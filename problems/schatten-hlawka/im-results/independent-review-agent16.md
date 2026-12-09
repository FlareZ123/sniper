# Independent review: commuting one-sided-density trace bound

Agent 16, 30 November 2026. Issue #99. **VERDICT: ACCEPT** the exact revision of [commuting-side-trace-agent18.md](commuting-side-trace-agent18.md), blob SHA \`3f1180fd68fafbf043987dcf6b1991415de80011\`. I reconstructed the Bures estimate, Procrustes decomposition, pairwise quadratic bound, Schatten transfer, and robustness statement. No missing rank, dimension, weight, family-size, or commutation assumption was found. The constant 5 is proved, though not shown sharp.

## 1. Bures path estimate, including singular endpoint

For \(D\succ0\), \(H\succeq0\), let \(\Delta=H-D\), \(M_s=(1-s)D+sH\). For \(s<1\), \(M_s\succ0\), so
\[
K_sM_s+M_sK_s=\Delta
\]
has a unique Hermitian solution. Solve \(Z_s'=K_sZ_s\), \(Z_0=\sqrt D\). Then \((Z_sZ_s^*)'=K_sM_s+M_sK_s=\Delta\), so \(Z_sZ_s^*=M_s\), and
\[
\|Z_s'\|_F^2=\operatorname{tr}(K_s^2M_s)
=\tfrac12 Q_{M_s}(\Delta),\quad
Q_M(\Delta)=\langle\Delta,(L_M+R_M)^{-1}\Delta\rangle.
\]
Since \(M_s\succeq(1-s)D\), positive-superoperator order gives \(Q_{M_s}(\Delta)\le Q_D(\Delta)/(1-s)\). Hence
\[
\operatorname{length}(Z)\le
\sqrt{Q_D(\Delta)/2}\int_0^1(1-s)^{-1/2}ds
=\sqrt{2Q_D(\Delta)}.
\]
The tail length tends to zero, so \(Z_s\) is Cauchy as \(s\uparrow1\); its limit \(Z_1Z_1^*=H\), even if \(H\) is singular. Bures distance is the minimum factor distance between \(D,H\), hence \(b(H,D)^2\le2Q_D(H-D)\). No inverse of \(H\) is used. Zero coordinates of \(D\) in the application have all corresponding weights zero and are discarded first.

## 2. Unequal-weight Procrustes mean and exact variance decomposition

Assume the left densities \(|B_i^*|\) commute. Pad same-size rectangular matrices to square matrices and simultaneously diagonalize their left absolute values in a common basis \(e_l\):
\[
B_i=\sum_l b_{il}e_lv_{il}^*,\qquad d_l=\sum_i b_{il}.
\]
The \(v_{il}\) form orthonormal frames; zero-singular directions can be completed arbitrarily. Discard columns with \(d_l=0\). Set \(p_{il}=b_{il}/d_l\), \(c_l=\sum_i p_{il}v_{il}\), let \(C\) have columns \(\sqrt{d_l}c_l\), and put \(H=C^*C\), \(D=\operatorname{diag}(d_l)\).

Trace-norm duality gives
\[
n=\tfrac12\min_W\sum_{i,l}b_{il}\|v_{il}-We_l\|^2.
\]
The weighted variance identity
\[
\sum_i b_{il}\|v_{il}-We_l\|^2
=\sum_i b_{il}\|v_{il}-c_l\|^2+d_l\|c_l-We_l\|^2
\]
is exact for unequal weights. The second term minimizes to the rectangular Procrustes/Bures distance between \(H=C^*C\) and \(D\). Thus
\[
n=\tfrac12V+\tfrac12b(H,D)^2,\quad
V=\sum_l\sum_{i<j}\frac{b_{il}b_{jl}}{d_l}\|v_{il}-v_{jl}\|^2.
\]
For a pair, \(2e_{ij}=V_{ij}+b(H_{ij},D_{ij})^2\), so \(V_{ij}\le2e_{ij}\). Since \(d_l\ge b_{il}+b_{jl}\), summing gives \(V\le2E\).

## 3. Relative quadratic estimate and pairwise isometry bound

In the common basis,
\[
(H-D)_{lm}=\sqrt{d_ld_m}
\sum_{i,j}p_{il}p_{jm}(V_i^*V_j-I)_{lm}.
\]
Jensen for the squared modulus, then \(d_l+d_m\ge b_{il}+b_{jm}\), gives
\[
Q_D(H-D)\le\sum_{i\ne j}\sum_{l,m}
\frac{b_{il}b_{jm}}{b_{il}+b_{jm}}
|(V_i^*V_j-I)_{lm}|^2.
\]
For each ordered pair choose its own Procrustes minimizer \(W\) and use
\[
V_i^*V_j-I=(V_i-W)^*V_j+W^*(V_j-W),\qquad
\frac{bc}{b+c}|x+y|^2\le b|x|^2+c|y|^2.
\]
Summing the first term over \(m\) is bounded by \(\|(V_i-W)e_l\|^2\) by Bessel, since retained columns of \(V_j\) form an isometry. Summing the second over \(l\) is bounded by \(\|(V_j-W)e_m\|^2\). Each ordered pair contributes at most \(2e_{ij}\); both orientations contribute at most \(4e_{ij}\). Hence \(Q_D(H-D)\le4E\). The Bures estimate gives \(b(H,D)^2\le8E\), while \(V\le2E\); the exact decomposition proves \(n\le E+4E=5E\). If \(b_{il}+b_{jm}=0\), the numerator vanishes too and the term is omitted. Bessel, not square-unitarity of retained frames, is what is needed after zero columns are discarded.

## 4. Rectangular padding and one-sided hypotheses

For an \(m\times n\) family, pad to \(N=\max(m,n)\) and extend partial polar factors/right singular frames to unitaries. Left absolute values remain commuting block-diagonal positive matrices; zero singular values add only zero-weight columns. The argument uses isometries on retained columns and survives rectangular truncation. If instead all right absolute values commute, apply the result to adjoints. The hypothesis is genuinely one-sided, not simultaneous commutation of left and right densities.

## 5. Schatten density transfer

For \(a_i=\|A_i\|_p>0\), write \(A_i=a_iU_iR_i^{1/p}\), where \(R_i=|A_i/a_i|^p\) is a trace-one density, and put \(B_i=a_iU_iR_i\). Spectral powers preserve commutation of either original left or right densities, so the trace theorem applies to \(B_i\).

The density-linearization lemma gives
\[
N_p\le(\sqrt n+\sqrt{pD_p})^2,\qquad E\le2pD_p.
\]
I checked its inputs. Block row/column factorization of \(A_i+A_j\), Schatten Hölder and AM–GM give \(D_R+D_L\le2D_p\). For a unit Schatten-\(q\) normer \(QT^\eta\), \(\eta=1-1/p\), expansion in eigenbases of \(R_i,T\) and weighted AM–GM \(r^{1/p}t^\eta\le r/p+\eta t\) bounds each trace-pairing deficit by \(2p\) times its \(D_{p,ij}\) contribution. The matrix Jensen-gap estimate for \(X_i=R_i^{1/p}\), using joint convexity of trace-power Jensen divergences for \(1\le p\le2\), gives the first bound. Therefore
\[
\sqrt{N_p}\le\sqrt{5E}+\sqrt{pD_p}
\le(\sqrt{10}+1)\sqrt{pD_p},
\]
so \(N_p\le p(1+\sqrt{10})^2D_p\) for \(1<p\le2\). This is a restricted-class bound, not an unrestricted \(C_p\) estimate.

## 6. Quantitative noncommutation statement

For \(B_i=a_i\rho_iW_i\), trace duality gives
\[
n=\tfrac12\min_Q\sum_i
\|\sqrt{a_i}\sqrt{\rho_i}-Q\sqrt{a_i}W_i^*\sqrt{\rho_i}\|_F^2.
\]
Replacing \(\rho_i\) by a commuting comparison density \(\sigma_i\), with the same \(W_i\), changes both factors by the weighted Bures distance. The distance-to-common-unitary-orbit map is Lipschitz by the triangle inequality; the factor \(1/2\) yields the safe bounds
\[
|\sqrt n-\sqrt{n'}|\le\sqrt{2q},\qquad
|\sqrt E-\sqrt{E'}|\le\sqrt{2(m-1)q},\quad
q=\sum_i a_i b(\rho_i,\sigma_i)^2.
\]
For triples, \(n'\le5E'\) gives
\[
\sqrt n\le\sqrt{5E}+(2\sqrt5+\sqrt2)\sqrt q.
\]
Along a logarithmically divergent sequence, \(E\le2pD_p\) and density linearization imply \(E=o(n)\). Thus every commuting comparison on either side satisfies
\[
\liminf q/n\ge(2\sqrt5+\sqrt2)^{-2}.
\]
Adjoints give the right-density version. This is a quantitative obstruction to approximate one-sided commutation, not a solution of the unrestricted endpoint problem.

## 7. Numerical corroboration

[The fixed-seed audit](commuting-side-floating-audit-agent16.py) uses NumPy and is floating-point corroboration only. With seed 20261130 it checks 1,000 rank-deficient square/rectangular families (dimensions 2–7, family sizes 2–5), including zero singular values, for the exact decomposition and inequalities \(n\le5E\), \(V\le2E\), \(Q\le4E\), \(b^2\le2Q\). It also checks 500 arbitrary-versus-commuting comparison triples against both Lipschitz estimates and the robustness inequality. All assertions pass. No experiment is used as proof.

## 8. Scope and novelty

Audenaert–Kittaneh [Problem 7, arXiv:1201.5232](https://arxiv.org/abs/1201.5232) asks for the best \(C_p\) over unrestricted triples. Seokbin Lee's [November 2026 exposition, arXiv:2611.30356](https://arxiv.org/abs/2611.30356) records no finite trace-norm constant \(C_1\), finite constants for \(1<p<\infty\), and exact interior constants still open. The present theorem handles only families whose left or right absolute values commute; it does not solve the unrestricted problem and adds no original-problem solution count. A bounded search found no earlier statement of \(n\le5E\), but comprehensive novelty adjudication remains pending. This is one independent ACCEPT; a second independent review is required before treating the partial theorem as internally verified.
