import Std.Tactic

/-- Arithmetic consequence of the two exact parity-defect counts. -/
theorem heptagon_parity_counts (n a b c : Nat)
    (hnlo : 128 <= n) (hnhi : n <= 136) (hEven : n % 2 = 0)
    (ha : 1 <= a) (hdisjoint : 7*a <= n)
    (h1 : 28*a + 9*b = n*(71-n/2))
    (h2 : 168*a + 72*b + 22*c = n*(190-n)) :
    n = 136 ∧ a = 12 ∧ b = 8 ∧ c = 216 := by
  have hN : n = 128 ∨ n = 130 ∨ n = 132 ∨ n = 134 ∨ n = 136 := by omega
  rcases hN with h|h|h|h|h <;> subst n <;> simp at h1 h2 hdisjoint ⊢ <;> omega

/-- Exact rational comparison in the final irregular Moore bound. -/
theorem heptagon_moore_comparison :
    29 * 29^6 < 29^6 + 43*29^5 + 43^2*29^4 + 43^3*29^3 +
      43^4*29^2 + 43^5*29 + 43^6 := by decide

#print axioms heptagon_parity_counts
#print axioms heptagon_moore_comparison
