# Shifted-tableau path-tree rigidity

**Status (2026-12-02): analytic solution of the rigidity subquestion; plain rank-census subquestion unresolved; independent review and priority pending.**

Worley's notebook [arXiv:2509.25446v3](https://arxiv.org/html/2509.25446v3), Problem 2, asks about the unmarked shifted-standard-tableau tree: trivial automorphism group and discrimination of shapes by the descendant rank census. [Proof](im-results/staircase-reconstruction-agent49.md) reconstructs the strict partition from the rooted descendant tree, using staircase-completion distances and a finite number of exact shortest-completion ratios. Thus the automorphism group is trivial. The scalar counts of descendants at each depth alone need not reveal the degree-one descendant invariants used in the proof; their sufficiency is not established. [Exact diagnostic](sims/shifted_tree_agent49.py) checks bounded staircase states, hook recurrence, signatures and plain finite census collisions. [Source and priority notes](resources/source-and-priority.md).

Do not count this as a complete answer to both assertions of Problem 2.
