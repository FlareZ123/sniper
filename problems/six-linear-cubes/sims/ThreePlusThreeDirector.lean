import Std

/-!
A fixed nonpaired 3-positive/3-negative direction for the six-linear-cubes
problem. The four moment checks are exactly the coefficients in the binomial
expansion of the six affine cubes. The final polynomial identity follows
from these checks by expansion; the scaling family is the homogeneity of the
same four moments.
-/
namespace SixLinearCubesThreePlusThree

def slopes : List Int := [5, 3, 36, -32, -6, -24]
def intercepts : List Int := [3, -35, -182, 159, 4, 127]

def slopeCubeSum : Int :=
  5^3 + 3^3 + 36^3 + (-32)^3 + (-6)^3 + (-24)^3

def linearMoment : Int :=
  5^2*3 + 3^2*(-35) + 36^2*(-182) + (-32)^2*159 + (-6)^2*4 + (-24)^2*127

def quadraticMoment : Int :=
  5*3^2 + 3*(-35)^2 + 36*(-182)^2 + (-32)*159^2 + (-6)*4^2 + (-24)*127^2

def constantTerm : Int :=
  3^3 + (-35)^3 + (-182)^3 + 159^3 + 4^3 + 127^3

theorem slopeCubeSum_zero : slopeCubeSum = 0 := by decide
theorem linearMoment_zero : linearMoment = 0 := by decide
theorem quadraticMoment_zero : quadraticMoment = 0 := by decide
theorem constantTerm_exact : constantTerm = -3290 := by decide
theorem exceptional_residue : (-3290 : Int) % 9 = 4 := by decide

theorem slopes_nonzero : ∀ a ∈ slopes, a ≠ 0 := by decide
theorem slopes_three_positive : (slopes.filter (fun a => 0 < a)).length = 3 := by decide
theorem slopes_three_negative : (slopes.filter (fun a => a < 0)).length = 3 := by decide
theorem no_opposite_slopes : ∀ a ∈ slopes, ∀ b ∈ slopes, a ≠ -b := by decide

theorem exceptional_local_profile :
    (5 : Int) % 3 = 2 ∧ (-32 : Int) % 3 = 1 ∧
    (3 : Int) % 3 = 0 ∧ (36 : Int) % 3 = 0 ∧
    (-6 : Int) % 3 = 0 ∧ (-24 : Int) % 3 = 0 ∧
    (-27 : Int) % 27 = 0 ∧ (3 : Int) % 9 ≠ 0 := by decide

#print axioms slopeCubeSum_zero
#print axioms linearMoment_zero
#print axioms quadraticMoment_zero
#print axioms constantTerm_exact
#print axioms exceptional_residue
#print axioms slopes_nonzero
#print axioms slopes_three_positive
#print axioms slopes_three_negative
#print axioms no_opposite_slopes
#print axioms exceptional_local_profile

end SixLinearCubesThreePlusThree
