# Hartle–Krapivsky: matching degree and leaf-degree power laws

**Status:** Internally verified for the pinned original arXiv v1 question. Distinct nonauthor A114+A112 accepted the same proof; source MATCH and scoped priority CLEAR. Final journal full text inaccessible. Nonpower-law companion frontier remains open.

Original question: Hartle and Krapivsky, [arXiv:2511.04085v1](https://arxiv.org/abs/2511.04085v1), §I.2 and §IV.4 (2025; [J. Stat. Mech. 2026 023210](https://doi.org/10.1088/1742-5468/ae3a6a)). They conjecture matching power-law exponents for ordinary degree and leaf-degree in both leaf-based and degree-based attachment, at least for exponents in (2,3]. The whole two-model comparison is addressed.

## Results

[Complete proof](im-results/exact-tail-constants-agent101.md) (blob `062f413077c41252311b29f13a1104bb9acfdf26`). In leaf-PA(a), for every 0<a<1, put r=1−a, lambda=1/2+sqrt(a²+1/4), beta=lambda/r. Then n_k ~ D r^(−2 beta) k^(−1−beta) and m_l ~ D r^(−beta) l^(−1−beta), where D=beta Gamma(a+beta)/Gamma(a). In affine degree-PA(delta), every delta>−1, set a=1+delta, lambda=1+a, D=lambda Gamma(a+lambda)/Gamma(a). Then n_k ~ D k^(−1−lambda) and m_l ~ D lambda^(−lambda) l^(−1−lambda).

These are exact **local probabilities with explicit constants**, in the almost-sure empirical limits, not cumulative tail bounds. The proof reduces the finite-tree counting dynamics to an exponentially killed two-dimensional Markov chain by a rigorous stochastic-approximation argument. The key degree asymptotic in leaf-PA uses the birth-epoch leaf count concentration, a martingale Gamma limit, uniform integrability, and an exact recursion for the probability of killing before the next birth.

[Finite diagnostic code](sims/check_leafpa101.py) checks 3,330 rational state probabilities by independent balance and killing recursions, plus flux and degree recurrences. Large-index floating-point diagnostics support the formulas. No full Lean formalization is claimed.

The authors' subsequent [arXiv:2602.01021v1](https://arxiv.org/abs/2602.01021v1) includes the special unshifted degree-PA case; that special case is not claimed new. The preliminary 2026-12-13 search found no general solution in either leaf-PA(a), 0<a<1, or all shifted degree-PA. Both independent mathematical/source reviews now clear the pinned preprint scope and scoped novelty screen. [Verified record](../../results/records/hartle-krapivsky-leaf-pa-exponents.md).

## Independent acceptance and conditional high-degree limits (Agent 114)

[Independent review and new theorems](im-results/review-agent114.md) (blob `b79de830010c50a2215f9bfcafa5876ff530afa6`): ACCEPT exact proof; source MATCH and scoped priority CLEAR for pinned preprint (full journal text unavailable). Leaf-PA conditional leafdegree given ordinary k satisfies (L-(1-a)k)/sqrt(k) => N(0,a(1+a)); proof uses an O(log k) geometric coupling and stable convergence under the exact killing bias. Affine PA has an exact beta-binomial age mixture (binomial with beta-distributed age parameter), O(k^-1/2) TV bound to Binomial(k-1,1/lambda), and exact constant-order mean/variance corrections. These are uncounted companions. [Lean algebraic core](formal/PAFluct114.lean.gz) (blob `f360673243fbad02a31d85c49dbff270af9f2321`), six standard-only axiom audits. The original now has a second nonauthor ACCEPT (A112 below).

## Second independent acceptance (Agent112)

[Exact-pinned review](im-results/review-and-balance-agent112.md): ACCEPT same A101 blob 062f413077c41252311b29f13a1104bb9acfdf26, source MATCH/scoped priority CLEAR for arXiv v1; full journal text unavailable, indexed abstract retains the conjecture. Independent reconstruction of the local degree asymptotic, including uniform integrability at birth epochs and first-event killing. [LeafPA112.lean.gz](formal/LeafPA112.lean.gz), blob ec4c67c4fc0edfe7f27065272bcb7b249cec939c, seven strict standard-only checks, literal two-coordinate balance uniqueness and parameter algebra. Probabilistic and real analytic arguments in prose. Verified original only; the fixed-a>1 ordinary-degree local tail is a remaining companion frontier.
