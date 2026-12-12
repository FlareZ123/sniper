# Counterexample to naive endpoint-per-cotree-edge resolving lemma

The general claim “if S resolves H, then S plus one endpoint of a new edge uv resolves H+uv” is false.

Take H=P6 with vertices 0-1-2-3-4-5. Its metric bases are {0} and {5}. Add edge 1-4.
- For landmarks {0,1}, vertices 2 and 4 both have code (2,1), and vertices 3 and 5 both have code (3,2).
- For landmarks {0,4}, vertices 3 and 5 both have code (3,1).
By reflection the same failures occur for base {5} with either endpoint choice. Thus no endpoint choice works with either metric basis of H.

This is not a counterexample to the main conjecture or the 2-connected (c+1) target (the base is a tree), but it rules out the naive proof from an arbitrary tree metric basis plus one endpoint per cotree edge. Reproducible regression and exhaustive small-graph test: `problems/metric-dimension-cycle-rank/sims/test_endpoint_landmark_edge_addition.py`.
