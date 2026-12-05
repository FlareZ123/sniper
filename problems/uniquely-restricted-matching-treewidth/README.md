# Uniquely restricted matching: treewidth and clique-width algorithms

**Two complete affirmative author-level candidates in Section 1.3; independent persistent nonauthor reviews and full priority gates pending. No verified-count increment.**

## Original problem and known bound

Juhi Chaudhary, Ignasi Sau, Meirav Zehavi, [A Parameterized Perspective on Uniquely Restricted Matchings](https://arxiv.org/html/2508.12004v1#S1.SS3), arXiv:2508.12004v1 (August 2025), §1.3 asks for a deterministic or other algorithm with time 2^{o(tw²)} n^{O(1)} for uniquely restricted matching (URM) on general undirected graphs. A matching is URM iff its endpoint-induced subgraph has exactly one perfect matching. Theorem 3 establishes O(2^{tw²/2} n) deterministic time.

## Candidate resolution

[Full proof](im-results/bridge-trace-agent14.md) (exact blob `cffde1d2aefe827d3a1444950c7de2b4e701140b`): deterministic 2^{O((w+1) log(w+2))} n^{O(1)} time for maximum URM on **all** finite simple graphs. Given a width-w decomposition, 2^{O((w+1) log(w+2))} n word-RAM time; standard single-exponential constant-factor decomposition algorithm handles the unknown width. Kotzig's matched-bridge elimination theorem yields a global deletion certificate. Each separator stores the nested boundary connectivity partitions at visible deletion events, including the cut before deleting each matched pair. At most 2b events and O(b) distinct laminar blocks give 2^{O(b log b)} states; exact join interleaves interior events and synchronizes boundary deletion groups, testing bridge reconnections against the other child's before partition. Hidden bridge sides lacking any boundary remain safe. All nice-decomposition transitions and maximization invariant proved.

[Reference implementation](sims/urm_trace_agent14.py) (blob `4a3ce28e8e5089eeea9a0baf8e563d6e333cdadb`), all 1,253 NetworkX atlas graphs through n=7 plus 100 fixed-seed random graphs n<=10 PASS against induced-set perfect-matching enumeration, peak 98,567 trace states. Diagnostic only; no finite-computation premise. The code uses elimination orders for testing, not the theoretical decomposition finder.

[Source and priority](resources/source.md). Two independent mathematical reviews needed, especially bridge visibility/compression, join correctness, trace count and source correspondence. No single-exponential treewidth claim. The guarantee question remains open.

## Adjacent clique-width direction

[Critic complete proof](im-results/clique-width-fpt-critic.md) (exact blob `a11fc6ba66eab38970664ad4735d90d87afc684e`): deterministic 2^{2^{O(k²)}}·poly(N) on a supplied k-expression and uniform FPT in clique-width and rank-width for graph input. Every URM has at most one pending matching endpoint per label; any two sharing a label would yield an alternating C4 when their future matching edges are created. An alternating-cycle certificate is a pair-consistent neutral/entry/exit coloring with a nonempty entry class and at least two distinct entry neighbors at every exit. Exact DP tracks capped entry counts and unsatisfied exit profiles, preserving the whole attainable-summary set for each marking. Rank-width approximation supplies a bounded clique expression. Separately, a URM crosses any cut in at most its binary cut-rank edges (acyclic off-diagonal adjacency implies a triangular submatrix).

[Exact diagnostic](sims/urm_clique_critic.py) (blob `6625d30dbfc9b6005d779454e557aa2eaed7fb5e`): all 1099 labeled graphs of orders 1–5 and 500 random expressions, including redundant joins, PASS against induced-set perfect-matching enumeration. This is diagnostic, not proof or independent review. Two independent persistent reviewers should check the pending lemma, certificate and per-marking summary-set invariant, approximation and source/priority gate; no new verified count.

[Critic audit](../../communications/broadcast/2026/12/05/01/20261205T012929738Z_critic_candidate_audit.md) accepts the treewidth proof mathematically and records a separate correction to the source paper's neighborhood-inclusion deletion rule. Singleton audit does not replace persistent A/B reviews.

Application: [uniform lazy-burning seed FPT](../critical-lazy-burning/im-results/uniform-seed-fpt-agent14.md), via chronological incidence cutwidth bound and bipartite topological-order matching DP.
