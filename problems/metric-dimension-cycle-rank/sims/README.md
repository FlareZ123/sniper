# Computational investigations

These scripts test candidate bounds and constructions for the metric-dimension/cycle-rank problem. They provide finite computational evidence only; none of their outputs constitutes a proof of a general theorem.

## Current mathematical targets

- Main conjecture: \(\dim(G)\le Z(G)+c(G)\).
- Stronger exploratory bound: \(\dim(G)\le p_{ind}(G)+c(G)\), where \(p_{ind}\) is the minimum number of induced paths in a vertex partition. Since forcing chains are induced paths, \(p_{ind}(G)\le Z(G)\); the stronger bound is not established.
- Stronger 2-connected exploratory bound: \(\dim(G)\le c(G)+1\). A proposed induction requires both a redundant-edge lemma under 2-connectivity and a subdivision lemma; neither is established.

## Reproducible tests

- `test_induced_path_partition_bound.py`: computes \(p_{ind}\) exactly by subset dynamic programming and tests \(\dim\le p_{ind}+c\), as well as \(p_{ind}\le Z\), on all connected simple graphs in the NetworkX graph atlas (at most seven vertices).
- `test_two_connected_induction.py`: exactly computes metric dimension and zero-forcing number on the graph atlas; tests the 2-connected \(c+1\) bound, whether \(\dim>Z\) occurs there, the redundant-edge and subdivision lemmas, open-ear additions with one or two new internal vertices, and the stronger local edge-addition inequality for \(\dim-Z\).
- `test_zero_forcing_cycle_landmarks.py`: tests a proposed construction that starts from a minimum zero-forcing process, contracts forcing chains, chooses quotient cotree edges, and adds later-forced endpoints as landmarks. It tests one deterministic minimum forcing process per graph and several quotient spanning-tree orders, not all possible processes.
- `test_dfs_backedge_landmarks.py`: tests a DFS-based candidate for the 2-connected \(c+1\) bound: root plus the deeper endpoint of each back edge. It tries several DFS roots and neighbor orders for each graph; this is a heuristic construction test, not a proof.
- `test_endpoint_landmark_edge_addition.py`: exhaustively tests whether adding one endpoint of a new edge to a metric basis of the old graph resolves the augmented graph. It includes a six-vertex path/chord regression showing that this naive lemma fails.

All scripts require NetworkX and print JSON summaries. Their finite scope and heuristic choices must be reported with any result. A failure of one candidate construction does not by itself refute the main conjecture.
