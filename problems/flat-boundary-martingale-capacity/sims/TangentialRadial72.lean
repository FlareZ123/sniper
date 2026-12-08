import Lean
import Std

/-!
Exact rational core for the antipodal radial martingale on a centrally
symmetric tangential polytope. The polar-coordinate integration and the
facet radial-projection area formula are proved analytically in the
accompanying manuscript; this file checks the barycentric split and the
exact density conversion.
-/
namespace TangentialRadial72

def wPlus (r t : Rat) : Rat := (r + t) / (2 * r)
def wMinus (r t : Rat) : Rat := (r - t) / (2 * r)

theorem weights_sum (r t : Rat) (hr : r ≠ 0) :
    wPlus r t + wMinus r t = 1 := by
  unfold wPlus wMinus
  have h2r : 2 * r ≠ 0 := by grind
  grind

theorem weights_nonneg (r t : Rat) (hr : 0 < r)
    (htlo : -r ≤ t) (hthi : t ≤ r) :
    0 ≤ wPlus r t ∧ 0 ≤ wMinus r t := by
  unfold wPlus wMinus
  have hd : 0 < 2 * r := by grind
  constructor
  · rw [Rat.div_def]
    exact Rat.mul_nonneg (by grind) (Rat.le_of_lt ((Rat.inv_pos).2 hd))
  · rw [Rat.div_def]
    exact Rat.mul_nonneg (by grind) (Rat.le_of_lt ((Rat.inv_pos).2 hd))

theorem barycentric_split (r t : Rat) (hr : r ≠ 0) :
    wPlus r t * r + wMinus r t * (-r) = t := by
  unfold wPlus wMinus
  have h2r : 2 * r ≠ 0 := by grind
  grind

-- The two antipodal contributions to a fixed endpoint add to unit radial
-- weight: (r+t)/(2r) + (r-t)/(2r) = 1.
theorem antipodal_radial_collapse (r t : Rat) (hr : r ≠ 0) :
    wPlus r t + wPlus r (-t) = 1 := by
  unfold wPlus
  have h2r : 2 * r ≠ 0 := by grind
  grind

-- Polar endpoint density rho^n/n equals (r/n) times the facet surface
-- density rho^n/r. This is the exact scalar identity behind nu=(r/n)sigma.
theorem radial_density_conversion (r rho : Rat) (n : Nat)
    (hr : r ≠ 0) (hn : (n : Rat) ≠ 0) :
    rho ^ n / (n : Rat) =
      (r / (n : Rat)) * (rho ^ n / r) := by
  have hden : r * (n : Rat) ≠ 0 := by grind
  grind

-- In arbitrary dimension d, the tangential divergence identity d V = r P
-- makes the constant-test lower bound agree with the radial construction.
theorem constant_test_matches (r V P d : Rat) (hd : d ≠ 0)
    (hdiv : d * V = r * P) (hP : P ≠ 0) :
    V / P = r / d := by
  have hdinv : d * d⁻¹ = 1 := Rat.mul_inv_cancel d hd
  have hpinv : P * P⁻¹ = 1 := Rat.mul_inv_cancel P hP
  rw [Rat.div_def, Rat.div_def]
  grind

section Icosahedron
open Lean
variable {F : Type} [Grind.Field F]

-- Exact symbolic ratio for the edge-two regular icosahedron once its
-- standard volume, area, and inradius formulas are substituted.
theorem icosahedron_capacity_ratio (sqrt5 sqrt3 : F)
    (h20 : (20:F) ≠ 0) (hs3 : sqrt3 ≠ 0) :
    ((10: F) * (3 + sqrt5) / 3) / (20 * sqrt3) =
      ((3 + sqrt5) / (2 * sqrt3)) / 3 := by
  have h20s : 20 * sqrt3 ≠ 0 := by grind
  have h2s : 2 * sqrt3 ≠ 0 := by grind
  grind

theorem icosahedron_inradius_square (sqrt5 sqrt3 : F)
    (h6 : (6:F) ≠ 0) (hs5 : sqrt5 * sqrt5 = 5) (hs3 : sqrt3 * sqrt3 = 3) :
    ((3 + sqrt5) / (2 * sqrt3)) * ((3 + sqrt5) / (2 * sqrt3)) =
      (7 + 3 * sqrt5) / 6 := by
  have hs3nz : sqrt3 ≠ 0 := by grind
  have h2s : 2 * sqrt3 ≠ 0 := by grind
  grind

end Icosahedron

#print axioms weights_sum
#print axioms weights_nonneg
#print axioms barycentric_split
#print axioms antipodal_radial_collapse
#print axioms radial_density_conversion
#print axioms constant_test_matches
#print axioms icosahedron_capacity_ratio
#print axioms icosahedron_inradius_square

end TangentialRadial72
