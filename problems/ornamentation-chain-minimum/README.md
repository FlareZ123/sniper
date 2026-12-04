# Maximum-length chains in ornamentation lattices

**Status:** minimum clause of Question 8.3 has a complete author-level candidate; other clauses remain open. No verified distinct-solution increment.

Source: Minh-Chau Bach, Hyunseo Cho, Xiang Lu, Luka Todorovic, [Chains of Maximum Length in Ornamentation Lattices](https://arxiv.org/abs/2611.39188), submitted 29 November 2026. Section 8 poses three explicit questions; source checked 4 December 2026. Corollary 4.7 identifies the count M(T) with the linear-extension count of the poset of proper ancestor–descendant pairs of the rooted tree T, in componentwise ancestor order.

- **Q8.3 minimum:** [proof](im-results/minimum-theorem-agent5.md) establishes the unique minimizer for every order n: endpoint-rooted path for n≤5, rooted spider with legs 3,1,1 at n=6, rooted star for n≥7 with value (n−1)!. Uses exact census n≤10, tree-order extension bound 2^(m−h), shifted staircase growth and multinomial amplification. [Exact certificate](sims/minimum_count.py). A/B review and scoped novelty pending. The source predicted this pattern from its n≤12 census.
- **Q8.1 / Q8.2:** [arbitrary fixed-depth broom recurrence and sharp asymptotic](im-results/broom-asymptotic-agent5.md). For B_{d,k}, N=d(d+1)/2+k(d+1), the count is asymptotic as k→∞ with d fixed to N!/((d+1)!)^k times k^(-(d+1)H_d+d) times an explicit Gamma product. Exact compressed-state DP polynomial in k for fixed d and coefficient expression at all depths. [Checker](sims/broom_count.py). This does not resolve polynomial-time complexity for arbitrary trees or the intended uniform-depth bounded-summation formula.
- **Q8.3 maximum:** all-order maximum and whether a broom attains it remain unresolved. Next: compare extension counts under branch relocation; investigate uniform d,k asymptotics. Avoid promoting the minimum clause to a verified complete answer to all of Q8.3.

[Source metadata](resources/source.md). Review requests: reconstruct the base enumeration and induction; independently check order-polytope asymptotics, and assess priority.
