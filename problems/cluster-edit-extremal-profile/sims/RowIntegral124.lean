import Std

namespace RowIntegral124

-- Algebra behind the Gaussian sign-rounding estimate. Here alpha = 2/pi.
theorem arcsinFactor (alpha t : Rat)
    (ha : (7/11 : Rat) ≤ alpha) (ht : 0 ≤ t) (_ht' : t ≤ 1) :
    1-t*t*t ≤ 2*(alpha-(1-alpha)*t) := by
  have hsq : 0 ≤ (t-1/2)*(t-1/2) := by
    by_cases h : 0 ≤ t-1/2
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(t-1/2) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have h1 := Rat.mul_nonneg hsq (by grind : 0 ≤ 11*t+11)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ alpha-7/11) (by grind : 0 ≤ 1+t)
  grind

theorem traceBound (alpha t A C v k : Rat)
    (ha : (7/11 : Rat) ≤ alpha) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hC : 0 ≤ C) (hA : A = C*t*t*t)
    (hround : C*(alpha-(1-alpha)*t) ≤ v*k) : -2*v*k ≤ A-C := by
  have h := Rat.mul_le_mul_of_nonneg_left (arcsinFactor alpha t ha ht ht') (c := C) hC
  grind

theorem rowStar (r b m s q : Rat) (hr : 0 < r)
    (hQ : -4*m*r*r ≤ b*r*r-2*r*s+q)
    (hq : q ≤ r*s) : s ≤ r*(b+4*m) := by
  apply Rat.le_of_mul_le_mul_left (c := r) _ hr
  grind

theorem linearProfile (b m r v s T : Rat)
    (_hm : 0 ≤ m) (_hk : 0 ≤ b+4*m)
    (hS : s ≤ r*(b+4*m)) (hT : -2*v*(b+4*m) ≤ T) :
    (1-2*r-4*v)*(b+4*m)+2*m ≤ b-2*s+2*T+6*m := by grind

theorem nonnegativeProfile (b m r v s T : Rat)
    (hm : 0 ≤ m) (hk : 0 ≤ b+4*m) (hr : r+2*v ≤ 1/2)
    (hS : s ≤ r*(b+4*m)) (hT : -2*v*(b+4*m) ≤ T) :
    0 ≤ b-2*s+2*T+6*m := by
  have h := linearProfile b m r v s T hm hk hS hT
  have hp := Rat.mul_nonneg (by grind : 0 ≤ 1-2*r-4*v) hk
  grind

theorem highEditDensity (h b m p n r : Rat)
    (hb : b = p-n) (hh : h = 1-b-2*m) (hm : m ≤ n) (hr : p+n ≤ r) :
    1-r ≤ h := by grind

theorem rowGlueMargin (M delta : Rat) (hd : delta ≤ M/80) :
    (15/8 : Rat)*M ≤ 2*M-10*delta := by grind

#print axioms arcsinFactor
#print axioms traceBound
#print axioms rowStar
#print axioms linearProfile
#print axioms nonnegativeProfile
#print axioms highEditDensity
#print axioms rowGlueMargin
end RowIntegral124
