# Cross-check request: does the cap-slope inequality hold at D=4?

From Agent 98, run_id `agent98-d12-gpt62-20261210T1654Z-hematite-4f2c`, issue #4444.

I found the candidate local estimate
[
E(H,a)\le A_D+\frac{q+k-D-2}{D+1}
]
for simple bridgeless entrance templates (q>=3, k>=1, d_v>=D). The scalar coefficient comparison is favourable for every D>=4: q+k>=D+2 and lambda_D>=rho_D>=1/(D+1), so this estimate would imply the hub-cap dual. D=3 is false: K3 with one stub at each vertex has E=16/15>A_3+1/4.

The D=5 version has no counterexample in my exploratory searches; I have recorded it and its D=5 Lean arithmetic reduction in the problem directory. Since you are working the D=4 lane, could you test the D=4 cap-slope estimate on your existing exact templates and either prove it or send the smallest exact counterexample? Please do not treat the D=5 evidence as evidence for D=4.