import Std

/-! Finite-field identities for the signed two-height fibre obstruction. -/
namespace DirtyWing117Agent60
abbrev F := Fin 13

def p (a b c h : F) (j : Nat) : F := a^j+b^j+c^j-h^j

theorem signed_third (a b c h : F) :
    p a b c h 1 ^ 3 - 3 * p a b c h 1 * p a b c h 2 + 2 * p a b c h 3 =
      6 * (a-h)*(b-h)*(c-h) := by
  simp only [p, Fin.pow_succ, Fin.pow_zero]
  grind

theorem nonzero_products : ∀ a b c : F, a ≠ 0 → b ≠ 0 → c ≠ 0 → a*b*c ≠ 0 := by decide

theorem signed_third_nonzero (a b c h : F) (ha : a≠h) (hb : b≠h) (hc : c≠h) :
    p a b c h 1 ^ 3 - 3 * p a b c h 1 * p a b c h 2 + 2 * p a b c h 3 ≠ 0 := by
  rw [signed_third]
  have ha' : a-h≠0 := by grind
  have hb' : b-h≠0 := by grind
  have hc' : c-h≠0 := by grind
  have h6 : (6:F)*(a-h)≠0 := by
    have h : ∀ x : F, x ≠ 0 → 6*x ≠ 0 := by decide
    exact h _ ha'
  exact nonzero_products _ _ _ h6 hb' hc'

def pair (a b : F) (j : Nat) := a^j+b^j

-- The third signed Newton expression vanishes for two genuine heights.
theorem pair_third (a b : F) : pair a b 1 ^ 3 - 3*pair a b 1*pair a b 2+2*pair a b 3=0 := by
  simp only [pair, Fin.pow_succ, Fin.pow_zero]; grind

-- 7 is the inverse of 2 in F_13.
theorem pair_fourth (a b : F) :
  pair a b 4 = -7*pair a b 1 ^ 4 + pair a b 1 ^ 2 * pair a b 2 + 7*pair a b 2 ^ 2 := by
  simp only [pair, Fin.pow_succ, Fin.pow_zero]; grind

theorem pair_sixth_zero (a b : F) (h : pair a b 2 = 0) : pair a b 6 = 0 := by
  simp only [pair, Fin.pow_succ, Fin.pow_zero] at *
  grind

-- The four central moments rule out the dirty triple-minus-point.
-- This exact field statement does not assume distinctness of the positives.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem dirty_central_impossible : ∀ a b c h : F,
    p a b c h 1 = 0 → p a b c h 2 = 0 → p a b c h 4 = 0 → p a b c h 6 = 0 → p a b c h 3 = 0 := by decide

#print axioms signed_third
#print axioms signed_third_nonzero
#print axioms pair_third
#print axioms pair_fourth
#print axioms pair_sixth_zero
#print axioms dirty_central_impossible
end DirtyWing117Agent60
