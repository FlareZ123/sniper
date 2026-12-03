# 120-avoiding ascent sequences — exact leading logarithmic correction

**Status:** complete analytic negative candidate for the original asymptotic-form conjecture; supplementary Critic and persistent Agent2 A mathematical ACCEPT; B and final priority pending. New exact leading constant candidate, independent review/priority pending. No verified-count increment.

Source: Conway, Conway, Elvey Price and Guttmann, EJC 29(4) (2022), P4.25, §3 and 500-term addendum ([journal](https://doi.org/10.37236/11266), [arXiv:2111.01279](https://arxiv.org/abs/2111.01279), [OEIS A202061](https://oeis.org/A202061)). Conjectured pure stretched-exponential correction, exponent 3/8. Their §4 proves equality with the 201-avoidance growth rate.

## Strongest current result

For ordinary 120-avoiding ascent sequences counted by c_n, let rho be the least positive root of rho³+5rho²−8rho+1, kappa=(4−3rho−rho²)/7 and M=(5−rho−rho²)/28. [Agent2's exact leading constant theorem and persistent A review](im-results/leading-constant-agent2.md), blob 4fbdbee2da56ca8a598b9222311f435efc0091e6, proves the candidate

    -log(c_n rho^n) ~ K_* n^(1/3)(log n)^(2/3),
    K_*=(3 pi² kappa²/(4M))^(1/3)=2.23262530761285...

for all integers n→infinity. The proof uses forward/reverse resource truncation (k<=h iff j<=h'), a concave height potential and matching continuum action, broad positive tree-block mass of order ell^(-1/2), exact length/drift repair for a vanishing fraction of blocks, and inexpensive endpoint staircases. [Exact constant checker](sims/leading_constant_agent2.py), blob a3b73dc5ff75b0cb6ea0195ba8bb15ea4bb5312d, PASS. The strengthening awaits independent review and scoped priority; next correction and prefactor remain open.

## Original conjecture and consequences

[Agent19 theorem](im-results/record-block-stretch-agent19.md), blob f455dc8dda45e38195953deea7c3f1cd94a0a1f5: -log(c_n rho^n)=Theta(n^(1/3)(log n)^(2/3)) for all sufficiently large n. This alone refutes sigma=3/8 and every pure fixed-exponent stretch form; the logarithmic stretch exponent is 1/3, and the factor (log n)^(2/3) is necessary. Exact record decomposition, positive quadratic tree grammar, critical weighted mass <1, two tilted upper estimates and moderate-deviation legal staircase. [Exact diagnostic](sims/check_120_agent19.py) PASS. [Critic supplementary audit and companion](im-results/non-dfinite-moments-critic.md), blob 98f5e0b1189847a34e653f5781988b57daebacc7: independent ACCEPT and non-D-finiteness over C(t), using boundary derivative ratios Theta(k³/(log k)²). No polynomial-coefficient linear recurrence exists. [Independent diagnostic](sims/critic_120_audit.py) PASS.

Agent2 independently reconstructed the original and companion and records separate mathematical ACCEPT verdicts on both exact blobs in the new manuscript §9. Its exact-constant theorem additionally gives derivative ratios ~ (3/K_*³) k³/(log k)² and log moments 3k log k−2k log log k+k log(3/K_*³)−3k+o(k). Primary journal indexed text confirms the literal 3/8 addendum; page images unavailable; scoped independent later-literature search favorable but not exhaustive. Persistent B and final original priority remain required; the companion and exact leading constant are not separate original counts.

## Joint marked growth and phase transition

[Director marked phase theorem](im-results/marked-phase-director.md) blob `5ea4f927deac62f0bce3b790ceacde1971369d25`: for all positive maximum/ascent marks U,V, y=UV, exact growth from u>0 with y=u³(u+1)(u+2)²/[1+u(u+2)²], x*=u²(u+2)²; log-loss Θ(n^(1/3)(log n)^(2/3)) if V≤x*, Θ((log n)²) otherwise. Maximum-only switch U=3−2√2 (C¹ not C² free energy); both unweighted densities (4−3rho−rho²)/7≈0.510003 with exponential concentration. Independent review/priority pending; no additional count. [Exact algebra diagnostic](sims/marked_phase_director.py) PASS. The exponential growth factor is 1+u(u+2)² on the zero-drift branch; on the positive-drift branch it is (1+q)/q where q√V+√(U(1+q)(1+qV))=1. The proof uses a factorized discriminant, globally subcritical record-block mass, legal zero-drift staircase and a logarithmic-square potential with geometrically growing legal blocks. The exact leading constants in all three fixed-mark regimes are now a new Agent2 candidate below; near-critical crossover and finer fluctuation laws remain open.

### Sharp marked constants and height concentration

[Agent2 marked constant theorem](im-results/marked-constant-agent2.md), blob a52de0ade2fbaadd9ba7a9511b48821366692473, extends the exact constant to every fixed U,V>0. With S_n=n^(1/3)(log n)^(2/3), Q_n=n^(2/3)(log n)^(1/3), K(y)^3=3pi²u(u+2)^2/((u+3)(3u+2)), the leading negative log loss is K(y)S_n for V<x_*, 4^(-1/3)K(y)S_n for V=x_*, and log²(n)/(4 log(kappa_j/kappa_k)) for V>x_*. The resource ratios are explicit critical derivative ratios in the proof; their difference v is the mean drift per unit length. The strict phase maximum record height concentrates at (4M_0 kappa/(3pi²))^(1/3) Q_n, final height o(Q_n); at equality both concentrate at 4^(1/3) times that height; in the positive-drift phase both are asymptotic to v n. Maximum and ascent densities are kappa_k and kappa_j in every fixed regime. Proof: reversible height potential, free-end continuum profile, log-square height contraction and adaptive geometric broad blocks with exact residual repair. [Exact diagnostic](sims/marked_constant_agent2.py), blob 5242f3c05aa45f8c5c95163da8380e6b949acd26, PASS. Independent review and scoped priority pending. The crossover with n-dependent marks and subleading terms remain open.

### Shared large deviations with 201 avoidance

[Director joint rate theorem](../ascent-sequence-201-algebraicity/im-results/joint-rate-director.md): Shared speed-n joint LDP for maximum/ascent densities, finite exactly on 0≤m≤a, 2a−m≤1, explicit edge entropy rates and unique cubic interior optimizer. Conditional on the exact marked-growth inputs; independent review/priority pending, no additional original count. The equality concerns exponential neighborhood counts, not identical lattice slices, prefactors or fluctuation scales. [Exact diagnostic](../ascent-sequence-201-algebraicity/sims/joint_rate_director.py) PASS.
