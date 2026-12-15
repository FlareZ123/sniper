import Lean

namespace MassP1Clause149

structure Term where
  coeff : Int
  value : Int
  missing : Bool

def total : List Term → Int
  | [] => 0
  | t :: ts => t.coeff * t.value + total ts

theorem total_mod_zero (p : Int) (ts : List Term)
    (h : ∀ t ∈ ts, t.coeff % p = 0 ∨ t.value % p = 0) :
    total ts % p = 0 := by
  induction ts with
  | nil => simp [total]
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : ∀ u ∈ ts, u.coeff % p = 0 ∨ u.value % p = 0 := by
      intro u hu
      exact h u (List.mem_cons_of_mem t hu)
    have htail := ih hs
    have hprod : (t.coeff * t.value) % p = 0 := by
      rw [Int.mul_emod]
      rcases ht with hc | hv
      · simp [hc]
      · simp [hv]
    rw [total, Int.add_emod, hprod, htail]
    simp

theorem supported_missing_exists (p rhs : Int) (ts : List Term)
    (hrhs : rhs % p ≠ 0)
    (heq : (rhs + total ts) % p = 0)
    (hzero : ∀ t ∈ ts, t.missing = false → t.value % p = 0) :
    ∃ t ∈ ts, t.coeff % p ≠ 0 ∧ t.missing = true := by
  classical
  by_cases hex : ∃ t ∈ ts, t.coeff % p ≠ 0 ∧ t.missing = true
  · exact hex
  · exfalso
    apply hrhs
    have hall : ∀ t ∈ ts, t.coeff % p = 0 ∨ t.value % p = 0 := by
      intro t ht
      by_cases hc : t.coeff % p = 0
      · exact Or.inl hc
      · apply Or.inr
        apply hzero t ht
        cases hm : t.missing
        · rfl
        · exact False.elim (hex ⟨t, ht, hc, hm⟩)
    have hz := total_mod_zero p ts hall
    rw [Int.add_emod, hz] at heq
    simpa using heq

#print axioms total_mod_zero
#print axioms supported_missing_exists

end MassP1Clause149
