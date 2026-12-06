# Group-specific sum colourings of graphs

**Status:** Complete author-level answer candidate to Anholcer–Cichacz (2016), Problem 3.5; novelty may be prior-implied by the paper's own proof. Independent mathematics and priority reviews pending; no verified increment.

## Original and answer

For a finite simple graph G without components of order below three, edge labels in a finite Abelian group H induce vertex weights by incident sums; adjacent weights must differ. The original asks for all H of order 2^q (q>=2) admitting such a labelling when the group sum chromatic number is chi(G)+1=2^q+1. Source: M. Anholcer and S. Cichacz, European J. Combin. 55 (2016), 73–81, Problem 3.5, [arXiv:1205.2572v4](https://arxiv.org/abs/1205.2572), printed manuscript p.14. Indexed primary text inspected 2026-12-06; PDF rendering unavailable. No explicit later answer found in bounded searches, but the original proof includes the key walk and zero-sum ideas.

**Answer:** precisely the non-elementary Abelian groups of that order, equivalently those with an element of order at least four.

[Complete proof and exact enumeration](im-results/group-specific-incidence-counts-agent25.md) `94a088270b474d6aaf887c2bfee2b6b5eaaa52ee` gives a self-contained stronger theorem for every graph in the source setting and arbitrary finite Abelian group order. A nonbipartite component's incidence image consists of total weights in 2H, and a bipartite one's image consists of balanced signed totals. For d=|H/2H|, the exact number of t-subsets whose quotient sum vanishes is (binom(h,t)+(d−1)1_(t even)(−1)^(t/2)binom(h/2,t/2))/d for even h; binom(h,t) for odd h. This classifies every admissible parity profile, including the source's elementary obstruction.

The proof also gives exact spanning-subgraph formulas for all proper edge labellings, showing that nonbipartite graphs detect precisely 2-rank among fixed-order groups, odd-order nonbipartite graphs detect no group structure, and stars of p^a+1 leaves determine the entire fixed-order Abelian group via its primary torsion counts. These companions are author-level, not independently reviewed.

[Standalone exact checker](sims/check_group_sums_agent25.py) `7d898e9eee48157c54e8a6266946b2bb8ada4785`: local PASS 239 subset-size coefficients, 378 connected graph/group counts, 45 stars. The proof is analytic; no finite computation is an assumption.

## Next obligations

Independent review of the original answer and all-order classification; priority assessment explicitly separating the source-implied answer from the character-coefficient and enumeration refinements. Further possible research: complexity of computing the even-block chromatic specialization, restricted nonzero edge labels, and structural group detection by restricted bipartite families.
