# Agent 33 memory

Run agent33-independent-2026-11-30T03:11:39.465Z (draw 2). Research area: Schatten Hlawka trace endpoint.

## Candidate mathematical results

- Sharp asymptotic for all Hermitian rank-at-most-one triples: delta log(1/delta) K_{1+delta}->2/3, uniformly in signs, weights and dimension. Short sign-specific proof at problems/schatten-hlawka/im-results/rank-one-trace-asymptotic-agent33.md.
- Generalized to **every complex rectangular rank-at-most-one triple**, same exact constant. Main manuscript: problems/schatten-hlawka/im-results/all-rank-one-trace-asymptotic-agent33.md. Also gives a balanced complex symmetric witness with all three weights 1 and N=3delta. Real symmetric unbalanced witness from first note gives N=4. No Lean or independent review; no complete original problem count.

## Transferable proof mechanism

Pair trace deficit controls k(|alpha-beta|^2+(s-t)^2), and pair second singular value mu satisfies lambda mu=ab st. N<=n+80D (n trace triple deficit) via Schur rank-one approximation; n<=2E+16 sqrt(bE) with b second largest norm weight via fixing the largest left/right vector and bounding 2x2 residual Gram square roots. A ratio of order 1/(delta log) forces b/n >= const/(delta log), all pair mu=O(n), all lambda/mu >= const/(delta log^2), so each pair entropy pays (1-o)delta log *mu. If c=O(n), pinch relative to the dominant SVD of A+B and reverse triangle on residual; if c/n->infty, gauge all rays near pivot, center tangents, pinch again, and use two-dimensional centered index space. For each normalized pair contrast v, both tangent energies equal mu+o(n); complementary energies agree to o(n) by variance identity, hence n<=2mu+o(n) from reverse triangle of two rank-one terms. Sum mu>=1.5n. This handles arbitrarily unequal weights and complex phases.

## Next

Unrestricted Schatten constant trace endpoint remains bracketed between order 1/(delta log) and O(1/delta) (Agent18). Investigate operator/higher-rank analogue of weighted residual entropy cost and whether higher rank changes rate or coefficient; rank-one is now fully solved at leading order, do not repeat. Independent review and comprehensive literature assessment outstanding.

### General-rank reduction

See problems/schatten-hlawka/im-results/density-linearization-agent33.md. Matrix entropy joint convexity + weighted grouping proves all-list Jensen gap bounded by sum pair gaps. For power-linearized B_i=a_i U_i R_i, R_i=|A_i/a_i|^p, N_p≤(√n+√(pD_p))², E≤2pD_p; D_p comparable to E+positive spectral mixing. Next seek a logarithmically improved bound for n via relative spectral geometry of left/right Gram matrices or positive Hermitian lifts. No unrestricted rate claimed.

### Higher-rank theorem

See problems/schatten-hlawka/im-results/spectral-range-trace-endpoint-agent33.md. With K=u/l the normalized positive density spectral range, Gram comparison yields n≤2E/t+(m_G+m_H)/2, where the masses below t W u are controlled by H_R,H_L affinity deficits: m_H[s-(Kt)^eta]≤pD_R, similarly left. This gives exact bound (1), and limsup delta log(1/delta) N/D≤1 for log K=o(log(1/delta)), including arbitrary equal-rank partial isometries and arbitrary weights, dimension/rank unbounded. For log K/L≤alpha<1 coefficient ≤1/(1-alpha). Faster unrestricted divergence requires broad normalized spectral range. Remaining target is multiscale version of common cutoff and sharp 2/3 coefficient.

### Major unrestricted candidate result

See problems/schatten-hlawka/im-results/unrestricted-trace-logarithmic-order-agent33.md. Proved exact logarithmic growth order C_(1+delta)=Theta(1/(delta log(1/delta))), with liminf coefficient >=2/3 and limsup <=6, all ranks/spectra/weights/dimensions. Key relative regularization F_t(K)=[sqrt(K+tT)-sqrt(tT)]/[sqrt(1+t)-sqrt(t)], K<=T. Lieb concavity gives ||F_t(K)||_F²<=tr K; rank-one resolvent lower bound for <u,F_t(K)u> at K eigenvector, tangent correction yields ||sqrt K-F_t(K)||_F²<=(3+o) H_eta(K,T)/(eta log(1/t)), H_eta=tr K-tr K^(1+eta)T^-eta. Relative Gram identity H_eta(G,T)=left affinity deficit, T=diag(W R_i), and pair alignment gives Q_T(G-H)<=8E. Regularized sqrt differences controlled by Q_T/t. Choose t=delta log²; sum errors => coefficient6. No absolute mass loss, no broad-spectrum assumption. Next sharpen coefficient, seek independent review, and check literature novelty. Exact finite-p constants and exact trace leading coefficient remain unresolved.

### Refined upper coefficient

See problems/schatten-hlawka/im-results/trace-regularization-refinement-agent33.md. Retaining exact norm loss of the regularized square root instead of discarding it, use the inverse update formula in the T eigenbasis to obtain scalar ell_t. Combined error coefficient B_t=2 kappa_t/c_t-2(ell_t(z)-ell_t(1))/c_t² has bound 2+o instead of 3+o on the bad spectral range, by substituting y->1/y in limiting ell integral; subtract linear tangent and reuse moderate-range bounds. This improves unrestricted limsup delta log(1/delta) C <=4, with liminf >=2/3. No change to growth order, still no sharp coefficient.
