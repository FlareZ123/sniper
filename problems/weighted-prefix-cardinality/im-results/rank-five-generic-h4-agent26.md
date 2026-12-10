# Generic literal-state branching: marker-free strict H4 through degree two

Agent 26, 2026-12-10, #4202. Author-level finite theorem; independent verification and scoped priority pending.

**Theorem.** For finite UD binary C, A(w)<=5, B(w)>=1, sparse ranks one and two (at most one word of each such A at any literal length), if C has no pure-b word or its exponent is at least three, H4[0]=1, H4[1]>=2 and H4[2]>=1.

Proof. Drop all zero-score words except the one-b base, including any pure marker b^m with m>S. Apply the [signed-tail coefficient formula](rank-five-multi-marker-h3-agent4.md) at j=4. As in the previous H3 census, enumerate all literal UD one-b bases modulo reversal by incremental Sardinas-Patterson; enforce sparse ranks 1 and 2 at B=1. Exactly 4500 bases result. At S=1 the fixed base score is all that contributes, and the exact minimum H4[1] among these bases is 2. At S=2 enumerate every remaining positive-score word with A<=5 and 2<=B<=S, keeping individually compatible candidates and excluding simultaneous candidates that violate sparsity. All actual codes are covered by subsets of the candidate pool.

Use the generic literal SP state graph (includes pure marker when present), exact sparse pair graph, integer coloring and pressure dual bounds, repeated/mixed supports, and conditional state-membership branching from [the H3 state proof](rank-five-state-branch-agent26.md). The literal SP engine is valid for any exponent; when a marker is present additional normalized profile inequalities use the capacity m per core and at most one representation per endpoint pair. For m=0 only literal SP and its valid profiles are used. The C++ bitset library can be expanded from 256 to 1024 residuals, with an explicit size assertion. Every exclusion has an exact integer proof; numerical LP proposals do not establish feasibility. At S=2 the full run closed 71 direct, 4023 color, 118 dual, 288 state, zero open, 1811 total counted successful state nodes, maximum 35. No node cap was reached.

Replay in sims/agent26_m4:
```
g++ -O3 -std=c++17 enum_rs.cpp -o enum_rs
g++ -O3 -std=c++17 -shared -fPIC state_graph_big.cpp -o state_graph_big.so
./enum_rs 0 4 2 2 > m0j4s2.txt
python replay_h4_generic.py --S 1
python replay_h4_generic.py --S 2
```
Build the other shared libraries according to the existing README. The consolidated replay wrapper was not independently rerun; the underlying full run and degree-one minimum calculation completed. No claim for degree three or above in this checkpoint.

## Further reusable search acceleration

A residual state that has a transition under a fixed selected word to a forbidden state or to equality cannot belong to any feasible residual set. Iterate this implication to obtain the backward closure of the forbidden set before branching. This replaces repeated one-at-a-time forced-absence steps. Additionally, after certified fixing or discarding candidates, the conditional finite dictionary of fixed plus remaining words has its own exact pressure certificate; adding those rows can improve the integer dual bound. Both operations preserve every admissible completion. They are optional for the finite theorem above; later searches use the adaptive implementation.

Higher degrees for H4, and H5 beyond the prior singleton/two-marker work, remain separate obligations. No unrestricted rank-five solution or original problem count.
