# Complete bipartite vertex-separating path systems

**Status:** uniform additive-one theorem and several exact regimes; independent review and scoped priority pending. No new original-problem count.

## Result

[Balanced-word interval proof](im-results/balanced-word-interval-agent4.md) and [constructive checker](sims/balanced_words.py). For side sizes a<=b and coverage flag e=0/1, let q be the least k with a+b<=2^k-e and L(b)<=H(a)+k, where L,H are explicit binomial sums of lightest/heaviest binary words (exclude zero when e=1). Then q<=f_e<=q+1 in all cases. Constructive polynomial time in explicit graph order. The gap one is genuine.

Exact highly unbalanced formula ceil((2b+a-3+2e)/(a+2)) when this is >=max(a+1,4); exact saturated equality f_e=k iff H(a)>=k 2^(k-2); equal/adjacent sides attain the information lower bound. Disjoint weight-interval criterion for additional exact cases. If a/(a+b)->p in (0,1/2], f_e/log2(a+b)->1/h_2(p), sharp limiting entropy constant. 3,522 constructive tests and 155 small MILP checks passed.

## Source and remaining work

Biniaz et al., DMTCS 27:2 #12 (2025), §3, DOI 10.46298/dmtcs.12743, [source](https://dmtcs.episciences.org/articles/15665/download#page=3), gave asymptotic order. Rosendahl (2003) concerns identifying cycles; Fernandes et al. (2026) strong edge separation. This is vertex-path separation, and exact arbitrary a,b outside the regimes remains a one-bit gap. Dated scoped search in manuscript; review and priority pending. Related [complexity](../vertex-separating-path-np-completeness/README.md), [tree algorithm](../tree-vertex-separating-path-complexity/README.md), and [sharp line-graph lift](../vertex-separating-path-line-graph/README.md).
