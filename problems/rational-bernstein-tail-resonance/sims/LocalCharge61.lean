import Std

namespace LocalCharge61

theorem le_cancel {x y c : Rat} (hc : 0 < c) (h : x*c ≤ y*c) : x ≤ y := by
  by_cases hh : x ≤ y
  · exact hh
  · have H := Rat.mul_lt_mul_of_pos_right (Rat.not_le.mp hh) hc
    grind

/-- Denominator-cleared form of the outer-label geometric absorption.
`A` is the modulus of a parameter about the anchor, `rho` its distance
from the evaluation point, and `K >= 1` bounds `rho/A`. -/
theorem charge_square (K A rho : Rat) (hK : 1 ≤ K) (hA : 0 < A)
    (hrho : 0 < rho) (hr : rho ≤ K*A) :
    rho*rho ≤ K*K * A * (if rho ≤ A then rho else A) := by
  have hK0 : 0 ≤ K := by grind
  have hK1 : 0 ≤ K*K := Rat.mul_nonneg hK0 hK0
  have hK2 : 1 ≤ K*K := by
    have H := Rat.mul_le_mul_of_nonneg_right hK hK0
    grind
  have hA0 : 0 ≤ A := Rat.le_of_lt hA
  have hr0 : 0 ≤ rho := Rat.le_of_lt hrho
  split
  · rename_i h
    have h1 := Rat.mul_le_mul_of_nonneg_right h hr0
    have h2 := Rat.mul_le_mul_of_nonneg_right hK2 (Rat.mul_nonneg hA0 hr0)
    grind
  · have hKA : 0 ≤ K*A := Rat.mul_nonneg hK0 hA0
    have h1 := Rat.mul_le_mul_of_nonneg_right hr hr0
    have h2 := Rat.mul_le_mul_of_nonneg_left hr hKA
    grind

/-- The actual outer-label inverse-distance estimate. The proof does
not depend on the number, ordering or separation of labels. -/
theorem charge (K A rho : Rat) (hK : 1 ≤ K) (hA : 0 < A)
    (hrho : 0 < rho) (hr : rho ≤ K*A) :
    (1:Rat)/A ≤ K*K*(if rho ≤ A then rho else A)/(rho*rho) := by
  have hs := charge_square K A rho hK hA hrho hr
  have hsq := Rat.mul_pos hrho hrho
  have h := Rat.mul_pos hA hsq
  have hneA := Rat.ne_of_gt hA
  have hneR := Rat.ne_of_gt hsq
  apply le_cancel h
  have e1 : (1:Rat)/A*(A*(rho*rho)) = rho*rho := by
    calc
      _ = ((1:Rat)/A*A)*(rho*rho) := by grind
      _ = _ := by rw [Rat.div_mul_cancel hneA, Rat.one_mul]
  have e2 : (K*K*(if rho ≤ A then rho else A)/(rho*rho))*(A*(rho*rho)) =
      K*K*A*(if rho ≤ A then rho else A) := by
    calc
      _ = (K*K*(if rho ≤ A then rho else A)/(rho*rho)*(rho*rho))*A := by grind
      _ = _ := by rw [Rat.div_mul_cancel hneR]; grind
  rw [e1,e2]
  exact hs

/-- Shrinking the cut only reduces its outer inverse-radius charge. -/
theorem scaled_charge (K A rho r S : Rat) (hK : 1 ≤ K) (hA : 0 < A)
    (hrho : 0 < rho) (hr : rho ≤ K*A) (hS : 0 < S) (hcut : r ≤ S) :
    r/(A*S) ≤ K*K*(if rho ≤ A then rho else A)/(rho*rho) := by
  have h := charge K A rho hK hA hrho hr
  have hAS := Rat.mul_pos hA hS
  have hc : r/(A*S) ≤ (1:Rat)/A := by
    apply le_cancel hAS
    have e1 : r/(A*S)*(A*S)=r := Rat.div_mul_cancel (Rat.ne_of_gt hAS)
    have e2 : (1:Rat)/A*(A*S)=S := by
      calc
        _ = ((1:Rat)/A*A)*S := by grind
        _ = _ := by rw [Rat.div_mul_cancel (Rat.ne_of_gt hA), Rat.one_mul]
    rw [e1,e2]
    exact hcut
  exact Rat.le_trans hc h

end LocalCharge61
#print axioms LocalCharge61.charge_square
#print axioms LocalCharge61.charge
#print axioms LocalCharge61.scaled_charge
