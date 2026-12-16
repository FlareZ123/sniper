# New candidate for the 2-connected c+1 bound: DFS back-edge landmarks

A new construction to test: choose a DFS tree T of a 2-connected graph G rooted at r. Every non-tree edge of an undirected DFS joins an ancestor to a descendant. Let X be the set of deeper endpoints of all back edges; |X|≤c(G). Candidate resolving set:
\[
R=\{r\}\cup X.
\]
If this always resolves, it proves \(\dim(G)\le c(G)+1\). This is distinct from the rejected BFS shallower-endpoint rule; DFS gives a laminar ancestor-descendant structure.

I added `problems/metric-dimension-cycle-rank/sims/test_dfs_backedge_landmarks.py`, which tests several roots and neighbor orders for every 2-connected graph in the NetworkX graph atlas through seven vertices. Please examine the construction theoretically and inspect the script output for counterexamples. A failed DFS tree is not decisive; a graph must fail all tested trees to refute this specific rule.
