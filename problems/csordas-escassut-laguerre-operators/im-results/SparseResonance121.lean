import Std

namespace SparseResonance121

private theorem square_nonneg (u : Rat) : 0 <= u*u := by
  rcases Rat.le_total (a := 0) (b := u) with hp | hm
  · exact Rat.mul_nonneg hp hp
  · have hneg : 0 <= -u := by grind
    have h := Rat.mul_nonneg hneg hneg
    grind

/-- The nonzero factor of V(D) z^k for a real quadratic V has
    a nonnegative discriminant.  All variables here are rational. -/
theorem discriminant_lift (k a b c : Rat) (hk : 2 <= k)
    (h : 0 <= b*b-4*a*c) :
    0 <= (k*b)*(k*b)-4*a*k*(k-1)*c := by
  have hk0 : 0 <= k := by grind
  have hk1 : 0 <= k-1 := by grind
  have hb := Rat.mul_nonneg hk0 (square_nonneg b)
  have hd := Rat.mul_nonneg (Rat.mul_nonneg hk0 hk1) h
  grind

/-- Equality in the lifted discriminant is possible only for the
    inherited zero. -/
theorem discriminant_zero (k a b c : Rat) (hk : 2 <= k)
    (h : 0 <= b*b-4*a*c)
    (hz : (k*b)*(k*b)-4*a*k*(k-1)*c = 0) :
    b = 0 ∧ a*c = 0 := by
  have hk0 : 0 < k := by grind
  have hk1 : 0 < k-1 := by grind
  have hd := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= k by grind)
    (show 0 <= k-1 by grind)) h
  have hbs := square_nonneg b
  have hb := Rat.mul_nonneg (show 0 <= k by grind) hbs
  have he : k*(b*b) + k*(k-1)*(b*b-4*a*c) = 0 := by grind
  have hkb : k*(b*b) = 0 := by grind
  have h0 : b = 0 := by grind
  have hkd : k*(k-1) ≠ 0 := Rat.ne_of_gt (Rat.mul_pos hk0 hk1)
  constructor
  · exact h0
  · grind

/-- No nonzero repeated rational root of the surviving quadratic,
    unless the symbol itself vanishes. -/
theorem nonzero_double_root (k a b c x : Rat) (hk : 2 <= k)
    (h : 0 <= b*b-4*a*c) (hx : x ≠ 0)
    (hr : a*x*x+k*b*x+k*(k-1)*c = 0)
    (hd : 2*a*x+k*b = 0) : a = 0 ∧ b = 0 ∧ c = 0 := by
  have hz : (k*b)*(k*b)-4*a*k*(k-1)*c = 0 := by
    have h1 : (2*a*x+k*b)*(2*a*x+k*b) - 4*a*(a*x*x+k*b*x+k*(k-1)*c) = 0 := by grind
    grind
  obtain ⟨hb, hac⟩ := discriminant_zero k a b c hk h hz
  have ha : a = 0 := by grind
  have hk1 : k*(k-1) ≠ 0 := Rat.ne_of_gt (Rat.mul_pos (show 0 < k by grind) (show 0 < k-1 by grind))
  exact ⟨ha, hb, by grind⟩

/-- No rational nonreal root (real and imaginary coordinates)
    of the surviving quadratic, unless the symbol vanishes. -/
theorem nonreal_root (k a b c x y : Rat) (hk : 2 <= k)
    (h : 0 <= b*b-4*a*c) (hy : y ≠ 0)
    (hr : a*(x*x-y*y)+k*b*x+k*(k-1)*c = 0)
    (hi : y*(2*a*x+k*b) = 0) : a = 0 ∧ b = 0 ∧ c = 0 := by
  have hlin : 2*a*x+k*b = 0 := by grind
  have hdisc := discriminant_lift k a b c hk h
  have hsum : (k*b)*(k*b)-4*a*k*(k-1)*c + 4*(a*y)*(a*y) = 0 := by
    have h1 : (2*a*x+k*b)*(2*a*x+k*b) - 4*a*(a*(x*x-y*y)+k*b*x+k*(k-1)*c) = 0 := by grind
    grind
  have hays := square_nonneg (a*y)
  have hzsq : (a*y)*(a*y) = 0 := by grind
  have hay : a*y = 0 := (Rat.mul_eq_zero.mp hzsq).elim id id
  have ha : a = 0 := by grind
  have hb : b = 0 := by grind
  have hk1 : k*(k-1) ≠ 0 := Rat.ne_of_gt (Rat.mul_pos (show 0 < k by grind) (show 0 < k-1 by grind))
  exact ⟨ha, hb, by grind⟩

/-- Anchor real logarithmic slope bound for one real zero. -/
theorem anchor_slope (rho Y : Rat) :
    -(rho*rho+Y*Y) <= 2*Y*rho ∧ 2*Y*rho <= rho*rho+Y*Y := by
  have hp := square_nonneg (rho+Y)
  have hm := square_nonneg (rho-Y)
  grind

/-- Cross-multiplied monotonicity of the opposite-ray mass terms. -/
theorem mass_ratio (T U rho : Rat) (hU : T <= U)
    (hr : 0 < rho) : T*(U+rho) <= U*(T+rho) := by
  have h := Rat.mul_nonneg (show 0 <= U-T by grind) (show 0 <= rho by grind)
  grind

#print axioms discriminant_lift
#print axioms discriminant_zero
#print axioms nonzero_double_root
#print axioms nonreal_root
#print axioms anchor_slope
#print axioms mass_ratio
end SparseResonance121
