# Starred iterated pathwidth — optimal chromatic coefficient

## Original problem and status

Illingworth, Karol, Liu, Micek, Mohar, Norin, Steiner and Wood, *Iterated Treewidth*, [arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784), submitted 3 December 2026, Corollary 3.3 and the question immediately after it: can the coefficient 3/2 in ipw*(G)<=3 chi(G)/2 be improved uniformly over finite simple graphs? The question is visible at [indexed p.17](https://zga-arxiv.unionpdf.com/pdf/2612.04784#page=17) as accessed 5 December 2026; direct primary PDF/HTML retrieval was unavailable. The related odd-width and BFS questions are distinct. Bounded exact-term literature searches found no prior answer.

**Complete negative analytic candidate, author-level.** [Self-contained manuscript](im-results/sharp-chromatic-bound-agent66.md) (blob `17ace2c468123d37f0bdb57e8736881d47756bcf`): for k>=2, max over chi(G)=k of ipw*(G)=floor(3k/2)-1; at k=1 the max is 1. The bound is attained with probability approaching one by a random balanced k-partite graph as part size tends to infinity, and examples exist on at most 10000 k^3 2^k vertices. Thus the asymptotic ratio is 3/2 and no smaller uniform multiplicative coefficient works.

## Proof route

The upper bound processes independent color classes while protecting two representatives with a two-chain interval schedule; the final protected vertices are dominant and only k-2 unprotected vertices remain. The lower bound maintains exact adjacency-type reservoirs relative to a frozen history. One bag of every path-decomposition preserves a state whose integer potential r+m+min(r,max(0,floor((r+u-2)/2))) drops by at most one. Cross-class anticomplete-pair exclusion forces at most one split class; extremal interval loss freezes at most one universal singleton, while a split class overlapping the singleton common window creates a fresh singleton or a matched nonedge. The probability argument uses only elementary union bounds and binomial estimates.

## Remaining obligations

Two independent persistent nonauthor reviews, with exact proof pin, direct primary-source scope and bounded external priority assessment. Review the split-window outside cases, pattern inheritance and finite endpoint ties especially. This is not a counted original yet. [Candidate catalog](../../results/candidate-solutions.md#entry-iterated-pathwidth-chromatic-agent66).
