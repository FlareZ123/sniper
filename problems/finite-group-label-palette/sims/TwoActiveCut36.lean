import Lean

/-! Finite residue identities for the two-active-comparison three-cut theorem.
    The graph decomposition and disjoint-pair selection are proved in the note. -/
namespace TwoActiveCut36
abbrev R := Fin 4
def bit (b : Bool) : R := if b then 1 else 0
def lo (x : R) : Bool := x.val % 2 == 1
def hi (x : R) : Bool := x.val / 2 == 1
def signed (s : Bool) (x : R) : R := if s then x else 0-x

theorem pair_sign_even : ∀ a b : Bool, (a ^^ b) = false → a = b := by decide
theorem pair_sign_odd : ∀ a b : Bool, (a ^^ b) = true → a = !b := by decide

theorem both_pair_signs_span : ∀ s : Bool, ∀ u v : R,
    lo u = lo v → ∃ k : R, ∃ t : Bool,
      u = k + bit t ∧ v = signed s k + signed (!s) (bit t) := by decide

theorem pair_private_span : ∀ s row : Bool, ∀ u v : R,
    lo u = lo v → ∃ k : R, ∃ t : Bool,
      u = k + (if row then 2*bit t else 0) ∧
      v = signed s k + (if row then 0 else 2*bit t) := by decide

theorem three_binary_sum : ∀ k : R, ∃ a b c : Bool,
    bit a + bit b + bit c = k := by decide

theorem private_two_toggle : ∀ p : Bool, ∃ a b c a' b' c' : Bool,
    a ^^ b ^^ c = p ∧ a' ^^ b' ^^ c' = p ∧ c=c' ∧
    bit a + bit b + 2 = bit a' + bit b' := by decide

def forcedBit (p : Bool) (r : R) : Bool := p ^^ lo r
def contrast (p q : Bool) (r s : R) : Bool :=
    hi (r + bit (forcedBit p r)) ^^ hi (s + bit (forcedBit q s))

theorem private_toggle_contrast : ∀ p q : Bool, ∀ r s : R,
    contrast p q (r+2) s = !(contrast p q r s) ∧
    contrast p q r (s+2) = !(contrast p q r s) := by decide

theorem opposite_pair_toggle : ∀ p q : Bool, ∀ r s : R,
    contrast p q (r+1+1) (s+1-1) = !(contrast p q r s) := by decide

theorem forced_lows : ∀ p : Bool, ∀ r : R,
    lo (r+bit (forcedBit p r)) = p := by decide

theorem matching_target_difference : ∀ a b q : Bool,
    bit (!a) + 2*bit (a^^q) - (bit b + 2*bit (b^^q)) =
      (if a=b then (if a then 3 else 1) else 2 : R) := by decide

#print axioms pair_sign_even
#print axioms pair_sign_odd
#print axioms both_pair_signs_span
#print axioms pair_private_span
#print axioms three_binary_sum
#print axioms private_two_toggle
#print axioms private_toggle_contrast
#print axioms opposite_pair_toggle
#print axioms forced_lows
#print axioms matching_target_difference
end TwoActiveCut36
