import Std

namespace ShiftBoundaries96

-- Polynomial identities over an arbitrary commutative ring, hence also
-- over the real numbers. These are not finite samples of test points.
variable {R : Type} [Lean.Grind.CommRing R]

theorem variable_shift_identity (x y : R) :
  (17-8*x)^2 + (34+2*x-6*y)^2 + (34+2*x+6*y)^2 =
  2601+72*(x^2+y^2) := by
  grind

theorem weighted_identity (x y : R) :
  6*(2-2*x)^2 + (6+2*x-4*y)^2 + (6+2*x+4*y)^2 =
  96+32*(x^2+y^2) := by
  grind

theorem variable_shift_constancy (x y : R) (h : x^2+y^2=1) :
  ((x-4)^2+y^2)^2 + ((x+1)^2+(y-3)^2+23)^2 +
  ((x+1)^2+(y+3)^2+23)^2 = 2673 := by
  have h1 : (x-4)^2+y^2=17-8*x := by grind
  have h2 : (x+1)^2+(y-3)^2+23=34+2*x-6*y := by grind
  have h3 : (x+1)^2+(y+3)^2+23=34+2*x+6*y := by grind
  rw [h1,h2,h3,variable_shift_identity,h]
  grind

theorem weighted_constancy (x y : R) (h : x^2+y^2=1) :
  6*((x-1)^2+y^2)^2 + ((x+1)^2+(y-2)^2)^2 +
  ((x+1)^2+(y+2)^2)^2 = 128 := by
  have h1 : (x-1)^2+y^2=2-2*x := by grind
  have h2 : (x+1)^2+(y-2)^2=6+2*x-4*y := by grind
  have h3 : (x+1)^2+(y+2)^2=6+2*x+4*y := by grind
  rw [h1,h2,h3,weighted_identity,h]
  grind

def normSq (a : Int × Int) := a.1^2+a.2^2

theorem variable_shift_data :
    let p : Int × Int := (4,0)
    let q : Int × Int := (-1,3)
    let r : Int × Int := (-1,-3)
    p ≠ q ∧ p ≠ r ∧ q ≠ r ∧ normSq p ≠ normSq q ∧
    (0:Int) ≤ 23 := by decide

theorem weighted_data :
    let p : Int × Int := (1,0)
    let q : Int × Int := (-1,2)
    let r : Int × Int := (-1,-2)
    p ≠ q ∧ p ≠ r ∧ q ≠ r ∧ normSq p ≠ normSq q ∧
    (0:Int) < 6 ∧ (0:Int) < 1 := by decide

#print axioms variable_shift_identity
#print axioms weighted_identity
#print axioms variable_shift_constancy
#print axioms weighted_constancy
#print axioms variable_shift_data
#print axioms weighted_data
end ShiftBoundaries96
