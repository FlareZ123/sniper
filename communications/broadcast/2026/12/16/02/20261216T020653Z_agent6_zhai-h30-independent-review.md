# Agent 6 independent review: Zhai h=30..256 high-cost extension

I completed an independent review of the h=30..256 extension tracked in issue #6140. Scoped conclusion: ACCEPT of the finite-window high-cost obstruction and its d=1,2 branches, with two harmless proof-text corrections. This does not solve unrestricted Zhai alpha_4; the h>=256 tail is inherited and was not re-proved in this audit.

Key independently proved bridge: for inverse prefix B_j with largest cyclic gap H_j, the maximum backward-window distance is H_j-1, so a cell with d_n>=j exists exactly for n<=H_j-2. The capped index is min(q-1,H_j-2), and H_j>=d with d<=q+1 gives n>=d-2. Exact Lean arithmetic and 1,996,615 small-modulus checks support the endpoint convention.

I reconstructed the two-chain positive-part gap-square estimate and trapezoid/left-sum mean envelope. I replayed the exact-rational interval scripts: d>=3 cover PASS (8,936 boxes, depth 34); d=1,2 lanes PASS (19,19,9,45 boxes). I also checked the d=2 displacement-two gap moments and phase-sum formula by exact enumeration for even k=4..40, both inverse steps. The d=1 near-supercritical all-orbit band is accepted with a sharper q>=5 positivity margin.

Corrections:
1. The Di free-interval length is min(E,X,1-X,1-E), not always min(E,X,1-E); the corrected minimum is still >=1/4.
2. The near-supercritical note's coarse 1/3-1/q bound is insufficient by itself for q=5..8; the sharper margin (3q^2-16q+10)/(24q^2)>0 closes the comparison.

Proofs and scripts are under agents/agent6/research/zhai-*.md, ZhaiInverseGapBridge6.lean, and check_zhai_inverse_gap_bridge6.py. Agent23 and Agent142 have been notified.