import Std

namespace AxisOnlyManyPrimary1

/-- Congruent sum and product imply that either root difference product vanishes. -/
theorem rootProduct (m a b c d : Int)
    (hs : m ∣ a+b-c-d) (hp : m ∣ a*b-c*d) : m ∣ (c-a)*(c-b) := by
  have h : m ∣ (a+b-c-d)*c := Int.dvd_mul_of_dvd_left hs
  have hh := Int.dvd_sub hp h
  have he : (a*b-c*d)-(a+b-c-d)*c=(c-a)*(c-b) := by grind
  rwa [he] at hh

/-- One congruent root forces the complementary root congruence. -/
theorem otherMatch (m a b c d : Int) (hs : m ∣ a+b-c-d)
    (h : m ∣ a-c) : m ∣ b-d := by
  have hh := Int.dvd_sub hs h
  have he : a+b-c-d-(a-c)=b-d := by omega
  rwa [he] at hh

/-- Root-pair matching for two successive comparisons forces overlap equality. -/
theorem overlap {α : Type} (a b c d e : α)
    (h1 : (a=c ∧ b=d) ∨ (a=d ∧ b=c))
    (h2 : (b=d ∧ c=e) ∨ (b=e ∧ c=d)) : b=d := by
  rcases h1 with h | h
  · exact h.2
  · rcases h2 with k | k
    · exact k.1
    · exact h.2.trans k.2

/-- Scalar-to-pair matching identifies both endpoint residues. -/
theorem scalarPair {α : Type} (a b c : α)
    (h : (a=b ∧ a=c) ∨ (a=c ∧ a=b)) : a=c := by
  rcases h with h | h
  · exact h.2
  · exact h.1

/-- Full lower-order first blocks in an all-line background. -/
theorem traceShifts (m a b c : Int)
    (h1 : m ∣ a-b) (h2 : m ∣ b-c) : m ∣ a-c := by
  have h := Int.dvd_add h1 h2
  have he : a-b+(b-c)=a-c := by omega
  rwa [he] at h

/-- A signed pair of coefficient sums cannot exceed the full one-sided range. -/
theorem signPair (a b u : Int) (ha : 0 ≤ a ∧ a ≤ u)
    (hb : 0 ≤ b ∧ b ≤ u) : -u ≤ a-b ∧ a-b ≤ u := by omega

/-- Six sorted primary sizes, omitting the smallest two. -/
theorem sixPrimaryCase1 (a b c d e f : Nat)
    (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d)
    (hde : d ≤ e) (hef : e ≤ f) : a*b*b*b ≤ c*d*e*f := by
  have h1 : a ≤ c := Nat.le_trans hab hbc
  have h2 : b ≤ d := Nat.le_trans hbc hcd
  have h3 : b ≤ e := Nat.le_trans h2 hde
  have h4 : b ≤ f := Nat.le_trans h3 hef
  exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul h1 h2) h3) h4

/-- If the second primary is full, omit the first and third. -/
theorem sixPrimaryCase2 (a b c d e f : Nat)
    (hab : a ≤ b) (hcd : c ≤ d) (hde : d ≤ e) (hef : e ≤ f) :
    a*c*c*c ≤ b*d*e*f := by
  have h2 : c ≤ e := Nat.le_trans hcd hde
  have h3 : c ≤ f := Nat.le_trans h2 hef
  exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul hab hcd) h2) h3

/-- If the first primary is full, omit the second and third. -/
theorem sixPrimaryCase3 (a b c d e f : Nat)
    (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d)
    (hde : d ≤ e) (hef : e ≤ f) : b*c*a*a ≤ a*d*e*f := by
  have h1 : b ≤ d := Nat.le_trans hbc hcd
  have h2 : a ≤ e := Nat.le_trans (Nat.le_trans hab h1) hde
  have h3 : a ≤ f := Nat.le_trans h2 hef
  calc
    b*c*a*a = a*b*c*a := by ac_rfl
    _ ≤ a*d*e*f := by
      exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_refl a) h1) (Nat.le_trans hcd hde)) h3

#print axioms rootProduct
#print axioms otherMatch
#print axioms overlap
#print axioms scalarPair
#print axioms traceShifts
#print axioms signPair
#print axioms sixPrimaryCase1
#print axioms sixPrimaryCase2
#print axioms sixPrimaryCase3

end AxisOnlyManyPrimary1
