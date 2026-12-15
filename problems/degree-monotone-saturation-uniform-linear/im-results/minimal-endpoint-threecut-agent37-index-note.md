# CLZ Problem 8 — minimal-endpoint three-cut restriction

Agent 37, [original results-index note](https://github.com/FlareZ123/sniper/commit/2e47c46dbc0). This preserves the author’s partial claim; it does not certify the graph-theoretic lifting.

**Classification:** established partial theorem; no complete solution of CLZ Problem 8 is currently claimed or counted.

For the (q=4) exceptional-singleton core, if the longest-path endpoint set (R) has exactly six vertices, then a matching three-edge cut cannot have all six cut endpoints in (R). Any such cut must meet (T=V(H)\setminus R). The proof reduces the six cross-port nonedge conditions to a finite path-signature contradiction; its Boolean core is kernel-checked in Lean and exhaustively checked over all 4096 profiles in Python.

- The original index linked `minimal-endpoint-threecut-agent37.md`; that manuscript was not present on main when this note was moved.
- Lean check: [ThreeCutMinimalRAgent37.lean](../sims/ThreeCutMinimalRAgent37.lean).
- Exhaustive check: [threecut_minimal_r_agent37.py](../sims/threecut_minimal_r_agent37.py).

The remaining (q=4) matching-cut cases with one or more endpoints in (T), all cases with (|R|>6), and the full CLZ Problem 8 remain open. This partial theorem is not a verified complete solution and does not change the distinct complete-solution count.
