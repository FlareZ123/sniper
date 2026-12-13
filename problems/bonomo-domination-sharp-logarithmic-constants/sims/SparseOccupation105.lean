import Lean
import Std
namespace SparseOccupation105

-- The integrated strip kernel, for nonnegative rational arguments.
def K (x b : Rat) : Rat := if x ≤ b then x*x/2 else x*b-b*b/2

theorem K_sym (x b : Rat) : K x b + K b x = x*b := by
  unfold K
  split <;> split <;> grind

theorem K_monotone_second (x b c : Rat) (_hx : 0 ≤ x)
    (_hb : 0 ≤ b) (hbc : b ≤ c) : K x b ≤ K x c := by
  unfold K
  split <;> split
  · grind
  · grind
  · have h1 := Rat.mul_nonneg (show 0 ≤ x-b by grind) (show 0 ≤ x-b by grind)
    grind
  · have h1 := Rat.mul_nonneg (show 0 ≤ c-b by grind) (show 0 ≤ 2*x-b-c by grind)
    grind

-- Monotone pair of degree-elevated renewal kernels. The coefficients a,b
-- satisfy b<=0 and a+b>=0; hi is an upper bound and lo a lower bound.
theorem pair_upper (a b p q hi lo : Rat)
    (hb : b ≤ 0) (hab : 0 ≤ a+b) (hp : p ≤ hi)
    (hpq : p ≤ q) (hl : lo ≤ q) :
    a*p+b*q ≤ a*hi+b*(if lo ≤ hi then hi else lo) := by
  have ha : 0 ≤ a := by grind
  by_cases h : lo ≤ hi
  · simp only [ite_eq_left h]
    have h1 := Rat.mul_le_mul_of_nonneg_left hp hab
    have h2 := Rat.mul_le_mul_of_nonneg_left hpq (show 0 ≤ -b by grind)
    grind
  · have h' : hi ≤ lo := by grind
    simp only [ite_eq_right h]
    have h1 := Rat.mul_le_mul_of_nonneg_left hp ha
    have h2 := Rat.mul_le_mul_of_nonneg_left hl (show 0 ≤ -b by grind)
    grind

-- The symmetrized inequality is D+c*D^2/2<=1. It implies the
-- rational form of the root bound using any u>=0 with u^2=1+2c.
theorem symmetrized_root (c D u : Rat)
    (_hc : 0 ≤ c) (hD : 0 ≤ D) (hu : 1 ≤ u)
    (hu2 : u*u = 1+2*c) (h : D+c*D*D/2 ≤ 1) :
    (1+u)*D ≤ 2 := by
  by_cases hgood : (1+u)*D ≤ 2
  · exact hgood
  · have hbad : 0 < (1+u)*D-2 := by grind
    have hnon := Rat.mul_nonneg (show 0 ≤ u-1 by grind) hD
    have hp := Rat.mul_pos hbad (show 0 < 2+(u-1)*D by grind)
    have he : ((1+u)*D-2)*(2+(u-1)*D) = 4*(D+c*D*D/2-1) := by grind
    grind

#print axioms K_sym
#print axioms K_monotone_second
#print axioms pair_upper
#print axioms symmetrized_root
end SparseOccupation105
