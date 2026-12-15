import Std.Tactic

namespace PoleJet13

/-- Scalar bound on the loss from a prefix-loop run. -/
theorem prefixLoss (p m j s : Nat) (hm : m ≤ j + s) :
    min p m ≤ j + min p s := by
  by_cases h : p ≤ s
  · rw [Nat.min_eq_left h]
    have h1 := Nat.min_le_left p m
    omega
  · have hs : s ≤ p := by omega
    rw [Nat.min_eq_right hs]
    have h1 := Nat.min_le_right p m
    omega

/-- Runs after the initial consecutive loop block pay the entire reward. -/
theorem afterPrefix (p m charge : Nat) (h : m ≤ charge) :
    min p m ≤ charge :=
  Nat.le_trans (Nat.min_le_right p m) h

/-- A prefix label with nonpositive loss needs no debit. -/
theorem noDebit (p m j B : Nat) (h : min p m ≤ j) :
    min p m ≤ B+j := by omega

/-- If the maximum mex is below p, the exponent grows by p-m.
    A nonnegative earlier exponent therefore forces m >= p-K. -/
theorem tierShape (p m K : Nat) (ep em : Int)
    (h : ep = em + (p : Int) - (m : Int))
    (h0 : 0 ≤ em) (h1 : ep ≤ (K : Int)) :
    p ≤ m+K := by omega

/-- For a penultimate run and a final singleton, missing penalties at
    every tier p>=2 sum to three. -/
theorem twoMissing (p : Nat) (h : 2 ≤ p) :
    min p 1 + min p 2 = 3 := by
  have h1 : 1 ≤ p := by omega
  rw [Nat.min_eq_right h1, Nat.min_eq_right h]

/-- At p=1 the two missing penalties plus any one extra unit are three. -/
theorem twoMissingOne (extra : Nat) (h : 1 ≤ extra) :
    3 ≤ min 1 1 + min 1 2 + extra := by
  have h0 : min (1 : Nat) 1 + min 1 2 = 2 := by decide
  omega

end PoleJet13

#print axioms PoleJet13.prefixLoss
#print axioms PoleJet13.afterPrefix
#print axioms PoleJet13.noDebit
#print axioms PoleJet13.tierShape
#print axioms PoleJet13.twoMissing
#print axioms PoleJet13.twoMissingOne
