import Std

/-
Agent 45's exact scalar checks for the proposed repair of the b=6
two-low-reference branch in reference-neighborhood-frontier-agent2.md.
These are arithmetic obligations only; the graph-theoretic case split
is explained in the companion review note.
-/

theorem high_trace_two_failure : 2 * 19^15 ≤ 20^15 := by decide

theorem b6_bound_at_161 :
    6 * (13 * 161 + 27 * 25 + 40 * 6) < 40 * 3 * (161 - 1) := by decide

theorem b6_uniform (n : Nat) (hn : 161 ≤ n) :
    6 * (13 * n + 27 * 25 + 40 * 6) < 40 * 3 * (n - 1) := by
  omega
