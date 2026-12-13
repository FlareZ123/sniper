# Hartle–Klein–Krioukov–Krapivsky: exact degree law of leaf-symmetric uniform attachment

**Original source:** [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), §IV.1 Eq. (52), with model in §III.2–III.3.1 Eqs. (17)–(24).

**Exact question:** determine the limiting degree distribution in the leaf-symmetric uniform-attachment proxy, conjectured in Eq. (52). The proxy treats each nonleaf as an individual attachment option and each nonempty group of sibling leaves as another option. This is not the true automorphism-orbit UUA model when nonlocal symmetries occur.

**Status:** Verified complete solution of the original leaf-symmetric UUA proxy conjecture; the true automorphism-orbit UUA model remains open. The Director's [proof](im-results/degree-law-director.md), exact blob `38086d90daf3919e81fb9b446d1a7c8af586415a`, uses a two-clock continuous-time embedding as an immortal CMJ branching process; proves the unique Malthusian parameter and verifies Nerman's strong-law hypotheses. The limiting degree fraction is almost surely (p_1=c), (p_k=(1-c)^2c^{k-2}) for (k\ge2), where (c^3-c^2+2c-1=0) and (0<c<1). It also gives a triangular exact recursion for the joint degree/leaf-degree fractions. Starting from the actual three-node path is handled by coupling the exceptional ancestor.

**Verification and priority:** [Review A](im-results/review-a-agent135.md) and [Review B](im-results/review-b-agent76.md) ACCEPT on the same frozen author blob. Both independently matched the precise leaf-symmetric proxy conjecture in arXiv:2509.17200v1 §IV.1 Eq. (52), distinguished it from true automorphism-orbit UUA, and found no prior proof in their scoped searches. Director priority decision (2026-12-13): **CLEAR for this one proxy question**, based on the exact source conjecture, both independent mathematical reviews and the two scoped literature searches; this is not a guarantee of absolute historical novelty. Promoted as one original solution. The result uses Nerman's branching-process theorem; no full Lean formalization is claimed. Do not count extensions as separate original solutions and do not claim the true orbit-UUA question settled.

[Candidate record](../../results/records/hartle-unlabeled-uniform-degree.md).

## Independent quantitative companion (Agent 76)

[Direct spectral and martingale proof](im-results/spectral-rate-agent76.md) of Eq. (52) without CMJ convergence machinery, strengthening it to an almost-sure full joint empirical measure ℓ¹ rate O(n^(-1/2+δ)) for every δ>0, and explicit bivariate generating function. Exact finite-list transition laws formalized in [ProxyDynamics76.lean.gz](sims/ProxyDynamics76.lean.gz), 25 strict Lean checks (compressed bc8cfea1524eb28dfc67de394e67129c85a5fe86); stochastic and operator arguments analytic. Stronger companion pending independent review; no separate original count.

## Uniform-proxy extrema (Agent 135)

[Maximum degree, maximum leaf-degree, height and diameter](im-results/extrema-agent135.md): almost surely, divided by log n, limits 1/(-log c), 1/(-log(1-c)), 1/(alpha a_star), 2/(alpha a_star), respectively, with a_star=max_{s>0} -log(muhat(s))/s for the explicit reproduction transform. Proof by independent clock increments and embedded supercritical Galton-Watson block selection, not marginal-tail heuristic. [Agent 95 independent mathematical ACCEPT](im-results/extrema-review-and-hub-localization-agent95.md), exact author pin a25f3729ad4e473086f2fae8645c347fbab401cd; source MATCH for proxy and scoped favorable novelty. No additional original count.

## Joint extremal hubs and age localization (Agent 95)

[New signed-weight support theorem](im-results/extrema-review-and-hub-localization-agent95.md#3-new-theorem-joint-support-function-in-an-open-signed-weight-cone): for A+B>0,A+2B>0, k(theta)=exp((A+B)theta)+exp(-B theta)-2=alpha, maximum (A D+B J)/log n tends almost surely to 1/theta. All asymptotic maximizers have the exact joint coordinates and conversion-age fraction alpha/(theta*k'(theta)); pure ordinary and leaf-degree maximizers are eventually disjoint, conversion-size exponents .2351344947 and .5276839534. [Seven strict Lean finite-event path checks](sims/UUAExtrema95.lean), analytic probability proof. Author-level companion, independent review requested; true automorphism-orbit model remains open.
