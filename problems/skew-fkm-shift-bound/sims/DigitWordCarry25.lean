import Std

namespace DigitWordCarry25

/-- The extra radix digit is a single permissible shift, not r copies. -/
theorem digit_word (r x s : Int) :
    r * (x+s) = (r-1)*x + (x+r*s) := by
  grind

/-- One step of signed carry, including a nonzero Euclidean remainder. -/
theorem carry_step (A q r n x s M : Int) (hn : n = A*q+r) :
    n * M * (x+s) =
      ((A-1)*q+r-1)*M*x + q*M*(x+A*s) + M*(x+r*s) := by
  rw [hn]
  grind

/-- Zero remainder is carried with no digit word. -/
theorem carry_zero (A q x s M : Int) :
    (A*q)*M*(x+s) = (A-1)*q*M*x + q*M*(x+A*s) := by
  grind

/-- Rational weight envelope after replacing a digit by one linear factor. -/
theorem adjacent_weight_bound (a b p : Rat)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hp : 0 ≤ p) (hp1 : p ≤ 1) :
    (1-p)*a+p*b ≤ a+b := by
  have hpa : 0 ≤ p*a := Rat.mul_nonneg hp ha
  have hpb : 0 ≤ (1-p)*b := Rat.mul_nonneg (by grind) hb
  grind

/-- Strict top reserve is enough because the remaining coefficient is integral. -/
theorem integer_rounding (h : Int) (f c : Rat)
    (hf : 0 ≤ f) (hc : c < 1) (he : f = (h : Rat)+c) : 0 ≤ h := by
  by_cases hh : 0 ≤ h
  · exact hh
  · have hi : h ≤ -1 := by omega
    have hir : (h : Rat) ≤ ((-1 : Int) : Rat) := Rat.intCast_le_intCast.mpr hi
    have hir2 : (h : Rat) ≤ -1 := by simpa using hir
    grind

#print axioms digit_word
#print axioms carry_step
#print axioms carry_zero
#print axioms adjacent_weight_bound
#print axioms integer_rounding
end DigitWordCarry25
