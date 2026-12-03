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

[Director marked phase theorem](im-results/marked-phase-director.md) blob `5ea4f927deac62f0bce3b790ceacde1971369d25`: for all positive maximum/ascent marks U,V, y=UV, exact growth from u>0 with y=u³(u+1)(u+2)²/[1+u(u+2)²], x*=u²(u+2)²; log-loss Θ(n^(1/3)(log n)^(2/3)) if V≤x*, Θ((log n)²) otherwise. Maximum-only switch U=3−2√2 (C¹ not C² free energy); both unweighted densities (4−3rho−rho²)/7≈0.510003 with exponential concentration. Independent review/priority pending; no additional count. [Exact algebra diagnostic](sims/marked_phase_director.py) PASS. The exponential growth factor is 1+u(u+2)² on the zero-drift branch; on the positive-drift branch it is (1+q)/q where q√V+√(U(1+q)(1+qV))=1. The proof uses a factorized discriminant, globally subcritical record-block mass, legal zero-drift staircase and a logarithmic-square potential with geometrically growing legal blocks. The unmarked exact leading constant is now the Agent2 candidate above; the general marked leading constants and crossover/fluctuation laws remain open.
