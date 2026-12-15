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

def mod29 (n : Nat) : Nat := n % 29

def shoreAtMod29 (r q : Nat) : Nat :=
  mod29 ((1 + r)^12 + (1 + r)^q + 28)

def mAtMod29 (r q : Nat) : Nat :=
  mod29 (29 - shoreAtMod29 r q)

def evenWeightedResidue29 (r q : Nat) : Nat :=
  mod29 ((mAtMod29 r q + mAtMod29 ((29 - r) % 29) q) * 15)

def oddWeightedResidue29 (r q : Nat) : Nat :=
  mod29 ((mAtMod29 r q + 29 - mAtMod29 ((29 - r) % 29) q) * 15)

theorem f_roots_mod29 :
    mod29 (2^4 + 3*2^2 + 1) = 0 ∧
    mod29 (27^4 + 3*27^2 + 1) = 0 ∧
    mod29 (14^4 + 3*14^2 + 1) = 0 ∧
    mod29 (15^4 + 3*15^2 + 1) = 0 := by
  decide

theorem q7_mod29_residues :
    evenWeightedResidue29 2 7 = 16 ∧
    oddWeightedResidue29 2 7 = 15 ∧
    evenWeightedResidue29 14 7 = 26 ∧
    oddWeightedResidue29 14 7 = 20 := by
  decide

theorem q8_mod29_residues :
    evenWeightedResidue29 2 8 = 3 ∧
    oddWeightedResidue29 2 8 = 4 ∧
    evenWeightedResidue29 14 8 = 1 ∧
    oddWeightedResidue29 14 8 = 10 := by
  decide

theorem q7_mod29_crt_values :
    248 % 29 = 16 ∧ 248 % 4 = 0 ∧
    392 % 29 = 15 ∧ 392 % 8 = 0 ∧
    350056 % 29 = 26 ∧ 350056 % 196 = 0 ∧
    1665664 % 29 = 20 ∧ 1665664 % 2744 = 56 := by
  decide

theorem q8_mod29_crt_values :
    380 % 29 = 3 ∧ 380 % 4 = 0 ∧
    526 % 29 = 4 ∧ 526 % 8 = 6 ∧
    734020 % 29 = 1 ∧ 734020 % 196 = 0 ∧
    4363002 % 29 = 10 ∧ 4363002 % 2744 = 42 := by
  decide

def degreeSequenceC4MaxAux : Nat -> Nat -> Nat -> Nat
| 0, _, _ => 0
| n + 1, prev, budget =>
    let weight := 12 - (n + 1)
    (List.range (Nat.min prev budget + 1)).foldl
      (fun best d =>
        Nat.max best (weight * choose2 d + degreeSequenceC4MaxAux n d (budget - d))) 0

theorem q7_degree_sequence_c4_max :
    degreeSequenceC4MaxAux 12 7 8 = 6 := by
  decide

theorem q8_degree_sequence_c4_max :
    degreeSequenceC4MaxAux 12 8 13 = 18 := by
  decide

#print axioms q7_residues
#print axioms q8_residues
#print axioms q7_rounding
#print axioms q8_rounding
#print axioms q7_aggregate
#print axioms q8_aggregate
#print axioms triangle_moment_thresholds
#print axioms q7_degree_sequence_c4_max
#print axioms q8_degree_sequence_c4_max
#print axioms f_roots_mod29
#print axioms q7_mod29_residues
#print axioms q8_mod29_residues
#print axioms q7_mod29_crt_values
#print axioms q8_mod29_crt_values

end GoldenMod5Refinement8
