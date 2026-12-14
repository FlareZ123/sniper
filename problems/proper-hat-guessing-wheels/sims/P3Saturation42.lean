import Std

namespace P3Saturation42

/-- Arithmetic obstruction at total waste six. x is the smaller
endpoint waste, n the number of columns of weight three in Q,
and m the number of positive-waste columns in P. A positive-waste
row of Q needs three entries in weight-three columns; weight-four
columns can use only clean P columns and cannot contain their own index. -/
theorem noMixedSaturation (x y n m : Nat)
    (total : x + y = 6) (ord : x ≤ y) (positive : 0 < x)
    (threeCount : n = x) (needThree : 3 ≤ n)
    (fourClean : m ≤ 2) (diagonal : 6 - n ≤ m) : False := by
  omega

/-- Aggregate bound from all 36 views and six centre fibres. -/
theorem wasteBound (x y overlap : Nat)
    (capacity : 54 + 3 * (x+y) + overlap ≤ 72) :
    x+y ≤ 6 := by omega

theorem wasteSixNoOverlap (x y overlap : Nat)
    (capacity : 54 + 3 * (x+y) + overlap ≤ 72)
    (eq : x+y = 6) : overlap = 0 := by omega

/-- A tight endpoint column has four uncovered centres. The other
endpoint must provide both effective guesses on every one. -/
theorem tightColumnClean (w : Nat) (capacity : 3*4+w ≤ 12) : w = 0 := by omega

#print axioms noMixedSaturation
#print axioms wasteBound
#print axioms wasteSixNoOverlap
#print axioms tightColumnClean
end P3Saturation42
