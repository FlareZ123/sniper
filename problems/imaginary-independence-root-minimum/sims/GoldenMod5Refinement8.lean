import Std

namespace GoldenMod5Refinement8

def mod5 (n : Nat) : Nat := n % 5

def shoreValue (q : Nat) : Nat := 2^12 + 2^q - 1

def shoreDerivative (q : Nat) : Nat := 12 * 2^11 + q * 2^(q - 1)

def mAtOne (q : Nat) : Nat := (5 - mod5 (shoreValue q)) % 5

def mAtMinusOne : Nat := 1

def mPrimeAtOne (q : Nat) : Nat := (5 - mod5 (shoreDerivative q)) % 5

def mPrimeAtMinusOne : Nat := 0

def evenResidue (q : Nat) : Nat := mod5 ((mAtOne q + mAtMinusOne) * 3)

def oddResidue (q : Nat) : Nat := mod5 ((mAtOne q + 4) * 3)

def evenWeightResidue (q : Nat) : Nat :=
  mod5 ((mPrimeAtOne q + 5 - mPrimeAtMinusOne) * 3)

def oddWeightResidue (q : Nat) : Nat :=
  mod5 ((mPrimeAtOne q + mPrimeAtMinusOne) * 3)

def roundUp (lower residue : Nat) : Nat :=
  lower + mod5 (residue + 5 - mod5 lower)

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

theorem q7_residues :
    evenResidue 7 = 4 ∧ oddResidue 7 = 3 ∧
    evenWeightResidue 7 = 3 ∧ oddWeightResidue 7 = 3 := by
  decide

theorem q8_residues :
    evenResidue 8 = 0 ∧ oddResidue 8 = 4 ∧
    evenWeightResidue 8 = 0 ∧ oddWeightResidue 8 = 0 := by
  decide

theorem q7_rounding :
    roundUp 18 4 = 19 ∧ roundUp 17 3 = 18 ∧
    roundUp 54 3 = 58 ∧ roundUp 49 3 = 53 := by
  decide

theorem q8_rounding :
    roundUp 33 0 = 35 ∧ roundUp 25 4 = 29 ∧
    roundUp 104 0 = 105 ∧ roundUp 85 0 = 85 := by
  decide

theorem q7_aggregate :
    roundUp 18 4 + roundUp 17 3 = 37 ∧
    roundUp 54 3 + roundUp 49 3 = 111 := by
  decide

theorem q8_aggregate :
    roundUp 33 0 + roundUp 25 4 = 64 ∧
    roundUp 104 0 + roundUp 85 0 = 190 := by
  decide

theorem triangle_moment_thresholds :
    choose2 5 >= 9 ∧ choose2 4 < 9 ∧
    choose2 7 >= 19 ∧ choose2 6 < 19 := by
  decide

#print axioms q7_residues
#print axioms q8_residues
#print axioms q7_rounding
#print axioms q8_rounding
#print axioms q7_aggregate
#print axioms q8_aggregate
#print axioms triangle_moment_thresholds

end GoldenMod5Refinement8
