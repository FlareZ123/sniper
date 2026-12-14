import Std

/-!
Independent scalar consequences of the determinant exponent in the
Agent 59 proof of MO 414963. The polynomial-operator determinant argument
is checked separately in the accompanying mathematical review; this file
kernel-checks the floor/sign bookkeeping and the fixed-index count used in
its final step.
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

/-- Fixed monomial indices t <= r with t congruent to r mod 3 are in explicit
    bijection with k <= r/3, via t = r mod 3 + 3*k. -/
def ResidueIndex (r : Nat) :=
  {t : Fin (r + 1) // Nat.mod t.val 3 = Nat.mod r 3}

def residueIndexForward (r : Nat) (t : ResidueIndex r) : Fin (r / 3 + 1) :=
  ⟨t.val.val / 3, by omega⟩

def residueIndexInverse (r : Nat) (k : Fin (r / 3 + 1)) : ResidueIndex r := by
  have hdiv : r % 3 + 3 * (r / 3) = r := Nat.mod_add_div r 3
  have hmod : r % 3 < 3 := Nat.mod_lt _ (by decide)
  refine ⟨⟨r % 3 + 3 * k.val, ?_⟩, ?_⟩
  · omega
  · change (r % 3 + 3 * k.val) % 3 = r % 3
    rw [Nat.add_mod]
    simp

theorem residueIndex_left_inverse (r : Nat) (k : Fin (r / 3 + 1)) :
    residueIndexForward r (residueIndexInverse r k) = k := by
  apply Fin.ext
  change (r % 3 + 3 * k.val) / 3 = k.val
  rw [Nat.add_mul_div_left (r % 3) k.val (by decide)]
  have hmod : r % 3 < 3 := Nat.mod_lt _ (by decide)
  simp [Nat.div_eq_of_lt hmod]

theorem residueIndex_right_inverse (r : Nat) (t : ResidueIndex r) :
    residueIndexInverse r (residueIndexForward r t) = t := by
  apply Subtype.ext
  apply Fin.ext
  change r % 3 + 3 * (t.val.val / 3) = t.val.val
  have hdiv : t.val.val % 3 + 3 * (t.val.val / 3) = t.val.val := Nat.mod_add_div _ 3
  have hres : t.val.val % 3 = r % 3 := t.property
  omega

end SternAgent74
