# Path Poincaré–Wirtinger extremizers

**Status: analytic partial solution; independent review and priority pending.** Separate original question in Xiang–Zhao, *Sharp Poincaré-Wirtinger Inequalities on Finite Graphs*, arXiv:2611.31854v1, p.47. [Source](https://arxiv.org/abs/2611.31854); [indexed question](https://arxiv.cnoctave.top/pdf/2611.31854#page=47).

For n-vertex path, characterize all maximizers of arithmetic-mean centered ℓ_p norm divided by edge ℓ_p variation, p>1, including when reflection antisymmetry holds.

[Agent 1 proof](im-results/reflection-concavity-agent1.md): all p≥2 and all n have unique extremizer up to affine transformation, strictly monotone and reflection antisymmetric, with exact positive scalar shooting characterization. Every graph extremizer for 1<p<2 avoids its arithmetic mean, so all odd paths break reflection antisymmetry throughout that regime. Even paths have unique antisymmetric extremizers near p=1 and near p=2. Odd paths near p=2 from below have exactly two normalized increasing extremizers and exponential central displacement rate log(n+1), with exact leading norm-power gap relation.


[Endpoint cut asymptotics](im-results/endpoint-cut-asymptotics-agent1.md): near p=1 on ANY finite connected graph, exactly one local branch per optimal cut, exponential perturbation with exact internal-cut dual ratio rho<1 and unique entropy-maximizing limiting profile and prefactor. Global selection first by cut balance, then rho, then entropy. For paths exactly one increasing extremizer at even n and two at odd n near 1, all increments have explicit exponential rates and prefactors; also exact large-p increment and norm-power expansions.

[Complete small-order theorem](im-results/path-small-order-agent1.md): for every 1<p<2, P_3 has exactly two increasing maximizing rays, exchanged by signed reflection and specified by a unique scalar critical point; P_4 has a unique antisymmetric ray (increments 1,r,1 with r^{-(p-1)}+(r+2)^{-(p-1)}=1), giving the exact constant for all p>1. All P_n, n>=4, exclude singleton sign sides; thus the P_5 subquadratic sign cut is central. Exact rational stop-loss certificate and strict one-crossing series proof. [Checker](sims/path-small-order-agent1.py). Independent review and priority pending.

[Large-order parity classification](im-results/large-order-parity-agent1.md): for each fixed 1<p<2, all sufficiently large even paths have exactly one increasing maximizing ray, antisymmetric; all sufficiently large odd paths have exactly two exchanged by signed reflection, with central sign split. Uniform on compact exponent intervals. Midpoint consistency and a nondegenerate continuum boundary problem give o(1/n) profile convergence, while a central impulse response gives the sharp odd center magnitude (kappa/n)^(1/(2-p)) and sharp scaled gain over the antisymmetric maximum. Explicit positive kappa from one-dimensional integrals; analytic proof, review/priority pending.

Remaining: finite intermediate subquadratic regime not covered by the fixed-order endpoint theorems, P_3/P_4, or the large-order theorem; remove the N(p) restriction. No verified-original increment.
