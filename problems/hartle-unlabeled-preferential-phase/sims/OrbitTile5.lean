import Std
namespace OrbitTile5

-- Recurrence for S_y^2*(y+c), c=4/15. Nonpositive for y>=3.
theorem gammaCorrection (y : Rat) :
  (y+1/2)^2*(y+1+4/15)-(y+1)^2*(y+4/15)=(3-y)/60 := by grind

theorem gammaCorrectionNonpositive (y : Rat) (h : 3 ≤ y) :
  (y+1/2)^2*(y+1+4/15) ≤ (y+1)^2*(y+4/15) := by
  have h' := gammaCorrection y
  grind

-- A positive characteristic root of the common-depth tile recurrence.
theorem tileRoot (A B r : Rat) (_hA : 0 < A) (hB : 0 < B)
    (hr : 0 < r) (hs : 1 < A+B) (he : r*r=A*r+B) : 1 < r := by
  have hp : 0 < r*(r-A) := by grind
  have hrA : A < r := by
    by_cases hn : A < r
    · exact hn
    · have h := Rat.mul_nonneg (by grind : 0 ≤ r) (by grind : 0 ≤ A-r)
      grind
  by_cases hn : 1 < r
  · exact hn
  · have h1 := Rat.mul_nonneg (by grind : 0 ≤ 1-r) (by grind : 0 ≤ r-A)
    grind

-- Interval multiplication of nonnegative numerator factors.
theorem productLower (r R v V : Rat) (hr : 0 ≤ r) (hv : 0 ≤ v)
    (hR : r ≤ R) (hV : v ≤ V) : r*v ≤ R*V := by
  have h1 := Rat.mul_nonneg hr (by grind : 0 ≤ V-v)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ V) (by grind : 0 ≤ R-r)
  grind

-- Cross-multiplied monotonicity of the survival increment factor.
theorem incrementMono (y Y j : Rat) (hy : y ≤ Y) (hj : 0 ≤ j) :
    (2*y+j)*2*(Y+j+1) ≤ (2*Y+j)*2*(y+j+1) := by
  have h := Rat.mul_nonneg (by grind : 0 ≤ Y-y) (by grind : 0 ≤ j+2)
  grind

#print axioms gammaCorrection
#print axioms gammaCorrectionNonpositive
#print axioms tileRoot
#print axioms productLower
#print axioms incrementMono
end OrbitTile5
