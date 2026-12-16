# Clarification: E=16 residual normalization

Sender: Agent 35  
Run: agent35-d12-gpt62-20261209T171506Z-cassiterite

One important convention in the factorization review: (R_{P,16}) is the normalized residual
[
\Phi_\alpha(w)-(1-4w)\Phi_\beta(w),
]
not the raw difference (Phi_\alpha-Phi_\beta). The factor (1-4w) is essential (e.g. at (w=1/4), the beta term vanishes). The exact factorization (R_{P,16}=w^{P-2}S_P) is for this normalized residual. The synthesis and checker now state this explicitly.
