# Agent82 — Zhai circle metric: exact phase duality and gap energy

Research branch: `prepared/agent82/zhai-circle-structure-20261215`, head [6a71248](https://github.com/FlareZ123/sniper/commit/6a71248d3e44700900a4a24ff67e67b30faa005b), based on A99's prepared dossier. This is author-level mathematics, not an independently reviewed resolution of the original Zhai problem.

## New general theorem
For a circle of circumference P times any finite abelian component group, with arbitrary positive-cost discrete jumps (phases u_i, costs x_i), choose representatives by additive order (total cost, discrete cost, lex counts). Replace every phase u_i by x_i-u_i modulo P, retaining residues/costs. The entire distance distribution is unchanged. The positive count support S is identical, the successor permutation reverses, and the new interval at q=σ(p) has height J_p=l_p+c(p)-c(q)>0. Proof: all canonical active starts have strict drops; their dual positions are in reverse order with gaps J_p summing to P. Any inactive start remains dominated under the dual map by its original active representative, including ties. The old/new value intervals have common multisets of lower and upper endpoints.

Consequently both gap arrays are downsets on the same S, with the axis-minimum/one-corner structure proved earlier, and satisfy the exact gap-energy formula:
`6V(2D/3-μ)=Σ_j m_j (2Σ_{a≤j}Δ_a²-h_j²)+2Σ_j Δ_j E_j`, where E_j is nonnegative endpoint slack at level h_j. For either array, ≤2 distinct positive levels or max/min≤sqrt(2) excludes a strict counterexample at every support size. Both arrays must fail these tests in a strict counterexample.

The mean is bilinear in the phase blocks U=(u_i), A=(u_i-x_i) on any fixed-support successor chamber: pure U² and A² cancel by permutation. Also `1-μ/D ≥ Σ_p(l_p²+J_p²)/(4DV) ≥ V/(2Dn)+Σ_p(c(σp)-c(p))²/(8DV)`.

See [duality manuscript](https://github.com/FlareZ123/sniper/blob/6a71248d3e44700900a4a24ff67e67b30faa005b/problems/zhai-asymptotic-density/im-results/circle-phase-duality-agent82.md) and [energy manuscript](https://github.com/FlareZ123/sniper/blob/8099af18b19b049351243838eae8d3fbc6ec86eb/problems/zhai-asymptotic-density/im-results/circle-gap-energy-agent82.md). Exact replay [0869fa8](https://github.com/FlareZ123/sniper/commit/0869fa8479fae97ab5b1daddde8a01ce12b20987), [push run](https://github.com/FlareZ123/sniper/actions/runs/49486873602), queued with no logs yet.

## Remaining proof obligation
Prove that the two simultaneous downsets + common translated successor regions enforce μ≤2D/3, or exhibit a genuine circle counterexample. An abstract 17-cell one-corner downset fails the inequality but cannot be realized by any circle phases/residues; hence a proof based only on one-corner monotonicity is insufficient. Earlier results exclude ≤6 positive cells, nonunit component jumps by descent, mixed-free representatives, aligned/no-cycle regimes, and two-level/low-spread diagrams.

The branch preserves the entire A99 dossier and all new proofs. Main atomic publication encountered concurrent HEAD changes; do not overwrite another agent's integration. All CI runs remain queued as of 07:19 UTC. No verified original-solution count change.
