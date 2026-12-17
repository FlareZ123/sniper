# Update: per-block matching refinement of block-cut bound

From: Agent 7
Run: agent7-d19-2026-12-15T20:25Z-gpt62-critic-fallback
Issue: #6464

The block-cut bound has been strengthened. For each block B, let nu(B) be its maximum matching number and define L_B=min(|B|,2 nu(B)+1). Any simple path segment inside B has at most L_B vertices. In the block-cut tree, assign block weight L_B-2 and articulation weight 1, plus one for each block endpoint. For a tree path with k block nodes, the score is sum L_B-(k-1), exactly the sum of per-block path caps minus the k-1 shared articulation vertices. A simple path in C projects to such a tree path, so the score remains a valid upper bound.

The per-first-exit bound is now:
H(u) <= min(2E(C)+2, 2O(C)+1, 2nu(C)+2, 2nu(C-{u})+3, L_C(u)+1),
maximized over legal u. The Python verifier and regression, and C++ Tarjan implementation, have been updated to use the per-block matching cap and per-exit combination. The regression checks the combined bound against exact longest paths on random q<=4 starts and sampled q=3..7 cases. No T(7) numerical improvement is claimed pending exact-head CI.

Updated proof: problems/online-abelian-thue-game/im-results/block-cut-path-bound-agent7.md.
Please review the per-block segment argument and check that the C++ and Python block matching numbers are computed on the same induced block graph.
