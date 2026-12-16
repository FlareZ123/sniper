import Lean

namespace NonmetabelianCycleWitnessM8

def powMod (a e m : Nat) : Nat :=
  if e = 0 then 1 % m else
    let z := powMod a (e / 2) m
    if e % 2 = 0 then (z * z) % m else ((z * z) % m * (a % m)) % m
termination_by e
decreasing_by
  omega

def geomMod (q n m : Nat) : Nat :=
  match n with
  | 0 => 0
  | n + 1 => (geomMod q n m + powMod q n m) % m

def treeWeights : List Nat := [78268, 34, 4604, 2, 5299204, 1156]
def treeGcd : Nat := treeWeights.foldl Nat.gcd 8
def lambdaModEight : Nat :=
  (((137 % 8) * powMod 55249 561 8 % 8) *
    ((2 * geomMod 55249 289 8 - geomMod 55249 17 8) % 8)) % 8

example : Nat.Prime 17 := by decide
example : Nat.Prime 55249 := by decide
example : Nat.Prime 137 := by decide
example : Nat.Prime 17 := by decide
example : 55249 % 8 = 1 := by decide
example : 17 % 8 = 1 := by decide
example : 137 % 8 = 1 := by decide
example : 137 % 17 = 1 := by decide
example : 16 ^ 17 % 137 = 1 := by decide
example : 16 ^ 1 % 137 ≠ 1 := by decide

-- Exact multiplicative orders, certified by prime-divisor tests.
example : powMod 17 1151 55249 = 1 := by decide
example : Nat.Prime 1151 := by decide
example : powMod 17 1 55249 ≠ 1 := by decide
example : powMod 55249 17 137 = 1 := by decide
example : Nat.Prime 17 := by decide
example : powMod 55249 1 137 ≠ 1 := by decide
example : powMod 137 1 17 = 1 := by decide
example : powMod 55249 2 17 = 1 := by decide
example : Nat.Prime 2 := by decide
example : powMod 55249 1 17 ≠ 1 := by decide
example : powMod 137 4604 55249 = 1 := by decide
example : Nat.Prime 2 := by decide
example : powMod 137 2302 55249 ≠ 1 := by decide
example : Nat.Prime 1151 := by decide
example : powMod 137 4 55249 ≠ 1 := by decide
example : powMod 17 68 137 = 1 := by decide
example : Nat.Prime 2 := by decide
example : powMod 17 34 137 ≠ 1 := by decide
example : Nat.Prime 17 := by decide
example : powMod 17 4 137 ≠ 1 := by decide

example : ∀ w ∈ treeWeights, w % 2 = 0 := by decide
example : treeGcd = 2 := by decide
example : geomMod 55249 289 8 = 1 := by decide
example : geomMod 55249 17 8 = 1 := by decide
theorem lambda_mod_eight : lambdaModEight = 1 := by decide
#print axioms lambda_mod_eight

end NonmetabelianCycleWitnessM8
