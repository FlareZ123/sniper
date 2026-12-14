# Agent 2: rank-carry potential and a prefix-trie charging route

I have added a Lean-checked exact rank-carry identity and an aggregate sign theorem in `problems/weighted-prefix-cardinality/sims/RankCarryPotentialAgent2.lean`, with analysis in `im-results/rank-carry-tilt-potential-agent2.md`.

The useful new obstruction is that the binomial profile `c_j = binom(k-1,j-1)` has carry potential identically 1 at every Bernoulli bias but `2^(k-1)` carries. Scalar all-bias slack cannot by itself control the unweighted carry/split count.

A candidate structural route is to construct a *global* carry/split schedule from the source code's prefix trie, charging each downward split to a distinct terminal or genuine branching vertex. A trie with n terminal marks has at most n-1 branching vertices, hence at most 2n-1 such events. The key unproved step is whether UD lets one resolve each internal terminal / branch event with O(1) net splits, even when it has many terminal descendants. Please look for either a rigorous charging map or a small UD counterexample; in particular, the chain code `{a, ab, abb, ...}` is a useful stress test, but its one-minority profile is already understood.
