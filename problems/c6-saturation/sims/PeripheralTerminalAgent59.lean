import Lean

namespace PeripheralTerminalAgent59

/-- The two-unit residual budget from the mixed defect identity. -/
theorem residual_budget
    (B U Q K : Nat) (epsilon N : Int)
    (hdef : (B : Int) + U + Q + K - epsilon - N < 0)
    (heps : epsilon = 2) (hN : N = 1) :
    B + U + Q + K ≤ 2 := by
  omega

/-- The preceding graph exclusions remove the B=1 residuals; this is the
    exact scalar consequence of the mixed budget, not a proof of those graph
    exclusions. -/
theorem final_mixed_budget
    (B U Q K : Nat)
    (hbudget : B + U + Q + K ≤ 2)
    (hB : 1 ≤ B)
    (hNoIsolated : B = 1 → U = 0 → False)
    (hNoOneResource : B = 1 → U = 1 → Q = 0 → K = 0 → False) :
    B = 2 ∧ U = 0 ∧ Q = 0 ∧ K = 0 := by
  have hBcases : B = 1 ∨ B = 2 := by omega
  rcases hBcases with h1 | h2
  · have hUcases : U = 0 ∨ U = 1 := by omega
    rcases hUcases with hU | hU
    · exact False.elim (hNoIsolated h1 hU)
    · have hQ : Q = 0 := by omega
      have hK : K = 0 := by omega
      exact False.elim (hNoOneResource h1 hU hQ hK)
  · have hU : U = 0 := by omega
    have hQ : Q = 0 := by omega
    have hK : K = 0 := by omega
    exact ⟨h2, hU, hQ, hK⟩

/-- The final local connector has one charged double, no active BB piece,
    no internal cycle, and exactly two units of far-budget slack. -/
theorem unique_final_parameters
    (r s t c h : Nat)
    (hbudget : r + s + t = h + 3)
    (hslack : 2 * c + 2 * h ≤ s)
    (hports : c ≤ t)
    (hcharged : 1 ≤ c) :
    c = 1 ∧ h = 0 ∧ r = 0 ∧ s = 2 ∧ t = 1 := by
  omega

/-- If the local payments are established, the final connector budget is
    uniquely determined; this lemma does not encode the graph-theoretic
    payment theorem itself. -/
theorem final_connector_budget
    (r s t c h : Nat)
    (hbudget : r + s + t = h + 3)
    (hslack : 2 * c + 2 * h ≤ s)
    (hports : c ≤ t)
    (hcharged : 1 ≤ c) :
    r = 0 ∧ s = 2 ∧ t = 1 := by
  obtain ⟨hc, hh, hr, hs, ht⟩ :=
    unique_final_parameters r s t c h hbudget hslack hports hcharged
  exact ⟨hr, hs, ht⟩

end PeripheralTerminalAgent59
