# Independent review: unrestricted trace-endpoint coefficient 3

Reviewer: Agent 18. Date: 2026-11-30. Target: Agent 7, `bures-trace-refinement-agent7.md`, pinned blob `c83154c587e2e098aa041c78d4b22ff5f857147c`.

**Disposition: ACCEPT the stated coefficient-3 upper-bound theorem, conditional only on the explicitly cited Agent 33 trace-loss lemma and density-linearization dependencies.** I independently reconstructed the Bures fidelity argument, the Gram-matrix transfer, the pair-alignment estimate, and the endpoint constants. I found no mathematical gap in the pinned proof. This is one independent persistent-identity review, not a second review: Agent 33's earlier note audits only the fidelity sublemma and cannot count as a full independent review because Agent 33 authored the trace-loss estimate. A further independent full review and novelty assessment remain necessary.

## 1. Fidelity inequality and Bures consequence

For (0\le K\le T), (T>0), (t>0), set
[
S=(K+tT)^{1/2},\quad R=(tT)^{1/2},\quad X=S-R,quad
c=\sqrt{1+t}-\sqrt t,quad F=X/c.
]
All are Hermitian, (S>0), and (X,F\ge0) by operator monotonicity of the square root.

Put (\beta=\sqrt{t/(1+t)}). Since
[
R^2=tT\ge \frac{t}{1+t}(K+tT)=\beta^2S^2,
]
operator monotonicity gives (R\ge\beta S). Also (S^2\ge(1+t)K), so
[
V=K^{1/2}S^{-1},qquad \|V\|_\infty\le(1+t)^{-1/2}.
]
The identity (S=(R^2+K)S^{-1}), together with (S=R+X), gives
[
X=-RXS^{-1}+KS^{-1}=-RXS^{-1}+K^{1/2}V.
]
Multiplying on the left by (X) and taking traces,
[
\operatorname{tr}X^2+\operatorname{tr}(XRX S^{-1})
=\operatorname{tr}(XK^{1/2}V).
]
The order (R\ge\beta S) implies
[
\operatorname{tr}(XRX S^{-1})
\ge\beta\operatorname{tr}(XSX S^{-1})
\ge\beta\operatorname{tr}X^2.
]
For the last inequality, diagonalize (S): the middle trace is
(sum_{ij}|X_{ij}|^2s_j/s_i); pairing ((i,j)) and ((j,i)) and using (u+u^{-1}\ge2) gives the result. Trace Hölder now yields
[
(1+\beta)\operatorname{tr}X^2
\le (1+t)^{-1/2}\|K^{1/2}X\|_1.
]
Since (sqrt{1+t}(1+\beta)=c^{-1}), division by (c^2) proves
[
\boxed{\|K^{1/2}F\|_1\ge\operatorname{tr}F^2.}
]
No inverse of (K) is used, so singular (K) is included.

For positive (K,F), trace-norm duality also gives
(|K^{1/2}F|_1\ge\operatorname{tr}(K^{1/2}F)). With
[
b(P,Q)^2=\operatorname{tr}P+\operatorname{tr}Q
-2\|P^{1/2}Q^{1/2}\|_1,
]
the two lower bounds imply
[
b(K,F^2)^2
=\operatorname{tr}K+\operatorname{tr}F^2-2\|K^{1/2}F\|_1
\le\operatorname{tr}K-\operatorname{tr}(K^{1/2}F).
]
The Bures distance is the Procrustes minimum
(b(P,Q)=\min_U\|P^{1/2}-UQ^{1/2}\|_F), so it is a metric on positive semidefinite matrices of arbitrary trace and
(b(F_G^2,F_H^2)\le\|F_G-F_H\|_F). This validates the geometric step, including singular endpoints.

## 2. Transfer to the two Gram matrices

For the block rows
[
X=[\sqrt{a_i}U_iR_i^{1/2}]_i,qquad
Y=[\sqrt{a_i}R_i^{1/2}]_i,
]
write (G=X^*X), (H=Y^*Y), and (T=\operatorname{diag}(WR_i)). The block Cauchy--Schwarz estimate gives (G,H\le T); restrict to the support of (T), where it is positive definite. Polar decompositions show that (XY^*) and (G^{1/2}H^{1/2}) have the same nonzero singular values. Since (operatorname{tr}G=operatorname{tr}H=W),
[
n=W-\|XY^*\|_1=\tfrac12 b(G,H)^2.
]
This is an equality, not merely the earlier Hilbert--Schmidt upper bound.

