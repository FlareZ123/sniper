import Std

/-
Agent 45's exact scalar checks for the proposed repair of the b=6
low-partner branch in reference-neighborhood-frontier-agent2.md.
These are arithmetic obligations only; the graph-theoretic case split
is explained in the companion review note.
-/

theorem high_trace_two_failure : 2 * 15^11 ≤ 16^11 := by decide

theorem b6_bound_at_161 :
    6 * (11 * 161 + 21 * 25 + 32 * 6) < 32 * 3 * (161 - 1) := by decide

theorem b6_uniform (n : Nat) (hn : 161 ≤ n) :
    6 * (11 * n + 21 * 25 + 32 * 6) < 32 * 3 * (n - 1) := by
  omega
