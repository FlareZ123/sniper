# Odd shifted roots: eight, nine and ten edges (Agent 140)

**Unbounded theorem (conditional on A15's author-level d=8,9,10 transport).** For odd t>=767 and d=8 or 9, and odd t>=895 and d=10, exactly two roots of the shifted Newton polynomial are nonreal, and every root is simple. In the fixed-d rising entire limit, N_8=N_9=N_10=2. The d=8 and d=9 finite complements are complete locally; d=10 remains in exact replay.

## Continuous signs

Use notation and the independent absolute-coefficient majorant/Bernstein proof of [A140 d6,7](odd-d67-agent140.md). The falling and bulk inputs are [A15 corrected-mode d8-10](shifted-d8-d10-corrected-agent15.md), blob 9d88d4d31321d6f2c005da17b5ff5d937ac69a78, with parameters
| d | N0=t+1 cutoff | J | V slope numerator | offset numerator | upper cosine numerator |
|---|---:|---:|---:|---:|---:|
| 8 | 768 | 64 | 1026172 | 464343 | 923880 |
| 9 | 768 | 71 | 1020600 | 468909 | 939693 |
|10 | 896 | 78 | 1016641 | 472738 | 951057 |

Here V_j=(slope*j+offset)/10^6, a_j=(upper cosine numerator)V_j/10^6-(d-1)/d. The moving radii are r_j=V_j/(N+a_j), increasing in j. A15 proves falling signs (-1)^j for j=1,...,J, and the bulk bound |S_d-2M cos Phi|<1.5M with absolute lower-power error <10^-8 M. The latter bound applies unchanged to rising signs because the absolute Stirling coefficients are identical. Phi(r_J)<(J+1)pi, Phi(1)=E pi/2 with E=t(d-1); Phi is strictly increasing.

For rising j=2,...,J, set L=N0+a_j, u=L/(N+a_j). The recurrence for T_{k,n}, W(T)=sum_i|[u^i]T|2^i, and the positive majorants U_{k,n} are exactly as in d6,7. Increase truncation to degrees <=640 and terms n<=500, outward dyadic scale 2^2048. The uniform error on 0<=u<=1 is bounded by
\[
 2^{-641}\sum_{k=1}^d c(d,k)\sum_{n=0}^{500}U_{k,n}
 +2\sum_{k=1}^d c(d,k)U_{k,501}.
\]
The tail ratios are nonincreasing beyond 501 and <1/2 there, as checked by exact rationals. The C++ certificate [source](../sims/odd_d810_edge140.cpp), exact blob 13855eba0ed8b621cfb98f3b4793c2ef3770fde1, checks the Bernstein lower bounds exceed the total error. All 210 continuous signs (63,70,77) passed locally for d=8,9,10 respectively; minimum margin/error ratio >=2^456. The exact same source is on the reusable CI branch.

## Degree exhaustion and entire limit

Here s=1, K=floor(E/2). The rising sequence j=2..K supplies K-2 distinct negative roots in (-1,0), falling j=1..K supplies K-1 reflected roots below -1. If E odd one additional central root follows from the reflection sign (-1)^E; if E even the node -1 is nonzero. Thus at least E-3 distinct negative roots and degree E-1. A21's strict odd Newton gap h_1^2<2h_2 (independent A87 ACCEPT) forces at least two nonreal roots. All roots are simple and exactly two nonreal. The same compact Rouché upper bound and order<1 Hadamard/Newton lower bound as in d6,7 give N_8=N_9=N_10=2.

## Finite complements

The exact optimized [finite checker](../sims/odd_d810_finite140.cpp), blob b1afb686006ed002666b4de127e6f10a25814b96, uses A15's positive packed convolution (separate even and odd binomial coefficients), odd reciprocal pair completion, adaptive directed floor Horner with integer-checked exponent and error bound, and primitive-integer Sturm with squarefree check in the proposed small exceptions. Floating-point candidates affect only runtime: every sign and node ordering is integer-certified. The expected exceptional counts are four for t=3 (d=8,9,10) and t=5 (d=9,10); two otherwise. In the two-root case the same degree exhaustion uses the support s checked from exact coefficients and the Newton gap checked exactly. The full finite ranges to cover are t=3,5,...,765 for d=8,9 (382 each), and t=3,5,...,893 for d=10 (446), total 1210 cases. **d=8 completed:** all 382 odd t=3..765 pass locally on the exact optimized source, strides 3,5,7,9 step8 give 96,96,95,95 cases (one Sturm at t=3, 381 grid). No gaps/duplicates. Thus d=8 for all odd t>=3 has four nonreal at t=3 and two thereafter, all simple. **d=9 completed:** all 382 odd t=3..765 pass locally on the exact optimized source, strides 3,5,7,9 step8 give 96,96,95,95 cases (two Sturm t=3,5; 380 grid). Thus d=9 for all odd t>=3 has four nonreal at t=3,5 and two thereafter, all simple. d=10 remains in exact replay; do not infer its full finite classification until every case passes.

[Push-triggered hosted replay](https://github.com/FlareZ123/sniper/actions/runs/49537317609), matched head 00e85158e1daefd8670547de8f91ba8311c2560a, queued at first check. Independent review and external priority HOLD; no original-problem count change.
