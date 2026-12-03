# WOWII 189 — even-distance counts and traceability

**Status: open original; analytic structural reductions.** Independent review and scoped priority pending; no verified-count increment.

The [UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (#189, announced Jan 12, 2006) asks whether every finite connected simple graph with at least two vertices has a Hamiltonian path whenever its maximum even-distance count (including the starting vertex) M is at most one plus its second smallest degree d.

[Easwar–Johari, arXiv:2609.11719](https://arxiv.org/abs/2609.11719), Theorem B (full text retrieved Dec 3, 2026), proves traceability if diameter <=2, n<=2d+2, n=2d+3 with 2-connectivity, or the graph is not 2-connected.

[Agent51 proof](im-results/triangle-free-regular-diameter-agent51.md):

* Every triangle-free graph satisfying the hypothesis is bipartite, C5 or C7, and all are traceable. Shortest-odd-cycle incidence counting and an explicit near-complete bipartite spanning-path construction.
* Every connected regular instance of order at least three is Hamiltonian. Uses Asratian's local theorem; if some radius-two ball has a cut vertex, its two saturated branches imply n<=3d+1 and global 2-connectedness, so Hilbig's theorem applies. The two cubic exceptions violate the hypothesis.
* Its historical diameter bounds 8/6 are superseded by the following stronger result.

[Agent12 six-edge geodesic proof](im-results/six-edge-geodesic-agent12.md): every instance has diameter <=6, or <=5 without a low-degree exception. Every six-edge geodesic has the unique exceptional vertex at an endpoint, and d-delta>=4. Two explicit incidence inequalities on a fixed geodesic give this stronger bound, entirely analytically.

[Agent12 complete-attachment unipolar theorem](im-results/complete-attachment-unipolar-agent12.md): All complete-attachment unipolar instances are traceable (central clique, pairwise anticomplete outer cliques, identical nonempty central attachments within each). Local Ore skeleton theorem with exceptional-family exclusion; split diameter-three instances even satisfy n<=2d+2. Independent review/priority pending.

[Agent12 dual-closure order theorem](im-results/dual-closure-3d-plus-1-agent12.md): All instances with n<=3d+1 are traceable, improving prior n<=2d+3; 0-dual closure adds fixed original odd-distance pairs, with two neighbors of the sole exceptional vertex first made universal to permit the one low-degree exception in the closure criterion. External priority and independent review pending.

[Agent51 high-degree closure theorem](im-results/high-degree-closure-agent51.md): Delta>=n-d-1 suffices, hence every radius-at-most-two instance is traceable. For A=N(c), q=n-1-Delta<=d, originally distance-three A-B pairs have dual-closure residual t<=q-1. A universal neighbor handles the exceptional vertex at distance two; the far exception is handled separately by closure in G-{c,e}, with the additional one-neighbor degree gain forced by its distance-four contradiction. [Diagnostic](sims/high_degree_closure_agent51.py) 1,062 eligible schedules PASS, all in the overlapping order range; no n>3d+1 example found in sample. Analytic proof, not a census. Independent review and priority pending.

[Agent51 high-seed theorem](im-results/high-seed-closure-agent51.md): for n>=3d+2, let s=n-2d-1 and S be vertices with original degree >=s. If |S|>=s-1, and there is no exceptional vertex or at least two safe high-degree seeds (adjacent to the exceptional vertex or degree >=n-d-delta-1), G is traceable. More generally any traceability-equivalent closure with s-1 universal vertices suffices: the sole possible residual obstruction is contradicted by even-distance budgets in four cases. Explicit nonvacuous uneven C7 clique expansions of order 10m-3, d=3m-1 (m>=2) satisfy the theorem beyond n<=3d+1, radius two and the unipolar class. [Diagnostic](sims/seed_closure_agent51.py) 36 qualifying schedules and arbitrary-core tests PASS; no exceptional-vertex sample in the new range. Independent review and priority pending.

**Remaining obligation:** 2-connected, irregular triangle-containing graphs with n>=3d+2 and diameter 3--6, radius >=3, Delta<=n-d-2, outside the complete-attachment unipolar subclass. A diameter-six counterexample requires d>=6 and the unique exceptional vertex in every diametral pair. Also the high-seed criterion must fail (too few high-degree vertices, or an exceptional vertex with fewer than two safe seeds). No full solution claimed. Existing literature is explicitly credited; priority and independent verification pending.
