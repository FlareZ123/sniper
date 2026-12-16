import Std

/-! Independent finite-phase arithmetic core. The analytic Fourier representation,
operator convergence, and real CND argument are separate written proofs. -/
namespace PhaseArithmetic23

-- The worst-case high-row constants are exact rationals.
def u : Rat := 20/27
def v : Rat := 3/5
def highMargin : Rat := 3/20 - 2*(u^17/(1-u)+v^17/(1-v)) - (8/3)*128^2*u^128*v/(1-v)

theorem high_margin : highMargin > 1/20 := by decide +kernel
theorem sqrt_margin_squared : (1-u)*(1-v) > (3/10 : Rat)^2 := by decide +kernel
theorem geometric_monotonic_at_128 : u * (129/128 : Rat)^2 < 1 := by decide +kernel
theorem cubic_tail_monotonic_at_181 : u * (182/181 : Rat)^3 < 1 := by decide +kernel

theorem near_row_factor (i : Rat) (hi : 128 ≤ i) :
    6*(16*i*i-1) ≤ 7*(4*(2*i-16)*(2*i-16)-1) := by
  have hnon : 0 ≤ i*(i-112) := Rat.mul_nonneg (by grind) (by grind)
  have heq : 7*(4*(2*i-16)*(2*i-16)-1)-6*(16*i*i-1) = 16*(i*(i-112))+7167 := by grind
  grind

theorem near_q_bound (q : Rat) (hq : q ≤ 6/5) : (7/6)*(q-3/10) ≤ q-3/20 := by grind

theorem derivative_q_bound (k : Rat) (hk : 0 ≤ k) :
    k/2+k/5+18/25 ≤ k+1 := by grind

-- The finite row comparison underlying the scaled diagonal-dominance estimate.
def coeffSum (xs : List (Rat × Rat)) : Rat := (xs.map Prod.fst).sum
def weightedSum (xs : List (Rat × Rat)) : Rat := (xs.map fun p => p.1*p.2).sum

theorem offdiag_lower (xs : List (Rat × Rat)) (m : Rat)
    (h : ∀ p ∈ xs, p.1 ≤ 0 ∧ p.2 ≤ m) :
    coeffSum xs*m ≤ weightedSum xs := by
  induction xs with
  | nil => simp [coeffSum, weightedSum]
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ xs, q.1 ≤ 0 ∧ q.2 ≤ m := by
      intro q hq
      exact h q (by simp [hq])
    have htail := ih ht
    have hmul := Rat.mul_le_mul_of_nonneg_left hp.2 (show 0 ≤ -p.1 by grind)
    simp [coeffSum, weightedSum, List.sum_cons] at htail ⊢
    grind

theorem row_residual_lower (xs : List (Rat × Rat)) (d m eta R : Rat)
    (hm : 0 ≤ m) (h : ∀ p ∈ xs, p.1 ≤ 0 ∧ p.2 ≤ m)
    (hd : eta ≤ d+coeffSum xs)
    (hr : d*m+weightedSum xs ≤ R) : eta*m ≤ R := by
  have h1 := offdiag_lower xs m h
  have h2 := Rat.mul_le_mul_of_nonneg_right hd hm
  grind

-- Convex-hull primitive for every exact rational de Casteljau level.
theorem blend_lower (t a b l : Rat) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (ha : l ≤ a) (hb : l ≤ b) : l ≤ (1-t)*a+t*b := by
  have h1 := Rat.mul_le_mul_of_nonneg_left ha (show 0 ≤ 1-t by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hb ht0
  grind

def casteljau : Nat → (Nat → Rat) → Rat → Nat → Rat
  | 0, c, _, i => c i
  | n+1, c, t, i => (1-t)*casteljau n c t i+t*casteljau n c t (i+1)

theorem casteljau_lower (n : Nat) (c : Nat → Rat) (t l : Rat) (i : Nat)
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (h : ∀ j, i ≤ j → j ≤ i+n → l ≤ c j) :
    l ≤ casteljau n c t i := by
  induction n generalizing i with
  | zero => exact h i (by omega) (by omega)
  | succ n ih =>
    apply blend_lower t _ _ l ht0 ht1
    · apply ih i
      intro j hj hk
      exact h j hj (by omega)
    · apply ih (i+1)
      intro j hj hk
      exact h j (by omega) (by omega)

-- A55 exterior bound: the two tip errors sum to less than two.
theorem exterior_tip_error : (481/638 : Rat)+481/1438 < 2 := by decide +kernel
theorem exterior_minor_error : (-25/2 : Rat)+2 = -21/2 := by decide +kernel
theorem exterior_witness_margin (w : Rat) (hw : w ≤ 1/4) :
    67/32 ≤ -169/32-2*w+(21/2)*(1-w) := by grind
theorem exterior_target : (67/32 : Rat) > 1/1000 := by decide +kernel

-- The exact compact interval lower receipt from the pinned six-orbit checker.
theorem compact_receipt : (18471778961283777 : Rat)/18446744073709551616 > 1/1000 := by decide +kernel

#print axioms high_margin
#print axioms sqrt_margin_squared
#print axioms geometric_monotonic_at_128
#print axioms cubic_tail_monotonic_at_181
#print axioms near_row_factor
#print axioms near_q_bound
#print axioms derivative_q_bound
#print axioms offdiag_lower
#print axioms row_residual_lower
#print axioms casteljau_lower
#print axioms exterior_tip_error
#print axioms exterior_witness_margin
#print axioms exterior_target
#print axioms compact_receipt
end PhaseArithmetic23
