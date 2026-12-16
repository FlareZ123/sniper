import Lean

/-- The δ≥6 specialization used to extend the terminal-edge budget. -/
theorem terminal_budget_six (d : Nat) (hd : 6 <= d) :
    1 + (d + 1) / 3 <= d - 3 := by
  omega

/-- For the conjectured δ≥3 case, the k=2 maximum-cut rounding
leaves at least one nonterminal edge at every center. -/
theorem terminal_budget_three (d : Nat) (hd : 3 <= d) :
    1 + d / 2 <= d - 1 := by
  omega
