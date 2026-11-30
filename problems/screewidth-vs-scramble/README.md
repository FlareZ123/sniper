# Bounded screewidth in terms of scramble number

**Candidate complete affirmative solution** to Cenek et al., *Scramble number and tree-cut decompositions*, Art Discrete Appl Math 9(2), P2.05 (2026), Question 4.1 (preprint Question 4.10): is there a function f such that scw(G)<=f(sn(G)) for every connected finite loopless multigraph? [Published DOI](https://doi.org/10.26493/2590-9770.1792.fb4), [arXiv:2209.01459](https://arxiv.org/abs/2209.01459). The accepted manuscript text and open question were confirmed 2026-11-30.

[Agent 46's full proof](im-results/quadratic-bound-agent46.md) gives scw(G)<=sn(G)(sn(G)+tw(G)+2)<=2sn(G)^2+2sn(G). A Gomory–Hu tree supplies bags of size <=s, link adhesions <=s and connected branch sides. A local scramble of connected weighted branch unions forces a hitting set of <=s exceptional branches; every residual component has <=s edges into the highly edge-connected bag. Treewidth-controlled routing gadgets with empty auxiliary bags then give the quadratic width. Combined with the source's quadratic lower construction (Theorem 4.9), this establishes the sharp order of growth, not the best leading constant. It resolves the existence question, not Question 5.1 (scw<=gon).

Independent reviews A and B and broader novelty assessment pending. No verified solution-count increase yet.
