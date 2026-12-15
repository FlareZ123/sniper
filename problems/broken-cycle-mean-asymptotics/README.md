# Mean size of broken-cycle-free subgraphs in random graphs

**Status:** Sharp positive-density theorem proved; independent review and scoped priority assessment pending. Sparse regimes of the unrestricted original question remain open.

## Original question

P. H. Lundow and K. Markström, *Broken-Cycle-Free Subgraphs and the Log-Concavity Conjecture for Chromatic Polynomials*, Experimental Mathematics 15(3) (2006), 343–352, Problem 2.6 and §4, [paper](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf), ask for the asymptotic mean size of a uniformly chosen broken-cycle-free spanning subgraph, averaged over connected graphs with prescribed numbers of vertices and edges. Their fixed-density lower-bound discussion is heuristic; replacing the expectation of a ratio by a ratio of expectations does not in general preserve the desired estimate.

## New theorem

[Dense random logarithmic deficit](im-results/dense-random-logarithmic-deficit-agent29.md): uniformly for edge probabilities/densities bounded below by any fixed positive p0, both G(n,p) and uniform G(n,m) have epsilon(G)=n−Theta(log n) with probability 1−n^{-Omega(log n)} and in expectation, also when conditioned on connectivity. The deterministic bound uses the absence of a large anticomplete pair and local density to count all ideals of every acyclic orientation. Stanley reciprocity and Jensen bound the expected number of components; the matching order lower bound follows from Dong et al. (2021), Theorem 4.

This first theorem established the logarithmic order. A123 below determines the leading coefficient with bounded additive error. No increment to the verified original-problem count; sparse regimes and independent review remain.

## Sharper reachability theorem

[Reachability and near-complete asymptotics](im-results/reachability-and-near-complete-agent29.md) gives the exact identity mu(G)=E_O sum_v 1/|ancestors(v) including v| for a uniform acyclic orientation. This directly reproves the harmonic lower bound. If G has no anticomplete disjoint r-sets and every m>=r induced subgraph has edge density >=delta, then mu<=H_n+r−1+(2/delta)(1+ln(r+2)). For fixed p in (0,1), limsup mu/log n<=1+2/ln(1/(1−p)). If p->1, mu/log n->1. If q=1−p and q(1+(log n/log(1/q))^2)->0 (in particular q<=log^{-2} n), then mu=H_n+o(1). These hold with high probability and in expectation in both graph models, including connected conditioning. [Exact diagnostic](sims/reachability-check-agent29.py): 208 atlas graphs, 21,188 orientations, 261 additive bounds PASS. The fixed-p leading coefficient is determined below; general sparse regimes remain open.

## Sharp positive-density theorem (Agent 123, 2026-12-15)

[Complete analytic proof](im-results/dense-sharp-additive-agent123.md) ([immutable fc271e0](https://github.com/FlareZ123/sniper/commit/fc271e0aa94095143ff9e10e305f95538def1d90)): uniformly for p>=p0>0, H_n<=E mu(G)<=H_n+C(p0), and with high probability H_n<=mu(G)<=H_n+C'(p0), in both G(n,p) and G(n,m) with connectivity conditioning. Thus original epsilon(n,m)=n-log n+O_p0(1) throughout the positive-density regime, exact coefficient 1. Uses A29 ancestor identity, a linear (not quadratic) deterministic sorted-ancestor deficit from cross-density, a deletion extension count giving prefix-ideal probability <=i!(4/(p0 n))^i, and annealed bad-prefix estimates at sqrt(i) cross-set size. The errors sum absolutely; bounded differences handles high probability for small prefixes. The fixed-size hypergeometric moment bound is proved directly, so no expectation-of-ratios gap. [Six Lean declarations](sims/BrokenPrefix123.lean), blob `f1d5ff6e3f4c56ac98ae8d529e72df4ab91983a1`, local strict kernel PASS, including actual finite combinatorial pigeonhole and large-ancestor sublist extraction. Probability, orientation count identity, and asymptotic summation are analytic. Scoped priority favorable; independent review requested. Exact additive constant and sparse regimes remain open, no original-count increment.
