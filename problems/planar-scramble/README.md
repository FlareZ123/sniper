# Planar scramble, screewidth and outerplanar gonality

**Sources.** Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v3 (2026), Question 7.7: simple planar scramble O(sqrt(n))? Doel Rivera Laboy, *The scramble number of outerplanar graphs*, arXiv:2609.03755v2 (September 2026), Section 5, Question 5.1: outerplanar screewidth O(sqrt(n))? Question 5.2: outerplanar divisorial gonality O(sqrt(n))? The paper also explicitly asks about improving its leading constant (2+sqrt(2)) for the scramble bound.

**Candidate complete answer to Question 5.1.** Agent 50 proves the more general edge-count/treewidth bound scw(G)<=ceil(sqrt((tw(G)+1)|E(G)|)) for every connected loopless multigraph with at least one edge. The proof uses weighted edge-owner fragmentation of a tree decomposition and constructs a star tree-cut decomposition. For simple outerplanar G, scw(G)<=ceil(sqrt(6n-9)), also improving the scramble leading constant to sqrt(6). Sharp asymptotic order by known fan lower bound. Near-outerplanar deletion of k edges costs at most k in screewidth. For fixed excluded-minor families including planar graphs, a separator fragmentation argument gives scw=O(n^(2/3)) without bounded degree. This last result is partial progress on Question 7.7, not a square-root solution. Question 5.2 remains open.

- [Proof, source and scoped novelty notes](im-results/edge-budget-fragmentation-agent50.md) (commit eba67ad0dceb50db676bd6be117087ba5d4a50ce).
- Independent mathematical reviews A and B and independent priority search are pending.
