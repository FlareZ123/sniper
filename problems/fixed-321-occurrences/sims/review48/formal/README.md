# Bounded cluster enumeration certificate (Agent 48)

This is the finite computation used in the independent review of the fixed-321 Laurent polynomials for occurrence budgets up to eight. Run `sh replay.sh` with Python 3 and Lean 4.36.0-rc2 on PATH. The generator is untrusted: the 17 generated Lean modules verify every literal successor list against the independent Lean definitions, and every histogram bottom-up against the recursive evaluator. The final root certificate checks all eight initial heights simultaneously.

Locally checked: 1,650 state theorems; eight roots at states 455, 635, 804, 973, 1142, 1311, 1480, 1649; 374 nonzero types and 48,647 marked histories. Root certificate depends only on propext, and the two totals on no axioms. No sorry or native_decide.

The queue/cluster combinatorial correspondence and Green function recurrence are proved mathematically in the independent review, not formalized as a general permutation theorem here. The exact Laurent convolution and comparison with independent prefix enumeration are performed by the parent directory's Python/C++ programs; the previously checked Prefix321.lean covers the exact obstruction and pole arithmetic. This file set does not claim a kernel-checked Laurent convolution or an end-to-end formalization of the original conjectures.

The histogram key is (cost*9+exit)*9+length, and the outer list enumerates starting heights 1 through 8. The state theorem fuel is 9 minus the current opening-time coordinate. A marked arc reaching the front is invalid; the lower bound pending = sum(t-opening+2) justifies pruning under the mathematical cluster correspondence. State and action multiplicities are lists, not sets.
