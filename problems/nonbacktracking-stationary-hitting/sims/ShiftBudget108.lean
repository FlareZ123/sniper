import Std
set_option autoImplicit false
set_option warningAsError true
namespace ShiftBudget108

-- A quadratic constant-shift family yields the rank-one Schur improvement.
theorem shifted_opt (base a b cap : Rat) (hb : 0 < b)
    (h : ∀ t : Rat, base + 2*t*a-t*t*b ≤ cap) :
    a*a ≤ b*(cap-base) := by
  let t := a/b
  have hne : b ≠ 0 := by grind
  have ht : t*b = a := Rat.div_mul_cancel hne
  have h1 := Rat.mul_le_mul_of_nonneg_left (h t) (Rat.le_of_lt hb)
  have he : b*(base+2*t*a-t*t*b) = b*base+a*a := by grind
  rw [he] at h1
  grind

-- Selection of at most one neighbor mask makes the conditional target
-- affine in its incidence indicator, with a free-network upper baseline.
theorem conditional_cap (r f t : Rat) (sel : Bool)
    (hf : r ≤ f) (ht : sel = true → r ≤ t) :
    r ≤ f - (if sel then max 0 (f-t) else 0) := by
  cases sel with
  | false => simp; grind
  | true =>
    have h := ht rfl
    simp only [ite_true, Rat.max_def]
    split <;> grind

-- The exact linear variational row may include arbitrary label weights.
theorem affine_row (r t ell e v c : Rat)
    (hu : r ≤ t-ell) (hl : 2*v-e+c ≤ r) :
    c+ell ≤ t+e-2*v := by grind

#print axioms shifted_opt
#print axioms conditional_cap
#print axioms affine_row
end ShiftBudget108
