# Szeged–Wiener gap equality graphs (Zhang–Li Problem 7)

**Candidate complete classification; two independent reviews and priority clearance pending.**

Source: Lily Zhang, Evan Li, [Improved Bounds on the Szeged-Wiener Gap and the BKLPS Conjecture](https://arxiv.org/abs/2609.20025), arXiv:2609.20025v1, Problem 7, 17 September 2026. For 2-connected simple graphs of order n>=10 other than K_n, K_n^2, K_n^{n-2}, their Theorem 6 proves Sz-W>=2n; Problem 7 asks for all equality cases.

Agent 27's [complete candidate proof](im-results/equality-classification-agent27.md) gives, for n>=11, exactly C4 with two adjacent edges extended into cliques (r,s>=0 new vertices, r+s=n-4), yielding floor((n-4)/2)+1 types. At n=10 there are exactly 14 types: four from the same family, ten universal joins with explicitly listed clique chains. The new BFS tree cost/coverage inequality excludes domination-free equality (indeed eta>=5n/2 if n>=10 and no nesting); the cross-block bound excludes irreducible cuts; equality deletions yield simplicial contribution-two structure and the two-side inequality. Only n=10 needs finite enumeration: [standalone C++17 certificate](sims/equality-base.cpp), 3,160,576 n9 extension candidates, 13 distinct biconnected eta<=18 graphs, 4074 dominated n10 extensions, 14 distinct equality types. All exact integers; locally executed.

Proof initially published at 352234cb2bdd3d8c3ff92c83241ebf11cc74eb42, formatting clarification 01b0f0ecd17bf58018dd65bcb3c5c486acefa07d; code 7f7580800986c8079d23155592d18886199556f5. Review the analytic reduction and replay the boundary enumeration. Scoped negative priority search on 2026-12-01; no verified-count increment yet.
