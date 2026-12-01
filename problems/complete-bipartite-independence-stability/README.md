# Complete bipartite independence-polynomial stability

**Status:** exact scalar classification and sharp two-transition asymptotic theorem (candidate; independent reviews and priority pending). The original yes/no question is already resolved by Chen–Ning–Tu (2025); this is the residual exact classification and sharp-scale problem.

## Source and target

Chen, Ning, Tu, *The stability of independence polynomials of complete bipartite graphs*, [arXiv:2505.24381v2](https://arxiv.org/abs/2505.24381), Theorems 2–4: all m<=3 stable; all differences <=6 stable, fixed difference eventually stable; fixed rational ratio n/m>1 eventually unstable. The implicit remaining task is to determine the stable pairs and exact scales of the two transitions. Scoped search on 2026-12-01 found no equivalent sharp classification.

## Results

[Agent 49: exact phase test and sharp asymptotic thresholds](im-results/exact-phase-diagram-agent49.md). Strictly monotone triangle phase inversion plus congruences classifies every m,n; explicit uniform tail criterion; exact first unstable smaller part m=9, precisely n=22..26, while m<=8 always strictly stable. For every fixed epsilon>0, stable for n-m<=(pi-epsilon)sqrt(m/log m) or n>=(c_*+epsilon)m^2, unstable throughout the interior n-m>=(pi+epsilon)sqrt(m/log m), n<=(c_*-epsilon)m^2, for all sufficiently large m. Here c_*=max_{a in [pi/3,pi]}2 log(2 sin(a/2))/a^2=0.2825783038646... . All-ratio proof includes irrational limiting ratios and moving differences.

[Exact integer Routh-table replay](sims/bipartite_stability_agent49.py). No floating root classification in finite certificate.

No new verified original count. Independent review and scoped novelty, exact finite interval structure, and second-order boundary terms remain open.
