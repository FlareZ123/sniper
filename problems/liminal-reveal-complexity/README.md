# Large-reveal liminal burning complexity

**Status:** analytic partial theorem; complete fixed-density classification at four-round deadline, and unrestricted half-density classification. Independent review and scoped priority pending. No verified original-solution count increment.

**Source:** Bonato, Marbach, Marcoux and Mishura, [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), [Discrete Mathematics 349 (2026) 115198](https://doi.org/10.1016/j.disc.2026.115198), Sections 5–6. Original open question: complexity of deciding c<=b_{f(N)}(G), particularly f(N) near N/log N and the super-power sublinear range. Cumulative, unburned-only reveals, propagation first, all previously revealed unburned vertices eligible.

## Strongest evidence

- [Four-round NP-completeness](im-results/fixed-deadline-clique-agent12.md): for any fixed epsilon,delta>0 and polynomially computable f with N^(1/2+epsilon)<=f(N)<=(1/2-delta)N eventually, deciding b_{f(N)}(G)>=4 is NP-complete, even on connected bipartite graphs. Includes ceil(N/log_2 N), super-power sublinear f, and every fixed rational density alpha<1/2. At alpha>=1/2 the four-round (indeed every fixed-deadline) decision is polynomial. [Weighted quotient regression](sims/fixed_deadline_clique_agent12.py): 420 cases and 16 prescribed-order parameter checks PASS.
- [Uniform clique padding and half-density order statistic](im-results/dense-reveal-complexity-agent12.md): if s>=k>=|V(G)|>=2 then b_k(G disjoint union K_s)=b(G)+1. Therefore coNP-hardness throughout polynomially accessible reveal/slack functions, including N/log N; source exact-size clique padding is prior art. The unrestricted N/log N decision is now both NP- and coNP-hard. For k>=ceil(N/2), b_k(G) is the k-th largest forced-first ordinary duration; long decision coNP-complete for all rational fixed densities alpha>=1/2 and accessible slack (ordinary alpha=1 prior art). [Minimax regression](sims/dense_reveal_agent12.py): 3,471 PASS.
- [Sharpened upper bound](im-results/fixed-deadline-clique-agent12.md#theorem-b-bounded-reveal-depth-parallel-oracle-upper-bound): q=ceil(N/k) bounds effective reveal depth. For bounded q the unrestricted long decision is in Theta_2^P=P^NP[O(log N)]. For q=O(log N), deterministic quasipolynomial time with O(log^2 N) NP oracle calls; query lengths may be quasipolynomial. General alternating polynomial time with O(q) alternations.

## Remaining obligations

Determine exact unrestricted complexity at N/log N and below half-density, or establish stronger hierarchy bounds. Independent review and scoped novelty checks pending. The source PDF screenshot could not be retrieved, but indexed journal text including the original open question was available. No complete answer to unrestricted Section 6 is claimed. Related [path bounds](../liminal-path-bounds/README.md), [consecutive gap](../liminal-consecutive-gap/README.md), [special graph recognition](../liminal-special-complexity/README.md).
