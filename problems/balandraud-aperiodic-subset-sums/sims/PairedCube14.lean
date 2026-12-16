import Std

namespace PairedCube14

/-- The power gap needed for the unbounded no-hole exclusion. -/
theorem power_gap (v : Nat) (hv : 4 <= v) : (v+1)*2^v < 3^v := by
  obtain ⟨k, rfl⟩ : ∃ k : Nat, v = 4+k := ⟨v-4, by omega⟩
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 4+k.succ = (4+k)+1 by omega, Nat.pow_succ, Nat.pow_succ]
    have hcoef : ((4+k)+1+1)*2 <= ((4+k)+1)*3 := by omega
    have h1 := Nat.mul_le_mul_right (2^(4+k)) hcoef
    have h2 := Nat.mul_lt_mul_of_pos_right (ih (by omega)) (by decide : 0 < 3)
    calc
      ((4+k)+1+1)*(2^(4+k)*2) = (((4+k)+1+1)*2)*2^(4+k) := by grind
      _ <= (((4+k)+1)*3)*2^(4+k) := h1
      _ = (((4+k)+1)*2^(4+k))*3 := by grind
      _ < 3^(4+k)*3 := h2

/-- Scaled ambient-order/diagonal-hole comparison. Here a=2^v, b=3^v,
    u is the size of the ordinary doubled-bin half-support. -/
theorem forced_defect (m d v q u delta a b : Int)
    (hm : m = 2*d+v) (hv : 1 <= v)
    (hq : 8*q <= m*m+2*m+1+4*delta)
    (hu : d*d+2*d+4 <= 4*u)
    (hhole : b-2*a <= q-2*u)
    (hmid : 2*m+v*v+15 <= 8*a+4*delta) :
    8*b + v*(v*v+11) <= 8*(v+1)*a+4*v*delta := by
  have hmul := Int.mul_le_mul_of_nonneg_right hmid (show 0 <= v-1 by omega)
  have ident : m*m+2*m+1+4*delta - 4*(d*d+2*d+4)
      = 2*m*(v-1) - v*v + 4*v - 15 + 4*delta := by grind
  have hscale : 8*(b-2*a) <= 8*q-16*u := by omega
  have hupper : 8*q-16*u <= m*m+2*m+1+4*delta - 4*(d*d+2*d+4) := by omega
  have hcombine : 8*b+v*(v*v+11) - (8*(v+1)*a+4*v*delta)
    = (8*(b-2*a) - (2*m*(v-1)-v*v+4*v-15+4*delta))
      + ((2*m+v*v+15)*(v-1)-(8*a+4*delta)*(v-1)) := by grind
  omega

/-- Once v>=4 and delta=1, the forced-defect bound contradicts the power gap. -/
theorem defect_one_impossible (v a b : Int) (hv : 4 <= v)
    (hpow : (v+1)*a < b)
    (hbound : 8*b+v*(v*v+11) <= 8*(v+1)*a+4*v) : False := by
  have hsq := Int.mul_nonneg (show 0 <= v by omega) (show 0 <= v by omega)
  have hp := Int.mul_nonneg (show 0 <= v by omega) (show 0 <= v*v+7 by omega)
  have hid : v*(v*v+11) = v*(v*v+7)+4*v := by grind
  have h8 : 8*((v+1)*a) < 8*b := by omega
  have h8eq : 8*((v+1)*a) = 8*(v+1)*a := by grind
  omega

/-- The midpoint count forces at least four singleton bins for m>=64
    in the defect-one no-hole branch. -/
theorem singleton_cut (m v : Nat) (hm : 64 <= m)
    (hmid : 2*m+v*v+11 <= 8*2^v) : 4 <= v := by
  by_cases h : 4 <= v
  · exact h
  · have hv : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 := by omega
    rcases hv with rfl | rfl | rfl | rfl <;> simp at hmid <;> omega

#print axioms power_gap
#print axioms forced_defect
#print axioms defect_one_impossible
#print axioms singleton_cut
end PairedCube14
