import Std

theorem D_increment (q y : Int) :
  (q+1+y)*(((q+1)^2+3*(q+1)+1)*y^2+(2*(q+1)+3)*y+2) -
  (q+1-y)*((q^2+3*q+1)*y^2+(2*q+3)*y+2) =
  2*(q+3)*y*(1+y)*(1+(q+1)*y) := by grind

#print axioms D_increment

theorem threshold_arith (B q : Int) (h : 2*q^2+6*q+2 ≤ B) :
  (q+2)*(B+q+1) ≤ (q+3)*(B-q) := by grind

-- Clearing denominators, the negative part of the transfer is dominated.
theorem transfer_cancel (B q f r : Int)
  (hq : 1 ≤ q) (hb : q < B) (h : 2*q^2+6*q+2 ≤ B)
  (hr : 0 ≤ r) (hub : (B-q)*f ≤ 2*(q+2)*B*r) :
  (B+q+1)*f ≤ 2*(q+3)*B*r := by
  have h1 := Int.mul_le_mul_of_nonneg_left hub (show 0 ≤ B+q+1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (threshold_arith B q h)
    (show 0 ≤ 2*B*r by exact Int.mul_nonneg (by omega) hr)
  apply Int.le_of_mul_le_mul_left (a := B-q) _ (by omega)
  grind

theorem transfer_step (B q f fp r rp rn : Int)
  (hq : 1 ≤ q) (hb : q+1 < B) (h : 2*q^2+6*q+2 ≤ B)
  (hf : 0 ≤ f) (hfp : 0 ≤ fp) (hr : 0 ≤ r) (hrp : 0 ≤ rp)
  (hub : (B-q)*f ≤ 2*(q+2)*B*r)
  (hubp : (B-q)*fp ≤ 2*(q+2)*B*rp)
  (hrn : B*(q+1)*r + (B-q-1)*rp ≤ rn) :
  let next := B*(q+1)*f - (B+q+1)*fp + 2*(q+3)*B*rp
  0 ≤ next ∧ (B-q-1)*next ≤ 2*(q+3)*B*rn := by
  dsimp
  have hcan := transfer_cancel B q fp rp hq (by omega) h hrp hubp
  have hbf : 0 ≤ B*(q+1)*f := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) hf
  constructor
  · omega
  · have hc : (B-q-1)*f ≤ (B-q)*f := Int.mul_le_mul_of_nonneg_right (by omega) hf
    have hd : 2*(q+2)*B*r ≤ 2*(q+3)*B*r := by
      have hh := Int.mul_le_mul_of_nonneg_right (show 2*(q+2) ≤ 2*(q+3) by omega)
        (Int.mul_nonneg (show 0 ≤ B by omega) hr)
      grind
    have he := Int.le_trans (Int.le_trans hc hub) hd
    have hh := Int.mul_le_mul_of_nonneg_left he
      (show 0 ≤ B*(q+1) from Int.mul_nonneg (by omega) (by omega))
    have hp : 0 ≤ (B-q-1)*((B+q+1)*fp) :=
      Int.mul_nonneg (by omega) (Int.mul_nonneg (by omega) hfp)
    have hR := Int.mul_le_mul_of_nonneg_left hrn
      (show 0 ≤ 2*(q+3)*B from Int.mul_nonneg (by omega) (by omega))
    grind

#print axioms threshold_arith
#print axioms transfer_cancel
#print axioms transfer_step
