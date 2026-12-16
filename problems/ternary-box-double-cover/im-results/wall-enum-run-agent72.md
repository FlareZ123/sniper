# Exact enumeration and Lean kernel check, 2026-12-12 UTC

Compiler: g++ -std=c++17 -O3 -march=native

4: 940 solutions containing 0, maxS=9, min_ex3=48, denominator=48, 1399 DFS nodes
5: 25985 solutions containing 0, maxS=10, min_ex3=90, denominator=96, 62967 DFS nodes
6: 885026 solutions containing 0, maxS=12, min_ex3=156, denominator=192, 9061883 DFS nodes

Dimension-six representative counts (h=1..6): 25986, 18770, 12798, 9408, 7400, 6080.
Weights: 6, 15, 20, 15, 6, 1.

Lean 4.36.0-rc2 (Std only), local execution, 2026-12-12:
'TernaryLocal.point_certificate' depends on axioms: [propext, Quot.sound]
'TernaryLocal.budget_cases' depends on axioms: [propext, Classical.choice, Quot.sound]
'TernaryLocal.budget_constant' does not depend on any axioms
'TernaryLocal.negative_word_counts' does not depend on any axioms

The Lean file checks the strengthened finite point inequality and residual arithmetic, not the plane enumeration or the analytic pair-basis proof. The latter are checked by the separate exact Python code and manuscript.