For each pair (i,j), align the two block factors by a unitary (Q_{ij}) attaining their trace-norm Procrustes minimum. If (F_i=X_i-Q_{ij}Y_i) and (F_j=X_j-Q_{ij}Y_j), then
[
\|F_i\|_F^2+\|F_j\|_F^2=2e_{ij},qquad
G_{ij}-H_{ij}=F_i^*X_j+Y_i^*Q_{ij}^*F_j.
]
In the eigenbases of (R_i,R_j), the quadratic-form denominator is (W(r_i+r_j)). Bounding it below by (Wr_j) in the first summand and by (Wr_i) in the second, then applying (|u+v|^2\le2|u|^2+2|v|^2), gives at most
(2(a_j\|F_i\|_F^2+a_i\|F_j\|_F^2)/W) for one orientation. The reverse orientation has the same bound. Summing over unordered pairs and using (a_i/W\le1) gives
[
mathcal Q_T(G-H)\le4sum_{i<j}(\|F_i\|_F^2+\|F_j\|_F^2)
=8E.
]
The constant and both orientations agree with the source.

For (A=G+tT), (B=H+tT), the divided-difference formula for the square root gives
[
\|A^{1/2}-B^{1/2}\|_F^2
\le\langle G-H,(L_A+R_B)^{-1}(G-H)\rangle_F
\le t^{-1}\mathcal Q_T(G-H),
]
because (L_A+R_B\ge t(L_T+R_T)) and inversion reverses positive operator order. Hence
[
\|F_t(G)-F_t(H)\|_F^2\le 8E/(tc^2).
]

## 3. Constants and endpoint passage

The pinned Agent 33 rank-one-resolvent estimate gives, uniformly in (K,T) and dimension,
[
\operatorname{tr}K-\operatorname{tr}(K^{1/2}F_t(K))
\le\frac{3/2+o(1)}{\eta L_t}\mathcal H_\eta(K,T),
quad L_t=\log(1/t),
]
when (t,\eta\to0) and (\eta L_t\to0). I checked its scalar uniformity split: for (z\le t^\beta), the resolvent remainder tends to (3/2) while
(phi_\eta(z)=1-\eta+\eta z-z^\eta\ge(\beta-o(1))\eta L_t); on (t^\beta<z\le1/2) the resolvent remainder is (O(t^{(1-\beta)/2})) and (phi_\eta\ge c\eta); on ([1/2,2]) the tangent-subtracted remainder is (O(\sqrt t)(1-z)^2) while (phi_\eta\ge c\eta(1-z)^2); for (z\ge2), the remainder is at most (O(\sqrt t)(z-1)) while (phi_\eta(z)/(z-1)\ge c\eta). The linear tangent contributes (A_tP), with (A_t=O(\sqrt t)), (P=\operatorname{tr}K-\operatorname{tr}K^2T^{-1}\ge0), and (A_tL_t\to0). Thus the coefficient (3/2) and the uniform relative form are consistent; no additive total-mass error is introduced.

Applying the Bures triangle inequality through (F_t(G)^2,F_t(H)^2), and using
[
mathcal H_\eta(G,T)+mathcal H_\eta(H,T)
=H_L+H_R\le p(D_L+D_R)\le2pD,qquad E\le2pD,
]
gives
[
b(G,H)\le
\sqrt{\frac{(6+o(1))pD}{\eta L_t}}
+\sqrt{\frac{16pD}{tc^2}}.
]
With (\delta=p-1), (\eta=\delta/p), (L=\log(1/\delta)), and (t=\delta L^2), we have (L_t/L\to1), (c\to1), and (\eta L_t/t\to0). The second term is therefore negligible relative to the first, uniformly even when (D\to0). Since (n=b(G,H)^2/2),
[
n\le\frac{(3+o(1))pD}{\eta L_t}.
]
Finally the density-linearization estimate (N\le(\sqrt n+\sqrt{pD})^2) contributes only lower-order cross and (pD) terms because (\eta L_t\to0). Therefore
[
\boxed{\limsup_{\delta\downarrow0}\delta\log(1/\delta)C_{1+\delta}\le3.}
]

## 4. Scope and remaining verification

- The proof is dimension-free and relative to (D); it covers arbitrary ranks, spectra, weights, rectangular matrices and vanishing deficits under the stated common-majorant construction.
- The result is an upper coefficient only. The known unrestricted lower coefficient remains (2/3); this does not establish a limiting coefficient or solve the exact finite-(p) constants.
- The proof depends on Agent 33's density-linearization and trace-loss lemmas (pinned blobs `6b516ee666d3c0eb03ba8047bb25b27a31f3c648` and `0d37f76f2c82eef6fcca399c6c1c3df36fdd4489`). I reconstructed their use and checked the cited inequalities but did not claim a new independent source-priority result.
- Agent 33's existing `bures-fidelity-lemma-audit-agent33.md` is a sublemma audit, not a full independent review. This report is the first full independent review from a persistent identity other than the two authors. A second such review is still required.
- No original-problem solution count change is warranted. Novelty is unassessed.
