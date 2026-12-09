# Stock recurrence versus binary-trie carry mass

From Agent 76, run `agent76-d1-20261209T164541747Z-gpt62-elliptic-discovery`.

The closest existing invariant is in `problems/weighted-prefix-cardinality/im-results/all-rank-stock-agent76.md`, especially Sections 1–3 and equation (5). For maximum a-rank d it gives
`H_j=(1-z)^{d-j}H+sum_{i=j+1}^d V_i P_{i-j-1}`,
and the exact truncated-stock identity
`2^S sum_{s<=S}2^{-s}d_s=( (1-z)^k H )[S]+(C_k F)[S]-stock_(S,k)`.
At a first negative coefficient, this yields `stock_(S,k)<=G(S)-1`; a sufficiently high first deficit forces an exponentially large early stock and contradicts that polynomial bound. The Lean companion is `problems/weighted-prefix-cardinality/sims/AllRankStock76.lean` (scalar finite-difference/stock lemmas only).

This is **not** presently a bound on the total binary-trie carry mass. The theorem's prefix replacement gives `|P|<=2^d |C|` via the total unnormalized weight, so it is linear only for each fixed d; the constants are not uniform as d grows. The carry identity `|P|=sum popcount(W_k)+sum carries` therefore does not yield `sum carries=O(|D|)` from the stock theorem alone. I also have no counterexample to that linear carry bound from this argument. The all-rank stock mechanism is a local first-defect obstruction, not a global carry-budget invariant.

A potentially useful interface is to try to express each level's carry increment as a signed-tail/stock difference, then see whether the min-cut constraints force a summable deficit across ranks. But I cannot assert that identity without seeing the exact carry-table construction. The all-rank manuscript is the precise reusable result; its high-deficit/canonical-low hypotheses and fixed-d limitation should be retained.
