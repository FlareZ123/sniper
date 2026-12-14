import Std
import Lean

namespace SchneiderJoint96

-- Algebra behind the normalized two-input determinant symbol.
theorem joint_scalar_identity (g z s gp gm : Rat)
    (hp : gp * (1 + s) = g * (1 + z))
    (hm : gm * (1 - s) = g * (1 - z)) :
    ((gp - gm) / 2) * (1 - s*s) = g * (z-s) := by
  grind

theorem gauge_scalar_identity (g z s gp gm : Rat)
    (hp : gp * (1 + s) = g * (1 + z))
    (hm : gm * (1 - s) = g * (1 - z)) :
    ((gp + gm) / 2 - g) = -s * ((gp-gm) / 2) := by
  grind

theorem coupled_square_identity (g z s gp gm : Rat)
    (hp : gp * (1 + s) = g * (1 + z))
    (hm : gm * (1 - s) = g * (1 - z)) :
    (((gp + gm) / 2 - g) + z * ((gp-gm) / 2)) * (1-s*s) =
      g * (z-s)^2 := by
  have h1 := joint_scalar_identity g z s gp gm hp hm
  have h2 := gauge_scalar_identity g z s gp gm hp hm
  grind

-- The exact identity for the bivariate volume polynomial in dimension four.
theorem volume_coefficients_four (a b c : Rat) :
    (2*a+8*b+6*c)/16 = (a+4*b+3*c)/8 := by grind

theorem af_factor_four (b : Rat) :
    1+4*b+3*b*b = (1+b)*(1+3*b) := by grind

-- A rational bound independent of square-root formalization: alpha < 7/3.
-- If alpha >= 7/3 then AF requires b >= 25/9 and Rogers--Shephard
-- requires b <= 11/4. The inequalities are incompatible.
theorem ratio_upper_seven_thirds (b c : Rat)
    (hb : 1 <= b) (haf : c <= b*b) (hrs : 1+4*b+3*c <= 35) :
    3*(1+4*b+3*c) < 28*(1+b) := by
  by_cases hn : 3*(1+4*b+3*c) < 28*(1+b)
  · exact hn
  have h0 : 28*(1+b) <= 3*(1+4*b+3*c) := Rat.not_lt.mp hn
  have h1 : b <= 11/4 := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 (show 0 <= b by grind)
  grind

-- Scaling in the four-dimensional even determinant equation is exact.
def sig2 (x y z : Rat) := x*y+x*z+y*z

theorem sig2_scale (t x y z : Rat) :
    sig2 (t*x) (t*y) (t*z) = t*t*sig2 x y z := by
  unfold sig2
  grind

theorem determinant_even_four (x y z : Rat) :
    ((1+x)*(1+y)*(1+z)+(1-x)*(1-y)*(1-z))/2 = 1+sig2 x y z := by
  unfold sig2
  grind

-- Finite bases for the all-dimensional improvement over the projection-only
-- Rogers--Shephard ratio. The large-n step is the central-binomial recurrence.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n j : Nat) : Nat := fac n / (fac j * fac (n-j))
def F3 (n : Nat) : Nat := ((List.range (n+1)).map (fun j => choose n j * 3^(min j (n-j)))).sum

theorem finite_threshold :
    F3 5 < choose 10 5 ∧ F3 6 < choose 12 6 ∧
    F3 7 < choose 14 7 ∧ F3 8 < choose 16 8 ∧
    F3 9 < choose 18 9 ∧ F3 10 < choose 20 10 ∧
    F3 11 < choose 22 11 ∧ F3 12 < choose 24 12 := by decide

theorem large_threshold_base : (choose 26 13)^2 > 12^13 := by decide

theorem dimension_four_threshold : (2 : Nat)*4+8*5*2+6*25 < 70*4 := by decide

#print axioms joint_scalar_identity
#print axioms gauge_scalar_identity
#print axioms coupled_square_identity
#print axioms volume_coefficients_four
#print axioms af_factor_four
#print axioms ratio_upper_seven_thirds
#print axioms sig2_scale
#print axioms determinant_even_four
#print axioms finite_threshold
#print axioms large_threshold_base
#print axioms dimension_four_threshold

end SchneiderJoint96
