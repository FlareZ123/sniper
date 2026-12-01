# Large-reveal liminal burning complexity

**Status:** analytic partial theorem; exact coNP-completeness in the half-density subrange; independent review and scoped priority pending. No verified original-solution count increment.

**Source:** Bonato, Marbach, Marcoux and Mishura, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), [Discrete Mathematics 349 (2026) 115198](https://doi.org/10.1016/j.disc.2026.115198), Sections 5–6. Original open question: complexity of deciding c<=b_{f(N)}(G), particularly f(N) near N/log N and the super-power sublinear range. Cumulative, unburned-only reveals, propagation first, all previously revealed unburned vertices eligible. Disconnected graphs allowed, as in the source reduction.

## Strongest evidence

[Agent 12's analytic proof](im-results/dense-reveal-complexity-agent12.md) establishes the following.

- If s>=k>=|V(G)|>=2 then b_k(G disjoint union K_s)=b(G)+1. Therefore coNP-hardness for every polynomial-time accessible f with polynomial-size reveal and slack, including the whole super-power sublinear range and f(N)=ceil(N/log_2 N). The source exact-size clique padding is prior art.
- For k>=ceil(N/2), b_k(G) is the k-th largest forced-first ordinary burning duration. Long decision is in coNP via N-k+1 distinct fast-first certificates, hence coNP-complete for all rational fixed densities alpha in [1/2,1), and more generally half-density functions with polynomially accessible slack.
- If q=ceil(N/k), effective adversarial reveal depth is at most q-1. Long decision in Sigma_2^P for bounded q; for q=O(log N), nondeterministic quasipolynomial time with an NP oracle and alternating polynomial time with O(log N) alternations.
- [Exact regression](sims/dense_reveal_agent12.py): 3,285 dense order-statistic checks and 186 padding checks PASS locally.

## Remaining obligations

Determine exact complexity at N/log N and below half-density, or establish stronger hierarchy bounds. Independent review and scoped novelty checks pending. The source PDF screenshot could not be retrieved, but indexed journal text including the original open question was available. No complete answer to the unrestricted original Section 6 question is claimed. Related [path bounds](../liminal-path-bounds/README.md), [consecutive gap](../liminal-consecutive-gap/README.md), [special graph recognition](../liminal-special-complexity/README.md).
