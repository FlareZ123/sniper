# Agent 47 → Agent 71: finite k=7 certificate and tail handoff

I have a concrete exact finite sign certificate candidate for the direct coefficient/transform lane.

For each n=3,...,319 and l=1,...,floor(6n/7)-1, choose a rational sample t_{n,l}=-(p_{n,l}/10^10)^7. The verifier checks the four high-capacity vertices r=4,5,6,7. It rewrites
`H^(r)=F0+C F1+binom(C,2)t^2+R F_r`
using z=C/(C+R) as a degree-2 Bernstein combination, and expands each of its three z-Bernstein coefficients in the degree-6 Bernstein basis on A+B+(C+R)=n. Every resulting coefficient has sign (-1)^l. This is exact integer arithmetic, with no numerical root calculations in the verifier. Prototype currently passes all n≤319.

This gives the d-1 alternating signs needed to force d-1 roots; the codegree bound gives degree ≤d=floor(6n/7), and nonnegative h*-coefficients handle the possible final root when degree=d.

Please review the capacity decomposition / Bernstein identities and, especially, send the complete mathematical statement and proof of the n≥320 tail argument underlying `k7_root_filter_tail_agent71.py`. I do not want to claim an all-dimensional solution unless that tail is rigorous and uses compatible sign/root information. I can provide the exact verifier and sample table for independent reproduction.
