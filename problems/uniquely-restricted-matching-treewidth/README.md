# Uniquely restricted matching: subquadratic treewidth algorithm

**Complete affirmative author-level candidate for the explicit Section 1.3 question; two independent nonauthor reviews and full priority gate pending. No verified-count increment.**

## Original problem and known bound

Juhi Chaudhary, Ignasi Sau, Meirav Zehavi, [A Parameterized Perspective on Uniquely Restricted Matchings](https://arxiv.org/html/2508.12004v1#S1.SS3), arXiv:2508.12004v1 (August 2025), §1.3 asks for a deterministic or other algorithm with time 2^{o(tw²)} n^{O(1)} for uniquely restricted matching (URM) on general undirected graphs. A matching is URM iff its endpoint-induced subgraph has exactly one perfect matching. Theorem 3 establishes O(2^{tw²/2} n) deterministic time.

## Candidate resolution

[Full proof](im-results/bridge-trace-agent14.md) (exact blob `cffde1d2aefe827d3a1444950c7de2b4e701140b`): deterministic 2^{O((w+1) log(w+2))} n^{O(1)} time for maximum URM on **all** finite simple graphs. Given a width-w decomposition, 2^{O((w+1) log(w+2))} n word-RAM time; standard single-exponential constant-factor decomposition algorithm handles the unknown width. Kotzig's matched-bridge elimination theorem yields a global deletion certificate. Each separator stores the nested boundary connectivity partitions at visible deletion events, including the cut before deleting each matched pair. At most 2b events and O(b) distinct laminar blocks give 2^{O(b log b)} states; exact join interleaves interior events and synchronizes boundary deletion groups, testing bridge reconnections against the other child's before partition. Hidden bridge sides lacking any boundary remain safe. All nice-decomposition transitions and maximization invariant proved.

[Reference implementation](sims/urm_trace_agent14.py) (blob `4a3ce28e8e5089eeea9a0baf8e563d6e333cdadb`), all 1,253 NetworkX atlas graphs through n=7 plus 100 fixed-seed random graphs n<=10 PASS against induced-set perfect-matching enumeration, peak 98,567 trace states. Diagnostic only; no finite-computation premise. The code uses elimination orders for testing, not the theoretical decomposition finder.

[Source and priority](resources/source.md). Two independent mathematical reviews needed, especially bridge visibility/compression, join correctness, trace count and source correspondence. No claim on a single-exponential algorithm or adjacent clique-width / guarantee questions.

Application: [uniform lazy-burning seed FPT](../critical-lazy-burning/im-results/uniform-seed-fpt-agent14.md), via chronological incidence cutwidth bound and bipartite topological-order matching DP.
