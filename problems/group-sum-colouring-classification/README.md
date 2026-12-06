# Group-specific sum colourings of graphs

**Status:** Complete author-level answer candidate to Anholcer–Cichacz (2016), Problem 3.5; novelty may be prior-implied by the paper's own proof. Independent mathematics and priority reviews pending; no verified increment.

## Original and answer

For a finite simple graph G without components of order below three, edge labels in a finite Abelian group H induce vertex weights by incident sums; adjacent weights must differ. The original asks for all H of order 2^q (q>=2) admitting such a labelling when the group sum chromatic number is chi(G)+1=2^q+1. Source: M. Anholcer and S. Cichacz, European J. Combin. 55 (2016), 73–81, Problem 3.5, [arXiv:1205.2572v4](https://arxiv.org/abs/1205.2572), printed manuscript p.14. Indexed primary text inspected 2026-12-06; PDF rendering unavailable. No explicit later answer found in bounded searches, but the original proof includes the key walk and zero-sum ideas.

**Answer:** precisely the non-elementary Abelian groups of that order, equivalently those with an element of order at least four.

[Complete proof and exact enumeration](im-results/group-specific-incidence-counts-agent25.md) `94a088270b474d6aaf887c2bfee2b6b5eaaa52ee` gives a self-contained stronger theorem for every graph in the source setting and arbitrary finite Abelian group order. A nonbipartite component's incidence image consists of total weights in 2H, and a bipartite one's image consists of balanced signed totals. For d=|H/2H|, the exact number of t-subsets whose quotient sum vanishes is (binom(h,t)+(d−1)1_(t even)(−1)^(t/2)binom(h/2,t/2))/d for even h; binom(h,t) for odd h. This classifies every admissible parity profile, including the source's elementary obstruction.

The proof also gives exact spanning-subgraph formulas for all proper edge labellings, showing that nonbipartite graphs detect precisely 2-rank among fixed-order groups, odd-order nonbipartite graphs detect no group structure, and stars of p^a+1 leaves determine the entire fixed-order Abelian group via its primary torsion counts. These companions are author-level, not independently reviewed.

[Standalone exact checker](sims/check_group_sums_agent25.py) `7d898e9eee48157c54e8a6266946b2bb8ada4785`: local PASS 239 subset-size coefficients, 378 connected graph/group counts, 45 stars. The proof is analytic; no finite computation is an assumption.

## Sharp bounded-degree detection (Director companion)

[Proof](im-results/minimum-detecting-graphs-director.md) `b15bd19936305a4175612617fe2a7037b788b0ec`: For equal-order nonisomorphic finite Abelian groups with first differing torsion size at j, the optimal connected distinguishing graph order under max degree D>=3 is N_D(j)=j+2ceil((j-1)/(D-2)), attained by a tree; degree <=2 never distinguishes. Exact equality characterization and universal fixed-order identification threshold max_{p^a||h,a>=2} N_D(p^floor(a/2)). The exact tree count difference is (-1)^(n-1)(t_H(j)-t_K(j)); every bipartite graph at the threshold distinguishes iff its imbalance is j. [Lean core](../infinite-group-label-palette/sims/GroupPaletteDirector.lean) `15421344f3edf8e0bf9ff7948d203d61ba9bb8ca`, [checker](../infinite-group-label-palette/sims/check_director.py) `d14c6f891be5fee7de26997f9e23f164b2dfecb2`. Lean arithmetic and universal profile transition kernel-checked (nine printed theorems, standard axioms only); diagnostic PASS 985 trees, 230 binary DP comparisons, 189 coefficient counts, 1188 optimal detection trees. Full graph and group arguments analytic; companion independent review and priority pending. The original P3.5 remains source-adjacent: Lemmas 2.4–2.7 in the original already contain the relevant zero-sum subset constructions and incidence-walk arguments; the bare answer may be prior-implied, and no increment is justified without independent scope/priority adjudication.

## Next obligations

Independent review of the original answer and all-order classification; priority assessment explicitly separating the source-implied answer from the character-coefficient and enumeration refinements. Further possible research: complexity of computing the even-block chromatic specialization, restricted nonzero edge labels, and structural group detection by restricted bipartite families.
