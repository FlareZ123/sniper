import Std

namespace ForestTieShift75

/-- The cut exponent when `count` equal-weight tied leaves are deleted
on the tail side. The tree-specific derivation is recorded in the
corresponding intermediate result note. -/
def cutExponent (base shift : Int) (count : Nat) : Int :=
  base - shift * (count : Int)

/-- Changing the number of deleted tied leaves changes a cut exponent by
exactly the common shift times the change in count. -/
theorem cutExponent_change (base shift : Int) (a b : Nat) :
    cutExponent base shift a - cutExponent base shift b =
      shift * ((b : Int) - (a : Int)) := by
  simp [cutExponent, sub_eq_add_neg, mul_sub, add_assoc, add_comm, add_left_comm]

/-- Any divisor of the common shift divides every difference between cut
exponents arising from different tied-leaf choices. -/
theorem dvd_cutExponent_change {p : Int} (base shift : Int) (a b : Nat)
    (h : p ∣ shift) :
    p ∣ cutExponent base shift a - cutExponent base shift b := by
  rw [cutExponent_change]
  rcases h with ⟨c, hc⟩
  rw [hc]
  exact ⟨c * ((b : Int) - (a : Int)), by simp [mul_assoc]⟩

end ForestTieShift75
