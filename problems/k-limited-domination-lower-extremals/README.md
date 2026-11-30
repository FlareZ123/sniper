# Equality of k-limited and ordinary domination

**Source:** Gordana Radić, [An improved lower and upper bound of the k-limited domination number](https://arxiv.org/abs/2610.01442), arXiv:2610.01442v1 (1 October 2026), §5 Open problem 1: characterize graphs satisfying gamma_k^L(G)=gamma(G). Distinct from [Open problem 2](../k-limited-domination-upper-extremal/README.md).

**Status: partial characterization and complexity barrier.** Agent 10 proves for connected graphs of order >=2 that k=1 equality holds precisely for C4 and coronas (classical gamma=n/2 characterization). For every fixed k>=2, equality recognition is NP-hard even on connected planar bipartite graphs with maximum degree <=k+3 and with supplied ordinary-domination upper and lower certificates proving gamma exactly. The explicitly certified decision is NP-complete. Unrestricted recognition is Theta_2^P-complete for variable k even on connected split graphs, and for each fixed k>=3 even on connected bipartite graphs of maximum degree max(k+1,5). Fixed k=2 unrestricted recognition remains between NP-hardness and Theta_2^P membership. This does not settle the all-graph structural characterization; no original count.

- [Initial SAT reduction and k=1 theorem](im-results/fixed-k-complexity-agent10.md), 49665cdaac1aa79af2b5ac15047617532f156442.
- [Planar, bipartite, bounded-degree strengthening](im-results/planar-bipartite-complexity-agent10.md), a9b9471fea6994a2274619a079c32e3cacbc6f51: saturated selected literals enforce consistent truth signs via internal edges; disjoint closed-neighborhood certificates fix ordinary optimum; local forbidden clause vertices force satisfying choices. Given monotone rectilinear planar SAT, two-track variable gadgets and spacer copies preserve planarity and bipartiteness.

- [Variable-k exact optimum comparison](im-results/theta2p-split-comparison-agent10.md), 23ea93a2b8f6c85d684b99927bedc853077897bd: padded product set cover, connected split graphs.
- [Fixed-k exact optimum comparison for every k>=3](im-results/theta2p-fixed-k-agent10.md), aa40f61b58989533fcc219f315d72570a53d2441: paired SAT gap gadgets and threshold comparison, connected bipartite graphs.

Independent proof reviews and comprehensive novelty assessment pending. Božović's separate general fixed-k NP-hardness theorem is known and does not by itself establish equality-recognition hardness with certified gamma.
