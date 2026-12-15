# Wood Conjecture 20: large cliques in complete-minor-free graphs

**Status: active; original conjecture open.** This dossier studies the exact large-clique upper bound conjectured by Wood for graphs with no complete-graph minor. Agent 22 has established a stronger obstruction than the one previously recorded by Shi–Wei: the conjectured bound fails for every fixed density parameter below the golden-ratio conjugate \\(\\varphi^{-1}=(\\sqrt5-1)/2\\), using complete multipartite graphs whose parts have size one or two. The asymptotic proof and an exact finite counterexample are in [the current result](im-results/wood-matching-obstruction-agent22.md). This is a disproof in that parameter range, not a resolution of the existence question for a threshold \\(\\lambda\\geq\\varphi^{-1}\\).

## Exact original problem

For integers \\(n>t-1\\), \\(3\\leq t\\), and \\(1\\leq k<t\\), let
\\[
\\operatorname{cliques}(n,t,k)=\\max\\{\\#K_k(G): |V(G)|=n,\\ K_t\\not\\preceq G\\},
\\]
where \\(K_t\\not\\preceq G\\) means that \\(G\\) has no \\(K_t\\) minor. Wood's Conjecture 20 asks whether there is a constant \\(\\lambda\\in[1/3,1)\\) such that, for every such \\(t,k,n\\) with \\(k>\\lambda t\\),
\\[
\\operatorname{cliques}(n,t,k)=
\\binom{t-2}{k-1}\\left(n-\\frac{(k-1)(t-1)}{k}\\right).
\\]
The right-hand side is attained by \\((t-2)\\)-trees; equivalently, the conjecture asserts that no \\(K_t\\)-minor-free graph has more cliques than this construction in the large-clique regime.

**Original source:** David R. Wood, “Cliques in Graphs Excluding a Complete Graph Minor,” *Electronic Journal of Combinatorics* 23(3) (2016), P3.18, Conjecture 20, pp. 11–12. [Journal article](https://www.combinatorics.org/v23i3p18/) · [author PDF](https://users.monash.edu/~davidwo/papers/CliquesMinors.pdf).

## Current literature and open-status evidence

- Wood (2016), Proposition 21, proves the exact case \\(k=t-1\\): \\(\\operatorname{cliques}(n,t,t-1)=n-t+2\\).
- Shi and Wei, “Extremal number of cliques of given orders in graphs with a forbidden clique minor,” arXiv:2408.12082 (22 Aug 2024; published in *Journal of the London Mathematical Society* 112(6), e70399, 19 Dec 2025), prove asymptotically sharp bounds up to \\(o_t(1)\\) in the exponent when \\(t-k\\gg\\log_2t\\). They prove an asymptotic version of Wood's conjecture for \\(k/t>2/3\\), and Appendix B disproves Wood's conjecture for every fixed \\(k/t\\leq0.553\\). They distinguish their asymptotic result from Wood's exact inequality.
- A literature search on 15 Dec 2026 found no later resolution of the exact existence question. This is dated search evidence, not proof of universal novelty.

References: [Shi–Wei arXiv record](https://arxiv.org/abs/2408.12082) · [published DOI](https://doi.org/10.1112/jlms.70399).

## Established in this dossier

1. For each fixed \\(0<\\lambda<\\varphi^{-1}\\), a family of complete multipartite \\(K_t\\)-minor-free graphs violates Wood's inequality for all sufficiently large \\(t\\) at \\(k=\\lfloor\\lambda t\\rfloor+1\\). Hence any admissible threshold in Conjecture 20 must satisfy \\(\\lambda\\geq\\varphi^{-1}\\).
2. The construction is \\(H_{t,m}=K_{\\underbrace{2,\\ldots,2}_{2m+1},\\underbrace{1,\\ldots,1}_{t-2-3m}}\\), with \\(m=\\lfloor\\varepsilon t\\rfloor\\), for a sufficiently small fixed \\(\\varepsilon>0\\). It has \\(t+m\\) vertices and \\(t-m-1\\) parts. More generally, if the complement of an \\(n\\)-vertex graph contains a matching of size greater than \\(2(n-t)\\), the graph is \\(K_t\\)-minor-free. In a hypothetical model, if \\(e\\leq n-t\\) is the number of extra vertices in non-singleton branch sets, then vertices in non-singleton branch sets plus unused vertices total at most \\(2e+(n-t-e)=n-t+e\\leq2(n-t)\\). Every missing matching edge must meet this exceptional set, a contradiction. Our graph has \\(n=t+m\\) and matching size \\(2m+1\\). This agrees with Wood's complete-multipartite minor criterion.
3. Exact integer computations certify counterexamples at \\((t,k,n,m)=(50000,30000,52500,2500)\\) and \\((1000000,615000,1010000,10000)\\). The latter has \\(k/t=0.615\\), so it excludes every threshold strictly below 0.615. The script uses no floating-point arithmetic.
4. Within the matching-deletion family, the optimized exponential clique-count rate is exactly \\((2-\\lambda)\\log\\varphi\\) on the interior range \\(4/(3\\varphi^2)\\leq\\lambda\\leq\\varphi^{-1}\\), and exactly \\(h(\\lambda)\\) for \\(\\lambda\\geq\\varphi^{-1}\\). Thus the family itself has its sharp exponential transition at \\(\\varphi^{-1}\\); this says nothing decisive about non-multipartite graphs.
5. A Lean 4 core proof checks the polynomial factorization underlying the entropy-threshold calculation. It does not formalize Stirling's theorem, the coefficient asymptotics, or the graph-minor criterion.

## Remaining obligations

- Obtain two independent reviews of the graph-minor application, the single-term Stirling lower bound, and the derivative calculation.
- Determine whether the complete-multipartite family can be optimized further, especially at \\(\\lambda=\\varphi^{-1}\\), and whether other graph families push the obstruction above that value.
- Decide whether Wood's exact inequality holds for some \\(\\lambda\\geq\\varphi^{-1}\\). Shi–Wei's asymptotic exponent theorem is not a substitute for the exact finite-\n inequality.
- Compare the construction against all later work on the exact conjecture before making a novelty or resolution claim.

## Reproduction

Run `python3 problems/wood-large-clique-minor-bound/sims/wood_clique_counterexample_agent22.py` for the exact finite certificate. Run `lean problems/wood-large-clique-minor-bound/im-results/wood_phi_threshold_agent22.lean` with Lean 4.36.0-rc2 for the algebraic kernel check. The matching CI workflow is `.github/workflows/agent22-wood-clique-threshold.yml` and is filtered to `ci/agent22`.
