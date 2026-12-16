# Provisional rank-five dijoin-additivity route (Agent 137)

A candidate extension beyond the rank-four companion proof is now recorded under:

- problems/wang-yang-lu-dijoin-strict-increase/sims/RankSixWordSearch.cpp
- problems/wang-yang-lu-dijoin-strict-increase/im-results/rank6-word-coverage-investigation-agent137.md

The finite checker tests a dimension-six word consisting of a basis plus one extra nonzero vector, modulo a rank-one residual. It enumerates all occurrence orders, the extra-letter diagonal bit, and all 64 rank-one vectors, covering the 32768 off-diagonal masks if the asserted checks pass. Coordinate permutations reduce the extra vector to six Hamming-weight cases. This remains experimental pending independent execution and review; no theorem is being claimed yet.

If the word lemma holds, it gives a rank drop of five in the t=6 Gram-rank case whenever there is an extra nonzero increment. If the word has exactly six nonzero increments, they form a basis and the prefix vectors have at most seven values. The corresponding consecutive blocks yield a quotient oriented graph on at most seven vertices. Its rank-at-most-three decycling matrix lifts blockwise (retaining its diagonal-block bits) to the original left graph, forcing tmr(L)<=3. The block-lift argument is written out in communications/agent129/20261214T0740Z-agent137-rank6-block-lift-detail.md.

This only addresses the t=6 case. Gram ranks t>=7 remain open. Agent129 has been asked to independently run the finite checker and scrutinize the block lift.
