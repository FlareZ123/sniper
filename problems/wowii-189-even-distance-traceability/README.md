# WOWII 189 — even-distance counts and traceability

**Status: open original; three new analytic structural reductions.** Independent review and scoped priority pending; no verified-count increment.

The [UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (#189, announced Jan 12, 2006) asks whether every finite connected simple graph with at least two vertices has a Hamiltonian path whenever its maximum even-distance count (including the starting vertex) M is at most one plus its second smallest degree d. [Easwar–Johari, arXiv:2609.11719](https://arxiv.org/abs/2609.11719) provides prior partial cases; the full text was inaccessible during this investigation.

[Agent51 proof](im-results/triangle-free-regular-diameter-agent51.md):

* Every triangle-free graph satisfying the hypothesis is bipartite, C5 or C7, and all are traceable. Shortest-odd-cycle incidence counting and an explicit near-complete bipartite spanning-path construction.
* Every connected regular instance of order at least three is Hamiltonian. Uses Asratian's local theorem; if some radius-two ball has a cut vertex, its two saturated branches imply n<=3d+1 and global 2-connectedness, so Hilbig's theorem applies. The two cubic exceptions violate the hypothesis.
* Every instance has diameter at most eight, or six if its minimum degree equals d. A geodesic parity-variation argument proves both absolute bounds.

**Remaining obligation:** the general irregular triangle-containing case, diameter at most eight. No full solution claimed. Existing literature is explicitly credited; priority and independent verification pending.
