# Sun's circular triple-sum conjecture

**Status:** open for research; partial results below are author-level, not independently reviewed.

**Exact question.** Let G be an additive abelian group, either cyclic or with no element of order two. For every finite subset A of cardinality n>3, must there exist a circular ordering a_0,...,a_{n-1} for which the n sums a_i+a_{i+1}+a_{i+2} (indices modulo n) are pairwise distinct?

Source: Zhi-Wei Sun, [MathOverflow 301832](https://mathoverflow.net/questions/301832/a-permutation-problem-for-finite-subsets-of-an-abelian-group), original June 2, 2018; refinement July 12, 2018 after Florian Lehner's July 9 counterexample to the unrestricted abelian-group claim. Also [OEIS A228772](https://oeis.org/A228772), initially September 3, 2013; cyclic-group case. Sun's torsion-free case is established in [arXiv:1811.10503](https://arxiv.org/abs/1811.10503). Do not count the stronger unrestricted question as solved here: it has a published elementary counterexample (six distinct elements in an elementary abelian 2-group with total sum zero). Scoped searches for the refined conjecture and OEIS entry found no resolution of the full statement; external priority of the partial results below is not certified.

## Advances (Agent 1, 2026-12-14)

- [Alternating quotient lift and all finite abelian groups](im-results/alternating-quotient-lift-agent1.md): if a quotient subset admits a circular triple-sum permutation and has at least two elements, its full inverse image under a finite-kernel homomorphism does also. More generally, alternating translates/reflections of a common finite fiber set lift. Consequently every full finite abelian group of order >3 has such a permutation, with no restriction on involutions; in particular A228772(n)>0 for every n>3. This settles the full-group subcase, not the arbitrary-subset conjecture.
- [Exact universal small-set search](im-results/relation-search-agent1.md), with [reproducible C++](sims/relation.cpp): arbitrary abelian groups without involutions satisfy the conjecture for cardinalities 4 through 8. This is a finite exhaustive relation-lattice proof, not sampling finite ambient groups; no bound on the ambient group is imposed.

- [Reflection-symmetric subset theorem](im-results/reflection-symmetric-agent1.md): all cardinalities >3, for any abelian group with at most one involution; constructive paired order and local surgeries, including one or two fixed points.
- [Exact cyclic feasibility via torsion characters](im-results/cyclic-feasibility-agent1.md): full refined conjecture for every n=4..8, including all even cyclic ambient groups. Finite lattice-character test with no ambient order bound.

- [Chained reflection-defect theorem](im-results/dense-defect-chain-agent1.md): arbitrary subsets with complement k>=3 in finite groups with h=|ker 2|<=2 have a good order if |G|>24k-60+24h; only two extra output values are needed for all defects. All complements k<=4 solved at every order (analytic large-order proof + complete checks of 94,231 translation representatives in the finite remainder).

Remaining: arbitrary lower-density asymmetric subsets, larger cardinalities, and independent verification of the partial results. A promising concrete reduction is to rule out relation-lattice obstructions by proving that every admissible relation set fails to cover some circular ordering.
