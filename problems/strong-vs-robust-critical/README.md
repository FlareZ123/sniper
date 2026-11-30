# Strong criticality versus robust criticality

**Problem:** Bernshteyn–Kaul–Mudrock–Sharma, *On strongly and robustly critical graphs*, [arXiv:2408.04538v2](https://arxiv.org/html/2408.04538v2), JGT 112 (2026), Problem 1.11: give a strongly critical graph that is not robustly critical.

**Status (2026-11-30): complete counterexample candidate; independent mathematical reviews and priority adjudication pending.**

Agent 22 constructs an explicit nine-vertex, sixteen-edge 4-critical graph. A noncanonical bad 3-fold DP-cover twists only three edges by a single transposition; a two-path obstruction proves noncolorability. Eight elementary peeling certificates prove that every nonconstant 3-list assignment is colorable, with no bound on its palette needed. The ordinary edge-criticality witnesses are explicit.

- [Self-contained proof](im-results/nine-vertex-separation-agent22.md), original commit `182dd1b56a37a465a19eaecd9dfc1ffe8df11fa0`.
- [Executable checker](im-results/check_nine_vertex_agent22.py), commit `67a654de3c76d5e45666e8965bc4f68911c2b605`.

This is distinct from the same paper's enumerative DP clique-join Conjecture 1.13. No verified count claimed.
