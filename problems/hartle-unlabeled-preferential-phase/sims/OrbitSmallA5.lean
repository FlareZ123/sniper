import Std
namespace OrbitSmallA5

-- The chosen discount exponent lies between a/2 and a.
theorem exponentRange (a s : Rat) (ha : 0 < a) (hmax : a <= 1/4096)
    (hs : s = a*(1-2048*a)) : a/2 <= s /\ s < a := by
  have h1 := Rat.mul_nonneg (by grind : 0 <= a) (by grind : 0 <= 1/2-2048*a)
  have h2 := Rat.mul_pos ha (by grind : 0 < 2048*a)
  grind

-- The weighted failure bound is at least 1/2 for the chosen block size.
theorem remainingMass (a m : Rat) (ham : a*m <= 1/136) :
    1/2 <= 1-68*a*m := by grind

-- Bernoulli lower bound plus the floor-size estimate give a strict mean > 1.
theorem blockMeanMargin (a m : Rat) (ham : 1/272 <= a*m) :
    1 < (1/4)*(1+1024*a*m) := by grind

-- Cross-multiplied uniform beta-tail bound for 1 <= b <= 2.
theorem betaTailBound (b g : Rat) (hb : 1 <= b) (hB : b <= 2) (hg : 0 <= g) :
    4*b*(1+g) <= 8*(2*b+g) := by
  have h := Rat.mul_nonneg (by grind : 0 <= 2-b) hg
  grind

-- Finite geometric tail bound used for the upper DP resolvent.
theorem geometricMargin (a : Rat) (_ha : 0 <= a) (hA : a <= 1/8) :
    1/2 <= 1-4*a := by grind

#print axioms exponentRange
#print axioms remainingMass
#print axioms blockMeanMargin
#print axioms betaTailBound
#print axioms geometricMargin
end OrbitSmallA5
