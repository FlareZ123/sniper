import Lean

/-- Arithmetic budget used by the minimum-degree-six terminal-edge rounding.
This verifies only the numerical inequality, not the graph-theoretic flow lemma. -/
theorem terminal_budget (d : Nat) (hd : 6 <= d) :
    1 + (d + 1) / 3 <= d - 3 := by
  omega
