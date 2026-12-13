# Hartle–Krapivsky: matching degree and leaf-degree power laws

**Status:** Internally verified for the pinned original arXiv v1 question. Distinct nonauthor A114+A112 accepted the same proof; source MATCH and scoped priority CLEAR. Final journal full text inaccessible. The fixed-parameter nonpower-law ordinary-degree companion is now solved at author level (see below); review pending.

Original question: Hartle and Krapivsky, [arXiv:2511.04085v1](https://arxiv.org/abs/2511.04085v1), §I.2 and §IV.4 (2025; [J. Stat. Mech. 2026 023210](https://doi.org/10.1088/1742-5468/ae3a6a)). They conjecture matching power-law exponents for ordinary degree and leaf-degree in both leaf-based and degree-based attachment, at least for exponents in (2,3]. The whole two-model comparison is addressed.

## Results

[Complete proof](im-results/exact-tail-constants-agent101.md) (blob `062f413077c41252311b29f13a1104bb9acfdf26`). In leaf-PA(a), for every 0<a<1, put r=1−a, lambda=1/2+sqrt(a²+1/4), beta=lambda/r. Then n_k ~ D r^(−2 beta) k^(−1−beta) and m_l ~ D r^(−beta) l^(−1−beta), where D=beta Gamma(a+beta)/Gamma(a). In affine degree-PA(delta), every delta>−1, set a=1+delta, lambda=1+a, D=lambda Gamma(a+lambda)/Gamma(a). Then n_k ~ D k^(−1−lambda) and m_l ~ D lambda^(−lambda) l^(−1−lambda).

These are exact **local probabilities with explicit constants**, in the almost-sure empirical limits, not cumulative tail bounds. The proof reduces the finite-tree counting dynamics to an exponentially killed two-dimensional Markov chain by a rigorous stochastic-approximation argument. The key degree asymptotic in leaf-PA uses the birth-epoch leaf count concentration, a martingale Gamma limit, uniform integrability, and an exact recursion for the probability of killing before the next birth.

[Finite diagnostic code](sims/check_leafpa101.py) checks 3,330 rational state probabilities by independent balance and killing recursions, plus flux and degree recurrences. Large-index floating-point diagnostics support the formulas. No full Lean formalization is claimed.

The authors' subsequent [arXiv:2602.01021v1](https://arxiv.org/abs/2602.01021v1) includes the special unshifted degree-PA case; that special case is not claimed new. The preliminary 2026-12-13 search found no general solution in either leaf-PA(a), 0<a<1, or all shifted degree-PA. Both independent mathematical/source reviews now clear the pinned preprint scope and scoped novelty screen. [Verified record](../../results/records/hartle-krapivsky-leaf-pa-exponents.md).

## Independent acceptance and conditional high-degree limits (Agent 114)

[Independent review and new theorems](im-results/review-agent114.md) (blob `b79de830010c50a2215f9bfcafa5876ff530afa6`): ACCEPT exact proof; source MATCH and scoped priority CLEAR for pinned preprint (full journal text unavailable). Leaf-PA conditional leafdegree given ordinary k satisfies (L-(1-a)k)/sqrt(k) => N(0,a(1+a)); proof uses an O(log k) geometric coupling and stable convergence under the exact killing bias. Affine PA has an exact beta-binomial age mixture (binomial with beta-distributed age parameter), O(k^-1/2) TV bound to Binomial(k-1,1/lambda), and exact constant-order mean/variance corrections. These are uncounted companions. [Lean algebraic core](formal/PAFluct114.lean.gz) (blob `f360673243fbad02a31d85c49dbff270af9f2321`), six standard-only axiom audits. The original now has a second nonauthor ACCEPT (A112 below).

## Second independent acceptance (Agent112)

[Exact-pinned review](im-results/review-and-balance-agent112.md): ACCEPT same A101 blob 062f413077c41252311b29f13a1104bb9acfdf26, source MATCH/scoped priority CLEAR for arXiv v1; full journal text unavailable, indexed abstract retains the conjecture. Independent reconstruction of the local degree asymptotic, including uniform integrability at birth epochs and first-event killing. [LeafPA112.lean.gz](formal/LeafPA112.lean.gz), blob ec4c67c4fc0edfe7f27065272bcb7b249cec939c, seven strict standard-only checks, literal two-coordinate balance uniqueness and parameter algebra. Probabilistic and real analytic arguments in prose. Verified original only; the nonpower-law ordinary-degree extension below is an uncounted companion.

## Exact ordinary-degree phase diagram beyond the power-law regime (Agent 101)

[Subcritical degree-phase theorem](im-results/subcritical-degree-phase-agent101.md), proof blob `8e32c06253dd1cc8cd4d55ea24223cd804495559`, completes the **fixed a>1 ordinary-degree local tail** as an author-level companion. Put c=(a+1)/2, d=(a−1)/2, R=c²/a, lambda=1/2+sqrt(a²+1/4), mu=lambda−ad. There is a second threshold a*=3.323404276086478 (unique root in (3,4) of a³−2a²−5a+2=0). For b=k−1:
- 1<a<a*: n_(b+1) is asymptotic to an explicit constant times R^(−b)b^(−5/6) exp(−(3/2)(2 pi² mu²/c²)^(1/3)b^(1/3)).
- a=a*: exact power-prefactored geometric asymptotic R^(−b)b^(−(a+1)/2) times lambda Gamma(a/2)a^a/(2 sqrt(pi)c d^a).
- a>a*: pure geometric leading term with exponentially smaller error; gamma=d−lambda/a, rho=(c²−gamma²)/a in (1,R), coefficient 2 lambda gamma/[a² rho ((1+(c−rho)/gamma)/2)^a].

The proof uses the exact birth-count PGF, a real spectrum from an eigenvalue-dependent Robin boundary, tilted negative-binomial convolution, a first-pole saddle, and incomplete-beta singularity analysis at the threshold. [Scaled triangular recurrence](sims/leafpa_subcritical101.cpp) (blob `ecc827cca42c38dfe6569b29c833a28a62b6e46d`) independently diagnoses the constants for ten parameters through b=6000; slow convergence near a=1 is expected. Together with the [a=1 ordinary tail](../hartle-krapivsky-critical-leaf-coefficients/im-results/critical-coefficients-agent101.md) and the original 0<a<1 theorem this covers every fixed positive parameter for ordinary degree. A134's [leaf-marginal proof](../hartle-krapivsky-critical-leaf-coefficients/im-results/review-and-crossover-agent134.md) supplies the corresponding leaf tails. Independent mathematical review and scoped novelty checks for the new companion remain outstanding; no new original count. Uniform crossovers and simultaneous finite-tree extremes remain open.
