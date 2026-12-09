import Std

namespace OrdinaryFirst42

-- The numerator after subtracting two adjacent factorial ratios.
theorem ratio_difference_identity (t q : Int) :
    2*(t+q+1)*(t+q+2) - (q+1)*(q+2)*(2*t+q+2) =
      2*t*(t+1-q*(q+1)) - q*((q+1)*(q+2)) := by
  grind

-- The numerator is positive for a nonnegative shift q when t >= A_q.
theorem positive_shift (t q : Int) (hq : 0 ≤ q)
    (ht : (q+1)*(q+2) ≤ t) :
    0 < 2*t*(t+1-q*(q+1)) - q*((q+1)*(q+2)) := by
  have hA : 0 < (q+1)*(q+2) := Int.mul_pos (by omega) (by omega)
  have ht0 : 0 < t := by omega
  have hid : (q+1)*(q+2) = q*(q+1)+2*q+2 := by grind
  have hbound : 2*q+3 ≤ t+1-q*(q+1) := by omega
  have hmul := Int.mul_nonneg (a := 2*t) (b := t+1-q*(q+1)-(2*q+3)) (by omega) (by omega)
  have hmul2 := Int.mul_nonneg hq (b := t-(q+1)*(q+2)) (by omega)
  have hpos := Int.mul_pos ht0 (b := 3*q+6) (by omega)
  grind

-- For nonpositive shift the last term is nonnegative.
theorem negative_shift (t q : Int) (hq : q ≤ 0)
    (ht : q*(q+1) ≤ t) (ht0 : 0 < t)
    (hA : 0 ≤ (q+1)*(q+2)) :
    0 < 2*t*(t+1-q*(q+1)) - q*((q+1)*(q+2)) := by
  have h1 : 0 < 2*t*(t+1-q*(q+1)) := Int.mul_pos (by omega) (by omega)
  have h2 : q*((q+1)*(q+2)) ≤ 0 := Int.mul_nonpos_of_nonpos_of_nonneg hq hA
  omega

-- Symmetric product comparison after ordering the two factorial ratios.
theorem symmetric_product (A B Ux Uy Vx Vy : Int)
    (hAB : B ≤ A) (hB : 0 < B)
    (hU : Ux < Uy) (hV : Vx < Vy) (hUV : Ux ≤ Vx) :
    0 < A*(Vy-Ux) + B*(Uy-Vx) := by
  have h1 : 0 < B*((Vy-Vx)+(Uy-Ux)) := Int.mul_pos hB (by omega)
  have h2 : 0 ≤ (A-B)*(Vy-Ux) := Int.mul_nonneg (by omega) (by omega)
  have hid : A*(Vy-Ux)+B*(Uy-Vx) =
      B*((Vy-Vx)+(Uy-Ux))+(A-B)*(Vy-Ux) := by grind
  omega

-- Critical ordering threshold between q=-i and r=i-2.
theorem ordering_threshold_identity (t i : Int) :
    (i-1)*i*(t-i+1) - (i-1)*(i-2)*(t+i-1) =
      2*(i-1)*(t-(i-1)*(i-1)) := by
  grind

theorem ordering_threshold (t i : Int) (hi : 3 ≤ i)
    (ht : (i-1)*(i-1) ≤ t) :
    0 ≤ (i-1)*i*(t-i+1) - (i-1)*(i-2)*(t+i-1) := by
  rw [ordering_threshold_identity]
  exact Int.mul_nonneg (by omega) (by omega)

-- Monotonicity in the positive shift r of its ratio correction.
theorem positive_shift_order (t r : Int) (ht : 0 < t) (hr : 0 ≤ r) :
    (r+1)*(t+r+2) < (r+3)*(t+r+1) := by
  have hid : (r+3)*(t+r+1)-(r+1)*(t+r+2) = 2*t+r+1 := by grind
  omega

#print axioms ratio_difference_identity
#print axioms positive_shift
#print axioms negative_shift
#print axioms symmetric_product
#print axioms ordering_threshold_identity
#print axioms ordering_threshold
#print axioms positive_shift_order

end OrdinaryFirst42
