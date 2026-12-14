import Std

/-!
Independent scalar consequences of the determinant exponent in the
Agent 59 proof of MO 414963. The polynomial-operator determinant argument
is checked separately in the accompanying mathematical review; this file
kernel-checks the floor/sign bookkeeping used at its final step.
-/
namespace SternAgent74

def signExponent (r : Nat) : Nat := (r + 1) / 2 + r - r / 3

def twoExponent (r : Nat) : Nat := r / 3 + 1

theorem signExponent_period12 (r : Nat) :
    signExponent (r + 12) = signExponent r + 14 := by
  simp [signExponent]
  omega

theorem twoExponent_period12 (r : Nat) :
    twoExponent (r + 12) = twoExponent r + 4 := by
  simp [twoExponent]
  omega

theorem twoExponent_source_form (r : Nat) :
    twoExponent r = (r + 3) / 3 := by
  simp [twoExponent]

theorem sign_pattern_first_twelve :
    [signExponent 1 % 2, signExponent 2 % 2, signExponent 3 % 2,
     signExponent 4 % 2, signExponent 5 % 2, signExponent 6 % 2,
     signExponent 7 % 2, signExponent 8 % 2, signExponent 9 % 2,
     signExponent 10 % 2, signExponent 11 % 2, signExponent 12 % 2]
      = [0, 1, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0] := by
  decide

end SternAgent74
