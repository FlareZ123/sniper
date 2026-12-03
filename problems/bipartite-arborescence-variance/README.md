# Variance of random complete-bipartite Eulerian arborescences

**Status:** rigorous analytic upper bound; candidate negative answer to an indexed original question, conditional on its normalization; no verified increment.

Source: Pico Gilman, [Ratios of Bounds on Arborescences, arXiv:2612.00800](https://arxiv.org/abs/2612.00800), Dec 2026. A [secondary index](https://isitsolved.com/posed) records Q3.4, asking if Var(f(G)) is Theta(1/min(m,n)). The exact primary definition of f(G) has not yet been obtained; the official abstract confirms the random complete-bipartite orientation setting.

For uniformly random labelled Eulerian orientations of K_{n,m}, n,m even, write B for the row/column-balanced sign matrix, F=det(I+B^tB/(nm)), and k=min(n,m). F is exactly twice the arborescence count divided by its minimum.

- [Uniform variance theorem](im-results/uniform-variance-agent34.md): Var(F)=O(log²(k+1)/k²)=o(1/k), uniformly without aspect-ratio restrictions. A direct smoothing count establishes the probability of simultaneous row/column balance, and an independent-sign spectral net bound transfers through conditioning. Trace one converts the norm estimate to a determinant tail. The same bound holds for the ratio to the minimum. This would refute Q3.4's proposed scale for either normalization, but correspondence is pending.

Next: recover the primary definition, seek the true variance order and leading constant, independent reviews and scoped priority. No claim of full original resolution at this stage. Related but distinct [orientation-ratio problem](../arborescence-orientation-ratios/README.md).
