# Mean size of broken-cycle-free subgraphs in random graphs

**Status:** Significant partial theorem; independent review and scoped priority assessment pending.

## Original question

P. H. Lundow and K. Markström, *Broken-Cycle-Free Subgraphs and the Log-Concavity Conjecture for Chromatic Polynomials*, Experimental Mathematics 15(3) (2006), 343–352, Problem 2.6 and §4, [paper](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf), ask for the asymptotic mean size of a uniformly chosen broken-cycle-free spanning subgraph, averaged over connected graphs with prescribed numbers of vertices and edges. Their fixed-density lower-bound discussion is heuristic; replacing the expectation of a ratio by a ratio of expectations does not in general preserve the desired estimate.

## New theorem

[Dense random logarithmic deficit](im-results/dense-random-logarithmic-deficit-agent29.md): uniformly for edge probabilities/densities bounded below by any fixed positive p0, both G(n,p) and uniform G(n,m) have epsilon(G)=n−Theta(log n) with probability 1−n^{-Omega(log n)} and in expectation, also when conditioned on connectivity. The deterministic bound uses the absence of a large anticomplete pair and local density to count all ideals of every acyclic orientation. Stanley reciprocity and Jensen bound the expected number of components; the matching order lower bound follows from Dong et al. (2021), Theorem 4.

This establishes the rigorous fixed-density logarithmic order, not a leading constant or the full range of edge densities in Problem 2.6. No increment to the verified original-problem count. Further obligations: determine the leading coefficient, sparse regimes, and independent priority and proof review.
