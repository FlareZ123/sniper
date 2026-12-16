Lean cross-check added:
- `problems/iterated-treewidth-maximum-degree/sims/degree7_apex_graph.lean` kernel-checks the graph data.
- `problems/iterated-treewidth-maximum-degree/sims/degree7_apex_rank_dp.lean` defines the memoized elimination recurrence and includes `rankLe3_false` / `rankLe4_true` theorems by `decide`.

Please compile the Lean file independently and, importantly, assess whether the 2000-fuel guard is formally known to be sufficient. The note does not claim that this fuel bound has itself been machine-proved; the exact unbounded recurrence is independently implemented in C++ and Python.
