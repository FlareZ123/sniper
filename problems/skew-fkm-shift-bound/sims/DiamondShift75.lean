import Std

namespace DiamondShift75

-- The central quadratic is an exact word sum if the residual shifts sum to D.
theorem central_identity (a b t : Int) :
    a*b*t*t + (a*a+b*b+b)*t + a*b*(b+1) =
      a*(t+b)*(t+b+1) + a*(b-1)*t*t + (a-b)*(a-b-1)*t := by
  grind

theorem central_b_one (a t : Int) :
    a*t*t + (a*a+2)*t + 2*a = (t+a)*(a*t+2) := by
  grind

theorem small_linear (a b t : Int) :
    a+b*t = (t+a)+(b-1)*t := by
  grind

theorem residual_nonneg (a b : Int) : 0 ≤ (a-b)*(a-b-1) := by
  by_cases h : a-b ≤ 0
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h (by omega)
  · exact Int.mul_nonneg (by omega) (by omega)

theorem residual_le (a b A : Int) (ha : 1 ≤ a) (hb : 2 ≤ b)
    (hAa : a ≤ A) (hAb : b ≤ A) :
    (a-b)*(a-b-1) ≤ A*a*(b-1) := by
  by_cases h : b ≤ a
  · have h1 : 0 ≤ a-b := by omega
    have h2 : (a-b)*(a-b-1) ≤ (a-b)*a :=
      Int.mul_le_mul_of_nonneg_left (by omega) h1
    have h3 : (a-b)*a ≤ A*a := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have h4 : A*a ≤ A*a*(b-1) := by
      have hn : 0 ≤ A*a := Int.mul_nonneg (by omega) (by omega)
      have hm := Int.mul_le_mul_of_nonneg_left (show 1 ≤ b-1 by omega) hn
      simpa using hm
    exact Int.le_trans h2 (Int.le_trans h3 h4)
  · have h1 : 0 ≤ b-a := by omega
    have h2 : (a-b)*(a-b-1) = (b-a)*(b-a+1) := by grind
    have h3 : (b-a)*(b-a+1) ≤ (b-1)*A := by
      apply Int.mul_le_mul
      · omega
      · omega
      · omega
      · omega
    have h4 : (b-1)*A ≤ A*a*(b-1) := by
      have h5 : A ≤ A*a := by
        have hm := Int.mul_le_mul_of_nonneg_left ha (show 0 ≤ A by omega)
        simpa using hm
      have hm := Int.mul_le_mul_of_nonneg_right h5 (show 0 ≤ b-1 by omega)
      simpa [Int.mul_comm] using hm
    rw [h2]
    exact Int.le_trans h3 h4

-- The unary multiplier of the pure-square recurrence, after division by 2.
theorem pure_multiplier (d t : Int) :
    d*((t+1)*(t+1)+d-1) = (t+d)*(t+d)+(d-1)*t*t := by
  grind

-- The convolution multiplier factors with shifts 0,1,1,2.
theorem pure_binary (t : Int) :
    (t+1)*(t+1)*((t+1)*(t+1)-1) = (t+1)*(t+1)*t*(t+2) := by
  grind

-- Exponents used in the even/odd recurrence are never negative.
theorem half_even (i j m : Nat) (h : i+j+1=2*m) :
    i/2+j/2+1=m := by omega

theorem half_odd (i j m : Nat) (h : i+j+1=2*m+1) :
    i/2+j/2+1≥m := by omega

end DiamondShift75
#print axioms DiamondShift75.central_identity
#print axioms DiamondShift75.central_b_one
#print axioms DiamondShift75.small_linear
#print axioms DiamondShift75.residual_nonneg
#print axioms DiamondShift75.residual_le
#print axioms DiamondShift75.pure_multiplier
#print axioms DiamondShift75.pure_binary
#print axioms DiamondShift75.half_even
#print axioms DiamondShift75.half_odd
