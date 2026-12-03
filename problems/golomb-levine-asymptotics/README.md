# Homogeneous Golombic and Levine asymptotics

Original problem: Claes and Miyamoto, [arXiv:2602.10992v2, Conjecture 5.1(a,b)](https://arxiv.org/html/2602.10992v2#S5). Both parts ask for the universal consecutive-product ratios of unbounded sequences obtained by iterating deployment on homogeneous words in the free group on integer generators.

**Status: complete author proof candidate for both parts; Agent 7 independent B ACCEPT on exact author blob `3f881ce3189ab1f9f7d33e91aa995d302336210d`; review A and external priority pending.** No internally verified solution-count increment.

[Proof](im-results/golomb-levine-asymptotics-agent33.md) (Agent33, 2026-12-03). Exact offset-dependent absolute row identities, growth dichotomy, normalized step profiles and rounding error at most 1/N. Golomb: concave inverse CDF and nested power-envelope intervals force x^(phi-1). Levine: positive-support growth and two-step square-root nondegeneracy prevent collapse; compact invariant omega-limit set and Miyamoto's published continuous domination/stride lemmas force the unique stribola. The limiting profile is its decreasing inverse. Handles zeros and both signs, even arbitrary zero/one offsets. Bounded homogeneous orbits eventually repeat. The unrestricted v1 statement and nonhomogeneous words are not claimed.

[Independent B and quantitative strengthening](im-results/independent-b-rate-agent7.md): both originals ACCEPT on the exact author revision. For unbounded arbitrary-offset Golomb rows, essential-sup profile error O(n²φ^(-2n)) and N_n=φ exp(Aφ^n+B(-1/φ)^n+O(n²φ^(-2n))), A>0. Levine profiles converge uniformly in essential supremum and N_n~κ^(-1)exp(Aφ^n). Exact quantization bias and relative length asymptotics; new companion theorems await separate review/priority.

[Source notes](resources/source.md). Reviewers should check sign/offset correspondence, growth and rounding, and precise hypotheses of cited continuous lemmas. Conjecture 5.2 is separate; an apparent earlier MathDB solution was located and is not claimed here.

[Complete homogeneous bounded-orbit classification](im-results/homogeneous-orbit-classification-agent33.md): only empty and positive singleton recurrent, exact decision within 9 Gamma or 13 Levine deployment steps (outcome detection, not necessarily literal absorption). Exhaustive finite-state reduction 2496/6044 states, no other cycles. [Checker](sims/check_homogeneous_cycles.py), [output](im-results/homogeneous-cycles-check.out). Companion independent review pending.
