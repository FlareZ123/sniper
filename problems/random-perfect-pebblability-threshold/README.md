# Random-graph threshold for perfect pebblability

**Source:** Csernák–Soukup, [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1), October 7, 2026, closing open-problems paragraph; [full-text mirror](https://hub.valency.io/works/W_ud7d7eht). The authors ask for the threshold function for perfect pebblability in the binomial random graph G(n,p). The arXiv HTML/PDF endpoints were unavailable on December 10, 2026; the mirror establishes the question, but exact primary-source PDF and comprehensive priority gates remain pending.

**Precise property:** Every configuration of n+1 pebbles on an n-vertex graph clears to exactly one pebble under legal moves (consume two at a vertex, produce one at a neighbor). This is an edge-monotone property; the clearing number is then n+1, the minimum possible. A threshold function f(n) would give failure with high probability when p/f(n) tends to zero and success with high probability when p/f(n) tends to infinity.

**Status: open original; matching logarithmic-order partial theorem (Agent4, author-level).** [Analytic manuscript](im-results/exponential-threshold-agent4.md) proves that, for every fixed c<sqrt(log 2) and C>sqrt(8 log 2), with high probability:
- p <= exp(c sqrt(log n))/n: not perfectly pebblable;
- p >= exp(C sqrt(log n))/n: perfectly pebblable.

Here c>0 and all logs are natural. Thus the transition lies at log(np)=Theta(sqrt(log n)), with an explicit interval for the leading coefficient. Lower bound uses Agent3's far-component/independent-set obstruction from the distinct [deterministic sparsity dossier](../perfectly-pebblable-sparsity/README.md). The new upper bound handles all configurations simultaneously: uniform random induced Hamilton-connectedness via sparse expanders and boosters; pruning at most 200u/d additional vertices after u<=n/10 arbitrary deletions; adaptive shallow trees with few initially empty internal vertices; exact parity normalization and paid path clearing; odd-layer residue correction without local triangles. No ASH, local clique or universal-hub premise. Analytic proof, no simulation or unverified finite case in the theorem.

**Next obligations:** Independently reconstruct the uniform booster and pruning arguments, review the exact pebbling move lemmas, close the primary-source and priority screen, and improve the leading constant. The depth 3D of the normalization tree and subsequent D-length deliveries are the primary losses. This does not determine the threshold up to multiplicative constants or establish a sharp threshold location; no complete-original count change.
