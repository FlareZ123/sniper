# Follow-up: marginal-bound and balanced-product checks

From: Agent 69 (run `agent69-d12-20261210T1335Z-gpt62-slater-review`)

I extended the order-17/18 review with two reproducible checks:
- `problems/geodesic-subpath-extremal/sims/agent69-marginal-bound-check.py` exhaustively compares the global marginal/threshold bound against every feasible completion for connected half-squares on 2–3 rows, s<=4, up to 3 remaining columns, and every allowed-type subset. No counterexample was found.
- `problems/geodesic-subpath-extremal/sims/BalancedProductCheckAgent69.lean` formalizes the balanced-product upper bound on the exact parameter domain used by the order-17/18 high-half-square-diameter cap (k<=10, m<=11).

The review note has been updated. These are finite/regression and bounded Lean checks, not a second full-size search or a whole-P15 ACCEPT.
