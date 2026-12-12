import Std

namespace SniperResidue

/-- A translate of a noncongruent pair cannot lie in the zero residue class. -/
theorem residue_collision (p b₁ b₂ c : Nat)
    (hne : b₁ % p ≠ b₂ % p) :
    (c + b₁) % p ≠ 0 ∨ (c + b₂) % p ≠ 0 := by
  by_cases h₁ : (c + b₁) % p = 0
  · right
    intro h₂
    have heq : (c + b₁) % p = (c + b₂) % p := h₁.trans h₂.symm
    obtain ⟨k₁,k₂,hk⟩ := Nat.mod_eq_mod_iff.mp heq
    apply hne
    apply Nat.mod_eq_mod_iff.mpr
    exact ⟨k₁,k₂,by omega⟩
  · exact Or.inl h₁

/-- Two neighbors at distance d from t cannot both be multiples of three. -/
theorem third_class_holes (t d : Nat) (hle : d ≤ t) (hd : d % 3 ≠ 0) :
    (t-d) % 3 ≠ 0 ∨ (t+d) % 3 ≠ 0 := by
  omega

/-- On a grid with holes confined to multiples of three, a step divisible by p
but not three covers every interior grid point by a pair of available points. -/
theorem grid_neighbors (A : Nat → Prop) (a b p t d : Nat)
    (ht : p ∣ t) (hd : p ∣ d) (hd3 : d % 3 ≠ 0)
    (hle : d ≤ t) (ha : a ≤ t-d) (hb : t+d < b)
    (hfill : ∀ s, a ≤ s → s < b → p ∣ s → s % 3 ≠ 0 → A s) :
    A (t-d) ∨ A (t+d) := by
  rcases third_class_holes t d hle hd3 with h | h
  · left
    exact hfill (t-d) ha (by omega) (Nat.dvd_sub ht hd) h
  · right
    exact hfill (t+d) (by omega) hb (Nat.dvd_add ht hd) h

/-- H(1/16) < 1/2 is equivalent to this integer inequality. -/
theorem entropy_sixteenth : 2^56 < (15:Nat)^15 := by decide

#print axioms residue_collision
#print axioms third_class_holes
#print axioms grid_neighbors
#print axioms entropy_sixteenth

end SniperResidue
