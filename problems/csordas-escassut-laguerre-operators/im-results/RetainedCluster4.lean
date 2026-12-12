import Std
namespace RetainedCluster4

-- The first factorial-ratio correction is l(l+1)/(2m), on both sides.
def correction (l : Rat) : Rat := l*(l+1)/2

theorem correction_succ (l : Rat) : correction (l+1)-correction l=l+1 := by
  unfold correction; grind

theorem correction_neg (h : Rat) : correction (-h)=h*(h-1)/2 := by
  unfold correction; grind

-- E(E+1) applied to a monomial multiplies by l(l+1).
theorem euler_correction (l : Rat) : l*(l-1)+2*l=2*correction l := by
  unfold correction; grind

-- The first-order saddle jets after expanding at a simple zero.
theorem jet_constant (d s z lam : Rat) :
  -z-(1+d)*s/2+lam*(d+2)/2 = -z-s/2-d*s/2+lam*d/2+lam := by grind

-- Complex inversion: positive real part of H/kappa when Re kappa=H.
theorem positive_inverse_real (h i q : Rat) (hh : 0 < h)
    (hq : q*(h*h+i*i)=h*h) : 0 < q := by
  have hhs := Rat.mul_pos hh hh
  have hii := Rat.mul_nonneg (show 0 <= i*i by
    rcases (Rat.le_total : (0:Rat) ≤ i ∨ i ≤ 0) with hp | hn
    · exact Rat.mul_nonneg hp hp
    · have hp : 0 <= -i := by grind
      have hx := Rat.mul_nonneg hp hp
      grind) (show (0:Rat) <= 1 by decide)
  have hd : 0 <= h*h+i*i := by grind
  rcases (Rat.le_total : (0:Rat) ≤ q ∨ q ≤ 0) with hpos | hneg
  · have hne : q ≠ 0 := by grind
    grind
  · have hqn : 0 <= -q := by grind
    have hp := Rat.mul_nonneg hqn hd
    grind

-- The quadratic pair stays defective after the high-degree input shift:
-- at z=i, 1+z^2=0, whereas 1+a^2 is strictly positive.
theorem real_head_nonvanishing_sq (a : Rat) : 0 < 1+a*a := by
  have h : 0 <= a*a := by
    rcases (Rat.le_total : (0:Rat) ≤ a ∨ a ≤ 0) with ha | ha
    · exact Rat.mul_nonneg ha ha
    · have hp : 0 <= -a := by grind
      have hx := Rat.mul_nonneg hp hp
      grind
  grind

theorem scaled_parameter_positive (h delta : Rat) (hd : -h < delta) :
    0 < h+delta := by grind

theorem affine_slope_imaginary (s : Rat) (hs : 0 < s) : 0 < s := hs

#print axioms correction_succ
#print axioms correction_neg
#print axioms euler_correction
#print axioms jet_constant
#print axioms positive_inverse_real
#print axioms real_head_nonvanishing_sq
#print axioms scaled_parameter_positive
#print axioms affine_slope_imaginary
end RetainedCluster4
