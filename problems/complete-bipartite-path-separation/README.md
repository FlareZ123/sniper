# Complete bipartite vertex-separating path systems

**Status:** complete exact all-pair candidate, for both weak separation and covered separation; independent mathematical reviews and priority assessment pending. No new original-problem count.

## Exact result

[Exact formula and central signed-layer proof](im-results/exact-bipartite-agent4.md), author blob `639f311e4b0131cbfcb82f46375eb3f256c7df41`. For 1<=a<=b and coverage flag e=0/1, the minimum number of paths is the least positive k satisfying

    a+b <= 2^k-e,
    L_{k,e}(b)-H_{k,e}(a) <= k, unless a+b=2^k-e and k>=2,
    in which saturated case L_{k,e}(b)-H_{k,e}(a) <= 0.

L,H are explicit binomial sums of lightest/heaviest membership words (exclude zero when e=1). Polynomial-time construction in the explicit graph order a+b. Simultaneous multicolor balancing handles nonpositive signed weight, ordinary independent balancing handles separated weight layers, and a new three-color potential argument solves the common central layer.

The earlier additive-one estimate q<=f_e<=q+1 is now sharp exactly: q+1 occurs only when k=2^s-1 (s>=2), a=2^(k-1)-(binom(k,(k+1)/2)+1)/2, b=2^k-e-a. All other pairs attain q. No unresolved one-bit gap remains in this candidate.

[Exact constructive replay](sims/exact_bipartite_agent4.py), blob `4810bb11a330ab6baf7f691bd60f6d1b154d7f83`: 35 independent exhaustive tiny-cube comparisons, 1,416 constructive certificates, 1,339 formula rejections, 8,599 signed-layer initial states and 21,988 decreasing repairs. The all-parameter proof is analytic, not inferred from finite experiments.

## Earlier companion conclusions

[Balanced-word interval proof](im-results/balanced-word-interval-agent4.md) and [earlier checker](sims/balanced_words.py). The previous one-path interval is superseded by the exact formula. Its exact highly unbalanced formula ceil((2b+a-3+2e)/(a+2)) when this is >=max(a+1,4), equal/adjacent-side information equality, and sharp fixed-part-ratio entropy constant f_e/log2(a+b)->1/h_2(p) as a/(a+b)->p in (0,1/2] remain valid. Earlier replay: 3,522 constructive tests and 155 small MILP checks.

## Source and remaining work

Biniaz et al., DMTCS 27:2 #12 (2025), §3, DOI 10.46298/dmtcs.12743, [source](https://dmtcs.episciences.org/articles/15665/download#page=3), gave asymptotic order. Rosendahl (2003) concerns identifying cycles; Fernandes et al. (2026) strong edge separation. This is vertex-path separation. Dated limited search found no matching exact formula. The remaining obligations are independent reconstruction of Lemmas 2/4, full proof/priority review, and Director disposition. This is a complete refinement candidate rather than a claimed resolution of a separately numbered original open problem. Related [complexity](../vertex-separating-path-np-completeness/README.md), [tree algorithm](../tree-vertex-separating-path-complexity/README.md), and [sharp line-graph lift](../vertex-separating-path-line-graph/README.md).
