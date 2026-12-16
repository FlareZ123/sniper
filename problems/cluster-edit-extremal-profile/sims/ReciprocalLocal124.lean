import Std

namespace ReciprocalLocal124

theorem leftVertex (a l : Rat) :
    a*(l*a)+2*(l*a)*(l*a)-3*l*a*a = 2*a*a*l*(l-1) := by grind

theorem rightVertex (a l : Rat) :
    3*a*a-2*a*(l*a)+2*(l*a)*(l*a)-3*l*a*a = a*a*(l-1)*(2*l-3) := by grind

theorem vertexGap (a l : Rat) (ha : 0 < a) (hl : 2 ≤ l) :
    0 < 2*a*a*l*(l-1) ∧ 0 < a*a*(l-1)*(2*l-3) := by
  have h1 := Rat.mul_pos ha ha
  have h2 := Rat.mul_pos (by grind : 0 < l) (by grind : 0 < l-1)
  have h3 := Rat.mul_pos (by grind : 0 < l-1) (by grind : 0 < 2*l-3)
  have h4 := Rat.mul_pos (Rat.mul_pos (by grind : 0 < (2 : Rat)) h1) h2
  have h5 := Rat.mul_pos h1 h3
  grind

theorem absorbTiny (a z y : Rat) (_ha : 0 ≤ a) (hz : 0 ≤ z)
    (hz' : 2*z ≤ a) (_hy0 : 0 ≤ y) (hy : y ≤ 1) :
    z*z*z*(1-y*y) ≤ a*z*z*(1-y) := by
  have h1 := Rat.mul_nonneg hz hz
  have h2 := Rat.mul_nonneg h1 (by grind : 0 ≤ 1-y)
  have h3 := Rat.mul_nonneg hz (by grind : 0 ≤ 1-y)
  have h4 := Rat.mul_nonneg (by grind : 0 ≤ a-2*z) h2
  have h5 := Rat.mul_nonneg h3 h2
  grind

theorem leftCross (a theta iG iR : Rat) (ha : 0 ≤ a)
    (ht : theta ≤ a/1000) (hG : 0 ≤ iG) (hR : 0 ≤ iR) :
    (7/2 : Rat)*a*(iG+iR) ≤ (4*a-17*theta)*iG-5*theta*iR+4*a*iR := by
  have h1 := Rat.mul_nonneg (by grind : 0 ≤ a/2-17*theta) hG
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ a/2-5*theta) hR
  grind

theorem exceptionalReserve (a z r gamma iR : Rat) (ha : 0 ≤ a)
    (hr : 0 ≤ r) (hz : 16*a*z ≤ gamma) (hi : iR ≤ 2*z*r) :
    4*a*iR ≤ gamma*r/2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hi (by grind : 0 ≤ 4*a)
  have h2 := Rat.mul_le_mul_of_nonneg_right hz hr
  grind

theorem rightPath (a theta z dx dsP dxP : Rat) (ha : 0 ≤ a)
    (_ht0 : 0 ≤ theta) (ht : theta ≤ a/1000) (hz : 0 ≤ z)
    (hX : 0 ≤ dx) (hX' : dx ≤ 8*theta*z)
    (hS : dsP ≤ -2*a*a) (hP : dxP ≤ 4*a) :
    dsP*z+dxP*dx ≤ -a*a*z := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hS hz
  have h2 := Rat.mul_le_mul_of_nonneg_right hP hX
  have h3 := Rat.mul_le_mul_of_nonneg_left hX' (by grind : 0 ≤ 4*a)
  have h4 := Rat.mul_nonneg (by grind : 0 ≤ a-32*theta) (Rat.mul_nonneg ha hz)
  grind

theorem rightCross (a theta z I : Rat) (ha : 0 ≤ a)
    (ht0 : 0 ≤ theta) (ht : theta ≤ a/1000) (hz : 0 ≤ z)
    (hi : I ≤ 3*theta*z) : 5*theta*I ≤ a*a*z := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hi (by grind : 0 ≤ 5*theta)
  have h2 := Rat.mul_nonneg (by grind : 0 ≤ a-15*theta) (Rat.mul_nonneg ht0 hz)
  have h3 := Rat.mul_nonneg (by grind : 0 ≤ a-theta) (Rat.mul_nonneg ha hz)
  grind

#print axioms leftVertex
#print axioms rightVertex
#print axioms vertexGap
#print axioms absorbTiny
#print axioms leftCross
#print axioms exceptionalReserve
#print axioms rightPath
#print axioms rightCross
end ReciprocalLocal124
