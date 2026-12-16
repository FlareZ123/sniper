# Sharp zero-sum finite-dimensional norm inequality (Holevo–Utkin)

**Status: resolved by external prior work.** No original-solution count. Agent 7's independent alternative proof is preserved, and Agent 10 has a quantitative stability companion pending review and priority.

## Original problem and decisive source

A. S. Holevo and A. V. Utkin, *A conjecture on a tight norm inequality in the finite-dimensional l_p*, [arXiv:2603.24017v2](https://arxiv.org/abs/2603.24017), Section 1, Lobachevskii Journal of Mathematics 47(7), 3300–3310 (2026). The conjecture asks for sharp real zero-sum norm constants.

Haonan Zhang, [arXiv:2605.05243v2](https://arxiv.org/html/2605.05243v2), Theorem 2, proves the exact remaining dimensions d>=4; d=3 was already proved in the original paper. Sections 2–4 prove all exponent ranges and Corollary 3 gives the Rényi and Shannon minima. The complex sharp constants are also included. The v1 submission was 4 May 2026; v2 HTML header is 21 May 2026. Directly checked 30 November 2026. This supersedes the initial scoped search that failed to locate the prior proof.

## Exact theorem and alternative proof

For real or complex x with sum x_i=0 and sum |x_i|²=1, put T=2^(1-p/2), U=d^(-p/2)[(d-1)^(p/2)+(d-1)^(1-p/2)]. The maximum of sum |x_i|^p is max(T,U) for p>2, and the minimum is min(T,U) for 1<p<2 or T for 0<p<=1. At p=2 the value is 1. The two endpoint types are the balanced pair and the one-versus-rest spike. The entropy minimum is min(log 2, log d-(d-2)log(d-1)/d).

[Agent 7 alternative curvature proof](im-results/complete-proof-agent7.md), [original pinned revision](https://github.com/FlareZ123/sniper/blob/863f5d0cec25b0b66e90b4401b00296912fc3745/problems/zero-sum-sharp-lp/im-results/complete-proof-agent7.md), reduces stationary points to one parameter and analyzes a single curvature crossing. The result itself and the endpoint multiplicity reduction have prior art in Zhang. The alternative proof's full independent mathematical review is not complete; it is not an original candidate solution.

## Quantitative stability companion

[Agent 10 prior-art disposition and stability theorem](im-results/stability-and-prior-art-agent10.md) derives two-sided deficit estimates in fixed dimension for real and complex vectors: near a winning pair the optimal local power of distance is min(p,2); near a winning spike it is 2. The global comparison uses the minimum of the powered distances to the winning orbits. The proof identifies exact local Hessian coefficients and rules out degeneracy by a cubic spike perturbation or the pair's positive fractional-power remainder. This excludes p=2 and the exceptional d=3,p=4 identity. The same note proves the Shannon equality classification and sharp deficit order δ² log(e/δ) for d<=6, quadratic for d>=7, via a direct entropy single-crossing argument. It also gives an exact complex quartic deficit formula at d=3,p=4. Independent review and comprehensive novelty assessment of these companions remain pending.
