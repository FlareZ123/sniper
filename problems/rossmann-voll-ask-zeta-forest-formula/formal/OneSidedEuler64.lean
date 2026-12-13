import Std

/-! Exact algebraic ingredients for the one-sided Euler boundary theorem.
The real/complex analytic, prime-ideal and convergence arguments are prose. -/
namespace OneSidedEuler64

def sqModLin (a x r2 : Rat) : Rat := 1 - 2*a*x + a*a*r2

-- Norm-square comparison for real radial contractions a <= b <= 1.
theorem radial_identity (a b x r2 : Rat) :
    b * sqModLin a x r2 - a * sqModLin b x r2 =
      (b-a) * (1-a*b*r2) := by
  unfold sqModLin
  grind

theorem radial_lower (a b x r2 : Rat)
    (ha : 0 <= a) (hab : a <= b) (hb : b <= 1)
    (_hr : 0 <= r2) (hr1 : r2 <= 1) :
    a * sqModLin b x r2 <= b * sqModLin a x r2 := by
  have hbn : 0 <= b := by grind
  have ha1 : a <= 1 := by grind
  have hab0 : 0 <= a*b := Rat.mul_nonneg ha hbn
  have hab1 : a*b <= 1 := by
    have h := Rat.mul_le_mul_of_nonneg_right ha1 hbn
    grind
  have hrab : a*b*r2 <= 1 := by
    have h := Rat.mul_le_mul_of_nonneg_left hr1 hab0
    grind
  have h1 : 0 <= b-a := by grind
  have h2 : 0 <= 1-a*b*r2 := by grind
  have h := Rat.mul_nonneg h1 h2
  have hi := radial_identity a b x r2
  grind

theorem peak_denominator (b r : Rat)
    (_hb : 0 <= b) (hb1 : b <= 1) (_hr : 0 <= r)
    (hr1 : r <= 1) (hnear : 1-r <= 1-b) :
    1-b*r <= 2*(1-b) := by
  have h0 : 0 <= 1-r := by grind
  have h := Rat.mul_le_mul_of_nonneg_right hb1 h0
  grind

theorem peak_numerator (a r : Rat) (ha : 0 <= a) (hr : r <= 1) :
    1-a <= 1-a*r := by
  have h := Rat.mul_le_mul_of_nonneg_left hr ha
  grind

theorem persistent_peak (a b r e : Rat)
    (ha : 0 <= a) (hab : a <= b) (hb : b < 1)
    (hr : 1/2 <= r) (hr1 : r <= 1) (he : 0 <= e)
    (hnear : 1-r <= 1-b) (hgap : e*(1-b) <= b-a) :
    (1+e/4)*(1-b*r) <= 1-a*r := by
  have hbn : 0 <= b := by grind
  have hb1 : b <= 1 := by grind
  have hr0 : 0 <= r := by grind
  have hden := peak_denominator b r hbn hb1 hr0 hr1 hnear
  have hed : 0 <= e/4 := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hden hed
  have hd : 0 <= b-a := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hr hd
  grind

-- Exact supporting half-plane identity for arbitrary complex relative
-- multipliers lambda = a+ib and z=x+iy (rational coordinates).
def realProd (a b x y : Rat) : Rat := a*x-b*y
def imagProd (a b x y : Rat) : Rat := a*y+b*x
def normSq (a b : Rat) : Rat := a*a+b*b

theorem disk_support_identity (a b x y : Rat) :
    2 * realProd
      (realProd (1-realProd a b x y) (-imagProd a b x y) (1-x) y)
      (imagProd (1-realProd a b x y) (-imagProd a b x y) (1-x) y)
      (1-a) b
      - (1-normSq a b)*normSq (1-x) y =
    normSq (1-a) b * (1-normSq x y) := by
  unfold realProd imagProd normSq
  grind

theorem squared_perturbation (d t : Rat) :
    1-normSq (1-d) t = 2*d-d*d-t*t := by
  unfold normSq
  grind

-- If the argument shift is much smaller than the radial deficit,
-- the supporting-half-plane lower bound tends to one at a controlled rate.
theorem near_radial_bound (d t h r : Rat)
    (hd : 0 <= d) (hh : 0 <= h) (hdh : d+h <= 1)
    (ht : t*t <= d*d*h) (hr : r <= d*(1+h)) :
    2*(1-d-h)*r <= 2*d-d*d-t*t := by
  have h0 : 0 <= 2*(1-d-h) := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hr h0
  have h2 : 0 <= d*d := Rat.mul_nonneg hd hd
  have h3 : 0 <= d*d*h := Rat.mul_nonneg h2 hh
  have h4 : 0 <= h*h := Rat.mul_nonneg hh hh
  have h5 : 0 <= d*h*h := by
    have hdh0 := Rat.mul_nonneg hd hh
    exact Rat.mul_nonneg hdh0 hh
  grind

-- Cauchy's exact norm-product identity, used with the supporting half-plane.
theorem norm_product (a b x y : Rat) :
    normSq (realProd a b x y) (imagProd a b x y) =
      normSq a b * normSq x y := by
  unfold normSq realProd imagProd
  grind

end OneSidedEuler64

#print axioms OneSidedEuler64.radial_identity
#print axioms OneSidedEuler64.radial_lower
#print axioms OneSidedEuler64.peak_denominator
#print axioms OneSidedEuler64.peak_numerator
#print axioms OneSidedEuler64.persistent_peak
#print axioms OneSidedEuler64.disk_support_identity
#print axioms OneSidedEuler64.squared_perturbation

#print axioms OneSidedEuler64.near_radial_bound
#print axioms OneSidedEuler64.norm_product
