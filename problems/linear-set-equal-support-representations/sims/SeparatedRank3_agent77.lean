import Std

namespace SeparatedRank3

/-- Two pure projective tensors are compatible when they share a factor line. -/
def Compatible {A B : Type} (x y : A × B) : Prop := x.1 = y.1 ∨ x.2 = y.2

/-- A point cannot share a factor with three pairwise incompatible points. -/
theorem not_three_compatible {A B : Type} (a b c e : A × B)
    (hab : ¬ Compatible a b) (hac : ¬ Compatible a c) (hbc : ¬ Compatible b c)
    (hea : Compatible e a) (heb : Compatible e b) (hec : Compatible e c) : False := by
  rcases hea with h1 | h1
  · rcases heb with h2 | h2
    · exact hab (Or.inl (h1.symm.trans h2))
    · rcases hec with h3 | h3
      · exact hac (Or.inl (h1.symm.trans h3))
      · exact hbc (Or.inr (h2.symm.trans h3))
  · rcases heb with h2 | h2
    · rcases hec with h3 | h3
      · exact hbc (Or.inl (h2.symm.trans h3))
      · exact hac (Or.inr (h1.symm.trans h3))
    · exact hab (Or.inr (h1.symm.trans h2))

def OnLine {A B : Type} (a b c x : A × B) : Prop := x = a ∨ x = b ∨ x = c

/-- The abstract compatibility/trace obstruction in the characteristic-two
mixed-plane argument. The local matrix identities are supplied as hypotheses:
incompatible sums force trace one; compatible sums preserve a factor and add
traces in F₂; a point orthogonal to all three complementary projections cannot
be nonzero. This theorem checks the logical deduction, not the matrix identities. -/
theorem binary_no_extension {A B : Type} (a b c d : A × B) (tr : A × B → Bool)
    (hab : ¬ Compatible a b) (hac : ¬ Compatible a c) (hbc : ¬ Compatible b c)
    (htr : ∀ x, OnLine a b c x → tr x = true)
    (hbad : ∀ x, OnLine a b c x → ¬ Compatible d x → tr d = true)
    (hsum : ∀ x, OnLine a b c x → Compatible d x →
      ∃ e, Compatible e x ∧ tr e = Bool.xor (tr d) (tr x) ∧
        (∀ y, OnLine a b c y → ¬ Compatible e y → tr e = true))
    (horth : ¬ Compatible d a → ¬ Compatible d b → ¬ Compatible d c → False) : False := by
  have ha : OnLine a b c a := Or.inl rfl
  have hb : OnLine a b c b := Or.inr (Or.inl rfl)
  have hc : OnLine a b c c := Or.inr (Or.inr rfl)
  have htd : tr d = true := by
    by_cases hda : Compatible d a
    · by_cases hdb : Compatible d b
      · by_cases hdc : Compatible d c
        · exact False.elim (not_three_compatible a b c d hab hac hbc hda hdb hdc)
        · exact hbad c hc hdc
      · exact hbad b hb hdb
    · exact hbad a ha hda
  have none : ∀ x, OnLine a b c x → ¬ Compatible d x := by
    intro x hx hdx
    obtain ⟨e, _, hetr, he⟩ := hsum x hx hdx
    have he0 : tr e = false := by simp [hetr, htd, htr x hx]
    have hec : ∀ y, OnLine a b c y → Compatible e y := by
      intro y hy
      by_cases hp : Compatible e y
      · exact hp
      · have he1 := he y hy hp
        simp [he0] at he1
    exact not_three_compatible a b c e hab hac hbc (hec a ha) (hec b hb) (hec c hc)
  exact horth (none a ha) (none b hb) (none c hc)

/-- In a gap of length r-1 after an ordinary block starting at a, the
leading degrees of positive shifts of its endpoint lie exactly in the gap. -/
theorem gap_bounds (a r h : Nat) (hr : 1 ≤ r) (hh : 1 ≤ h) (hh' : h < r) :
    a + r ≤ a + (r - 1) + h ∧ a + (r - 1) + h < a + r + (r - 1) := by omega

/-- Distinct positive shifts have distinct leading degrees. -/
theorem gap_injective (a r i j : Nat)
    (h : a + (r - 1) + i = a + (r - 1) + j) : i = j := by omega

/-- A nonzero binary 3×3 matrix has rank one exactly when every pair of
rows is either equal or one is zero. Rows are packed in successive triples. -/
def pure9 (m : BitVec 9) : Bool :=
  let a := m.extractLsb' 0 3
  let b := m.extractLsb' 3 3
  let c := m.extractLsb' 6 3
  (m != 0) && (a == 0 || b == 0 || a == b) &&
    (a == 0 || c == 0 || a == c) && (b == 0 || c == 0 || b == c)

def projectedPure9 (m : BitVec 9) : Bool := pure9 m || pure9 (m ^^^ 273)

set_option maxRecDepth 10000
set_option maxHeartbeats 0
/-- The diagonal full-rank-three kernel line has unique pure representatives. -/
theorem binary_local_unique : ∀ m : BitVec 9, pure9 m = true → pure9 (m ^^^ 273) = false := by
  decide

/-- Exact local obstruction in the full 3×3 binary matrix quotient by I.
The three diagonal rank-one idempotents form the mixed line. No other pure
representative can extend that line to a plane of pure quotient points. -/
theorem binary_local_no_extension : ∀ m : BitVec 9, pure9 m = true →
    m ≠ 1 → m ≠ 16 → m ≠ 256 →
    (projectedPure9 (m ^^^ 1) && projectedPure9 (m ^^^ 16) && projectedPure9 (m ^^^ 256)) = false := by
  decide

end SeparatedRank3

#print axioms SeparatedRank3.not_three_compatible
#print axioms SeparatedRank3.binary_no_extension
#print axioms SeparatedRank3.gap_bounds
#print axioms SeparatedRank3.gap_injective

#print axioms SeparatedRank3.binary_local_unique
#print axioms SeparatedRank3.binary_local_no_extension
