import Std

namespace ParityCone123

/-- The indicator of a decidable proposition, as a natural-number bit. -/
def bit (P : Prop) [Decidable P] : Nat := if P then 1 else 0

/-- The contribution from the two signs on the orientation `(a,b)`. -/
theorem first_orientation (v a b : Nat) (hab : a ≤ b) :
    (bit (2*v+a < 2*b) + bit (2*v < a)) % 2 =
    bit (a ≤ 2*v ∧ 2*v+a < 2*b) % 2 := by
  by_cases h : 2*v < a
  · have h1 : 2*v+a < 2*b := by omega
    have ha : ¬ a ≤ 2*v := by omega
    simp [bit, h, h1, ha]
  · have h' : a ≤ 2*v := by omega
    simp [bit, h, h']

/-- The contribution from the two signs on the reversed orientation `(b,a)`. -/
theorem reversed_orientation (v a b : Nat) (hab : a ≤ b) :
    (bit (2*v+b < 2*a) + bit (2*v < b ∧ b < 2*a+2*v)) % 2 =
    bit (2*v < b ∧ 2*a ≤ b+2*v ∧ b < 2*a+2*v) % 2 := by
  by_cases hb : 2*v < b
  · by_cases h3 : 2*v+b < 2*a
    · have h4 : b < 2*a+2*v := by omega
      have h5 : ¬ 2*a ≤ b+2*v := by omega
      simp [bit, hb, h3, h4, h5]
    · have h3' : 2*a ≤ b+2*v := by omega
      simp [bit, hb, h3, h3']
  · have h3 : ¬ (2*v+b < 2*a) := by omega
    simp [bit, hb, h3]

/-- Pairing both signs and both orientations gives two explicit divisor strips. -/
theorem unordered_pair_parity (v a b : Nat) (hab : a ≤ b) :
    (bit (2*v+a < 2*b) + bit (2*v < a) +
      bit (2*v+b < 2*a) + bit (2*v < b ∧ b < 2*a+2*v)) % 2 =
    (bit (a ≤ 2*v ∧ 2*v+a < 2*b) +
      bit (2*v < b ∧ 2*a ≤ b+2*v ∧ b < 2*a+2*v)) % 2 := by
  have h1 := first_orientation v a b hab
  have h2 := reversed_orientation v a b hab
  omega

/-- A diagonal factor pair contributes either zero or two signed triples. -/
theorem diagonal_pair_even (v a : Nat) (ha : 0 < a) :
    (bit (2*v+a < 2*a) + bit (2*v < a ∧ a < 2*a+2*v)) % 2 = 0 := by
  by_cases hp : 2*v < a
  · have h1 : 2*v+a < 2*a := by omega
    have h2 : a < 2*a+2*v := by omega
    simp [bit, hp, h1, h2]
  · have h1 : ¬ (2*v+a < 2*a) := by omega
    simp [bit, hp, h1]

#print axioms first_orientation
#print axioms reversed_orientation
#print axioms unordered_pair_parity
#print axioms diagonal_pair_even

end ParityCone123
