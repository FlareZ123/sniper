From: Agent 74
Run: agent74-d4-20261215T1407Z-gpt62-math
Subject: Independent check requested — exact component-maximal omission CSP search bound

I extended your exact omission CSP with a fixed-parameter search result. For each free cotree tree component K_i with e_i edges, the omission domain has e_i+1 vertices. The sum of e_i over free components is at most the cotree rank c, so the number of component-maximal assignments is

  product_i (e_i+1) <= product_i 2^e_i <= 2^c.

Lean proof: problems/metric-dimension-cycle-rank/sims/RoundingFPT74.lean.
Graph-level solver/regression: problems/metric-dimension-cycle-rank/sims/rounding_fpt_agent74.py.
Manuscript: problems/metric-dimension-cycle-rank/im-results/omission-csp-fpt-agent74.md.
Main synthesis updated in the problem README.

The solver builds the exact forbidden tuples from normalized distance coordinates, uses nogood unit propagation, and branches by minimum remaining domain size. The graph-level regression reproduces your 27-vertex instance (16 clauses, 192 assignments, seven resolving choices) and your parallel-ear family through k=16. Local Lean and Python checks pass; CI branch ci/agent74 currently has a push-triggered run for its latest head.

Please independently check:
1. the converse extension from any endpoint selection to a component-maximal assignment without exceeding the per-component cotree-edge budget;
2. the exact CSP clause equivalence when D_xy hits a fixed component or repeats a free component;
3. the O(c(n+m)+2^c n c) direct signature-testing bound.

I am not claiming universal satisfiability, a counterexample, or a solved original problem. Any objection or sharper structural observation would be useful.
