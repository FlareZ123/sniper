import Lean

namespace WeightedCircle12

/-- One oriented cyclic gap under the midpoint shear. -/
theorem shearTerm (g d j h : Rat) :
  ((g+(h-j)*d)^2)/2 + 2*j*d*(g+(h-j)*d) =
  g^2/2 + (h+j)*d*g + (h^2-j^2)*d^2 - (h-j)^2*d^2/2 := by
  grind

/-- Opposite gaps, related by reflection of the active rotation prefix. -/
theorem reflectionPair (g d j h k : Rat) :
  ((g+(j+h)*d) + (g+((k-h)+(k-j))*d))/2 = g+k*d := by
  grind

/-- The cubic fragmentation identity. -/
theorem splitCubic (a b : Rat) :
  (a+b)*((a+b)^2-a^2-b^2) = 2*((a+b)^3-a^3-b^3)/3 := by
  grind

/-- Normalized margin when the capped prefix is at most 2/3 of the layers.
    Here u=1/q, v=m/q, h=G_m, z=(m-1)*delta/2. -/
theorem smallPrefixMargin (u v h z : Rat)
    (hu : 0 < u) (hu2 : u <= 1/2) (hv : v <= 2/3)
    (hh : 3*u/2 <= h) (hh1 : h <= 1)
    (hz : 0 <= z) (hz2 : z <= 1/2) :
    let D := 1-u+h+z
    let M := (1-u+h)/2 + (v-u)/4 + (1-v/2)*z
    M < (2/3-u^2/6)*D := by
  dsimp
  have hprod := Rat.mul_nonneg (a := 1/2-z) (b := 1/3-v/2) (by grind) (by grind)
  have hmargin : u/3 <= 2*(1-u+h+z)/3 - ((1-u+h)/2 + (v-u)/4 + (1-v/2)*z) := by grind
  have hD : 1-u+h+z <= 5/2 := by grind
  have huu := Rat.mul_nonneg (a := u) (b := u) (by grind) (by grind)
  have hsq : 0 <= u^2 := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_left hD hsq
  have hmul2 := Rat.mul_le_mul_of_nonneg_left hu2 (show 0 <= u by grind)
  grind

/-- If the active prefix occupies more than 2/3 of the integer layers,
    v >= 2/3+u/3, and its cost coefficient is strictly below r_q. -/
theorem largePrefixCoefficient (u v : Rat)
    (hu : 0 < u) (hu2 : u <= 1/2) (hv : 2/3+u/3 <= v) :
    1-v/2 < 2/3-u^2/6 := by
  have hmul := Rat.mul_le_mul_of_nonneg_left hu2 (show 0 <= u by grind)
  grind

/-- Increasing the common base cost cannot worsen a ratio bounded by r>=1/2. -/
theorem baseCostMonotone (M D r s : Rat) (h : M <= r*D)
    (hr : 1/2 <= r) (hs : 0 <= s) : M+s/2 <= r*(D+s) := by
  have hprod := Rat.mul_nonneg (a := r-1/2) (b := s) (by grind) hs
  grind

/-- A positive increment with strictly smaller coefficient makes the bound strict. -/
theorem addCostStrict (M D r z c : Rat) (h : M <= r*D)
    (hc : c < r) (hz : 0 < z) : M+c*z < r*(D+z) := by
  have hprod := Rat.mul_pos (a := r-c) (b := z) (by grind) hz
  grind

#print axioms shearTerm
#print axioms reflectionPair
#print axioms splitCubic
#print axioms smallPrefixMargin
#print axioms largePrefixCoefficient
#print axioms baseCostMonotone
#print axioms addCostStrict

end WeightedCircle12
