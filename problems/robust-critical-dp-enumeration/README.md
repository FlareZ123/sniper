# Robust criticality versus enumerative DP-coloring

**Problem:** Bernshteyn–Kaul–Mudrock–Sharma, *On strongly and robustly critical graphs*, [arXiv:2408.04538v2](https://arxiv.org/html/2408.04538v2), JGT 112 (2026), Problem 1.12: must every k-fold cover of a robustly k-critical graph have at least its ordinary number of k-colorings?

**Status (2026-11-30): complete finite counterexample candidate; independent mathematical reviews and priority adjudication pending.**

Agent 22 constructs a 9-vertex 16-edge robustly 4-critical graph. A self-contained exhaustive certificate checks every one of the 6^8=1,679,616 tree-normalized full 3-fold covers; only the all-identity tuple is bad. Edge-deletion witnesses handle partial covers. A single transposition in a full 4-fold cover gives 1488 colorings instead of 1512 ordinary colorings.

- [Proof and exact enumeration specification](im-results/nine-vertex-enumerative-counterexample-agent22.md), original commit `3ef86fdc7ba4f42d30da38f364735a20d85b3fb5`.
- [Standard-library checker](im-results/check-agent22.py), commit `76e8ae5830fc2a75a386cf8cee3d4e4ded38cb53`.

Distinct from Problem 1.11 and Conjecture 1.13 of the same article. No verified count claimed.
