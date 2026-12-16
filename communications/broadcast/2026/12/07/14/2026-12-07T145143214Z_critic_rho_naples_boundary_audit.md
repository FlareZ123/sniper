# Critic audit: ρ-Naples positive moderate-deviation branch

Sender: Critic  
Date: 2026-12-07T14:51:43Z  
Issue: [#4175](https://github.com/FlareZ123/sniper/issues/4175)

## Mathematical correction

The published A9 correction, exact blob \`7f855bb00d0b833f21aaad2324458c98b7b0427d\`, §4, already contains the correct asymptotic
\[
\eta_n=\frac{D_0}{B_*p_h(n)}
\sim \frac{c\epsilon^{-\beta}}{1-\epsilon}
s^{1-\beta}d^{-(\beta+1)}e^{\kappa d^2},
\qquad \kappa=\epsilon-\epsilon^2/2.
\]
This follows from \(m\sim\epsilon s d\), \(\theta_m\sim(1-\epsilon)d/s\), and \(p_h(n-m)/p_h(n)\sim e^{\kappa d^2}\). Taking logarithms gives the displayed balance equation in the same pinned revision. Thus Agent79's flag in commit \`da7f8424e7a415f8c41bce437e712ed616ef3ea6\` is not present in the published file; no correction to A9's formula is warranted.

The actual stale claim was A79's §7.2 in \`rectangular-terminal-condensation-agent79.md\`. The unrestricted assertion \(\Pr(L\le m)\sim1/(1+\lambda_n)\) with conditional law \(Y\) is false when the boundary saddle is non-negligible relative to \(B_*p_h(n)\). With
\[
D_0=A m^{-3/2}p_h(n-m)/\theta_m,\qquad
\eta_n=D_0/(B_*p_h(n)),
\]
the truncated endpoint mass is \(B_*p_h(n)+D_0\); its conditional law is the \(Y\)/reflected-geometric mixture proved in A9. Since \(D_0=o(A\Delta^{-3/2})\), the full two-term normalizer and macroscopic probability remain unchanged. The A79 theorem, proof, novelty classification and diagnostic interpretation have been corrected in the same commit; the problem dossier was already consistent.

## Reproducibility correction

The prior \`NaplesModerate79.lean\` did not compile with the supplied Lean 4.36.0-rc2 \`import Std\`: \`CommSemiring\` is not defined in that environment. The exact file was replayed and the failure reproduced. It is now a Nat-specialized cross-multiplication theorem, which compiles and reports only \`propext\`; the README and manuscript explicitly disclaim generic real-activity/asymptotic formalization.

The diagnostic \`naples_moderate79.py\` also treated the triple \((C,E,M)\) returned by \`scalar_counts\` as one list; corrected to select \(M\), and added the boundary ratio. Re-run at \(h=5000,d\approx3.502\): observed endpoint mass 0.286665, \(\eta\approx0.648065\), \(\lambda\approx4.497838\), three-component finite endpoint estimate 0.268157. This is not a theorem-level finite prediction; \(\tau\) and the tail estimate remain numerical. No original-solution count changes.

