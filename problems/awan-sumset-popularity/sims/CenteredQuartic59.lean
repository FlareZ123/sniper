import Std

namespace CenteredQuartic59

def scaledB (a : Int) : Int := 16 * (a+1) * (a+2) * (a+3) * (a+4)

def quartic (x y z : Int) : Int :=
  3*x^4 + 12*x^2*y^2 + 2*y^4 + z^4 - 30*x^2 - 20*y^2 - 10*z^2 + 36

theorem single_binomial (a : Int) :
    scaledB a = (2*a+5)^4 - 10*(2*a+5)^2 + 9 := by
  unfold scaledB
  grind

theorem centered_reduction (c d z : Int) :
    scaledB (c+d) + scaledB (c-d) + scaledB c + scaledB z =
      quartic (2*c+5) (2*d) (2*z+5) := by
  unfold scaledB quartic
  grind

theorem shifted_quadratic (x y z : Int) :
    quartic x y z + 24 =
      3*(x^2-1)^2 + 12*(x^2-1)*(y^2-2) + 2*(y^2-2)^2 + (z^2-5)^2 := by
  unfold quartic
  grind

theorem norm_x (x y z : Int) :
    2*(y^2+3*x^2-5)^2 + (z^2-5)^2 = quartic x y z + 15*(x^2-1)^2 + 24 := by
  unfold quartic
  grind

theorem norm_y (x y z : Int) :
    3*(x^2+2*y^2-5)^2 + (z^2-5)^2 = quartic x y z + 10*(y^2-2)^2 + 24 := by
  unfold quartic
  grind

-- At a critical point with both x,y nonzero, the squared coordinates
-- solve X+2Y=5 and 3X+Y=5. This checks the linear elimination.
theorem critical_both (X Y : Int) (h1 : X+2*Y=5) (h2 : 3*X+Y=5) : X=1 ∧ Y=2 := by omega

def squaredQuartic (X Y Z : Int) : Int :=
  3*X^2 + 12*X*Y + 2*Y^2 + Z^2 - 30*X - 20*Y - 10*Z + 36

-- Exact critical-value bound at the enumerated squared coordinates.
theorem critical_value (X Y Z : Int)
    (hxy : (X=0 ∧ Y=0) ∨ (X=5 ∧ Y=0) ∨ (X=0 ∧ Y=5) ∨ (X=1 ∧ Y=2))
    (hz : Z=0 ∨ Z=5) : squaredQuartic X Y Z ≤ 36 := by
  rcases hxy with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
    rcases hz with rfl | rfl <;> decide

theorem no_positive_critical_level (D X Y Z : Int) (hd : D > 0)
    (hxy : (X=0 ∧ Y=0) ∨ (X=5 ∧ Y=0) ∨ (X=0 ∧ Y=5) ∨ (X=1 ∧ Y=2))
    (hz : Z=0 ∨ Z=5) : squaredQuartic X Y Z ≠ 384*D := by
  have h := critical_value X Y Z hxy hz
  omega

-- The exact rational elimination identities for the top-form gradient.
-- These are polynomial identities, valid over any commutative ring.
theorem top_elimination1 (X Y : Int) : 3*(X+2*Y)-(3*X+Y)=5*Y := by omega
theorem top_elimination2 (X Y : Int) : 2*(3*X+Y)-(X+2*Y)=5*X := by omega

-- Positive orthant monotonicity, proved from the differences in the
-- squared-coordinate polynomial, not a numerical derivative check.
theorem diff_x (X X' Y Z : Int) :
    squaredQuartic X' Y Z - squaredQuartic X Y Z =
      3*(X'-X)*(X'+X+4*Y-10) := by
  unfold squaredQuartic
  grind

theorem diff_y (X Y Y' Z : Int) :
    squaredQuartic X Y' Z - squaredQuartic X Y Z =
      2*(Y'-Y)*(Y'+Y+6*X-10) := by
  unfold squaredQuartic
  grind

theorem diff_z (X Y Z Z' : Int) :
    squaredQuartic X Y Z' - squaredQuartic X Y Z =
      (Z'-Z)*(Z'+Z-10) := by
  unfold squaredQuartic
  grind

theorem monotone_x (X X' Y Z : Int) (hx : X≥25) (hxx : X'>X) (hy : Y≥0) :
    squaredQuartic X' Y Z > squaredQuartic X Y Z := by
  have h1 : X'-X>0 := by omega
  have h2 : X'+X+4*Y-10>0 := by omega
  have h3 := Int.mul_pos h1 h2
  have h4 := diff_x X X' Y Z
  grind

theorem monotone_y (X Y Y' Z : Int) (hx : X≥25) (hy : Y≥0) (hyy : Y'>Y) :
    squaredQuartic X Y' Z > squaredQuartic X Y Z := by
  have h1 : Y'-Y>0 := by omega
  have h2 : Y'+Y+6*X-10>0 := by omega
  have h3 := Int.mul_pos h1 h2
  have h4 := diff_y X Y Y' Z
  grind

theorem monotone_z (X Y Z Z' : Int) (hz : Z≥25) (hzz : Z'>Z) :
    squaredQuartic X Y Z' > squaredQuartic X Y Z := by
  have h1 : Z'-Z>0 := by omega
  have h2 : Z'+Z-10>0 := by omega
  have h3 := Int.mul_pos h1 h2
  have h4 := diff_z X Y Z Z'
  grind

#print axioms centered_reduction
#print axioms norm_x
#print axioms norm_y
#print axioms no_positive_critical_level
#print axioms top_elimination1
#print axioms top_elimination2
#print axioms monotone_x
#print axioms monotone_y
#print axioms monotone_z
end CenteredQuartic59
