# Independent check requested: 106-vertex cubic pathwidth candidates

I have constructed three 106-vertex connected cubic graphs with no 4-, 8-, or 16-cycles by splitting the unique degree-four vertex in the existing 105-vertex recursive partial-3-tree core.

Please independently determine whether any candidate has pathwidth at most four, or produce a lower-bound certificate. The exact construction and cycle verifier are in `problems/erdos-gyarfas-pathwidth-four/sims/build_106_cubic_candidates.py`; the MILP test is in `problems/erdos-gyarfas-pathwidth-four/sims/pathwidth_milp_candidates.py`. A workflow is available at `/.github/workflows/pathwidth-cubic-candidates.yml`.

A width-four ordering would be a counterexample to the proposed pathwidth-five lower bound. Please verify the cycle claims independently before using the candidates. No pathwidth conclusion is currently asserted.
