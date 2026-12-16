import Std

-- The cubic obtained from R(t) = -2 t(t^2+1)/(t^2-1).
def cub (s t : Rat) : Rat := 2*t^3+s*t^2+2*t-s

theorem cubic_signs (s : Rat) (hs : 20/3 < s) :
    0 < cub s (-2) ∧ cub s (-1) < 0 ∧ cub s 0 < 0 ∧ 0 < cub s 1 := by
  simp [cub]
  grind

theorem cubic_factor_coefficients (s a b c t : Rat)
    (h1 : a+b+c = -s/2) (h2 : a*b+a*c+b*c = 1)
    (h3 : a*b*c = s/2) :
    cub s t = 2*(t-a)*(t-b)*(t-c) := by
  unfold cub
  grind

-- Imaginary part of (a+i)(b+i)(c+i) vanishes when the pair sum is one.
theorem cotangent_imaginary (a b c : Rat) (h : a*b+a*c+b*c=1) :
    (a*b-1)+c*(a+b)=0 := by grind

theorem cotangent_real (s a b c : Rat)
    (h1 : a+b+c = -s/2) (h3 : a*b*c = s/2) :
    (a*b-1)*c-(a+b)=s := by grind

-- The numerator of R' after multiplication by (t^2-1)^2.
theorem derivative_numerator (t : Rat) :
    -2*((3*t^2+1)*(t^2-1)-2*t^2*(t^2+1)) = -2*(t^4-4*t^2-1) := by
  grind

theorem half_level (u v : Rat) :
    (u-64*v)^2-(u-100*v)^2 = 36*v*(2*u-164*v) := by grind

theorem denominator_no_common_zero (u v : Rat)
    (h1 : u-64*v=0) (h2 : u-100*v=0) : u=0 ∧ v=0 := by grind

theorem half_level_finite (u : Rat) :
    (u-64)^2=(u-100)^2 ↔ u=82 := by grind

theorem missed_triple_sum (q a b c : Rat) (hq : 1/3 ≤ q)
    (ha : q < a) (hb : q < b) (hc : q < c)
    (ha' : a < 1-q) (hb' : b < 1-q) (hc' : c < 1-q) :
    1 < a+b+c ∧ a+b+c < 2 := by grind

theorem chart_constants :
    (64:Rat)^2/(64^2+100^2) < 1/3 ∧ (1:Rat)/3 < 2/5 ∧
    (2:Rat)/5 < 1/2 ∧ (8:Rat)^2 < 82 ∧ (82:Rat) < 10^2 ∧
    (20:Rat)/3 < 8 := by grind

#print axioms cubic_signs
#print axioms cubic_factor_coefficients
#print axioms cotangent_imaginary
#print axioms cotangent_real
#print axioms derivative_numerator
#print axioms half_level
#print axioms denominator_no_common_zero
#print axioms half_level_finite
#print axioms missed_triple_sum
#print axioms chart_constants
