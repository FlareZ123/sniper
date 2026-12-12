import Std

namespace Fourier28

-- Exact weighted two-valley identity, without positivity or denominators.
theorem weighted_identity (a c x b d : Rat) :
    (a+c)*(a*(x-b)*(x-b)+c*(x-d)*(x-d)) =
      (a*x+c*x-a*b-c*d)*(a*x+c*x-a*b-c*d)+a*c*(b-d)*(b-d) := by
  grind

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

-- At x=(a*b+c*d)/(a+c), the minimum is attained exactly.
theorem weighted_min (a c x b d : Rat) (h : 0 < a+c) :
    a*c*(b-d)*(b-d)/(a+c) ≤ a*(x-b)*(x-b)+c*(x-d)*(x-d) := by
  apply Rat.le_of_mul_le_mul_right (c := a+c) _ h
  rw [Rat.div_mul_cancel (Rat.ne_of_gt h)]
  have he := weighted_identity a c x b d
  have hn := sq_nonneg (a*x+c*x-a*b-c*d)
  grind

theorem weighted_attain (a c x b d : Rat) (h : 0 < a+c)
    (hx : (a+c)*x = a*b+c*d) :
    a*(x-b)*(x-b)+c*(x-d)*(x-d) = a*c*(b-d)*(b-d)/(a+c) := by
  have he := weighted_identity a c x b d
  have hh : (a*x+c*x-a*b-c*d) = 0 := by grind
  rw [hh] at he
  have hq : (a*c*(b-d)*(b-d)/(a+c))*(a+c)=a*c*(b-d)*(b-d) :=
    Rat.div_mul_cancel (Rat.ne_of_gt h)
  have hz : (a*(x-b)*(x-b)+c*(x-d)*(x-d))*(a+c) = (a*c*(b-d)*(b-d)/(a+c))*(a+c) := by grind
  apply Rat.le_antisymm
  · apply Rat.le_of_mul_le_mul_right (c:=a+c) _ h
    grind
  · apply Rat.le_of_mul_le_mul_right (c:=a+c) _ h
    grind

-- Valley centre belongs to the interval of the two zero locations.
theorem weighted_center (a c x b d : Rat) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (h : 0 < a+c) (hbd : b ≤ d) (hx : (a+c)*x=a*b+c*d) : b ≤ x ∧ x ≤ d := by
  have h1 := Rat.mul_nonneg hc (show 0 ≤ d-b by grind)
  have h2 := Rat.mul_nonneg ha (show 0 ≤ d-b by grind)
  constructor
  · apply Rat.le_of_mul_le_mul_right (c:=a+c) _ h
    grind
  · apply Rat.le_of_mul_le_mul_right (c:=a+c) _ h
    grind

-- Relative slope errors bounded by e yield relative squared-valley bounds.
theorem square_error_lower (e u v : Rat) (_he : 0 ≤ e) (h1 : e ≤ 1) (hu : 0 ≤ u)
    (hv : (1-e)*u ≤ v) : (1-e)*(1-e)*(u*u) ≤ v*v := by
  have hl := Rat.mul_nonneg (show 0 ≤ 1-e by grind) hu
  have hdiff := Rat.mul_nonneg (show 0 ≤ v-(1-e)*u by grind) (show 0 ≤ v+(1-e)*u by grind)
  grind

-- Uniform valley error of order j follows from relative error j/b and q <= 2*b.
theorem relative_to_additive (b j q : Rat) (hb : 0 < b) (hj : 0 ≤ j) (_hq : 0 ≤ q)
    (hq2 : q ≤ 2*b) : (j/b)*q ≤ 2*j := by
  have h := Rat.mul_le_mul_of_nonneg_left hq2 hj
  have hcancel : (j/b)*b=j := Rat.div_mul_cancel (Rat.ne_of_gt hb)
  apply Rat.le_of_mul_le_mul_right (c:=b) _ hb
  grind

#print axioms weighted_identity
#print axioms weighted_min
#print axioms weighted_attain
#print axioms weighted_center
#print axioms square_error_lower
#print axioms relative_to_additive
end Fourier28
