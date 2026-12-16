import Std

namespace OrderedCrossBiclique

/-- The diagonal 2-by-2 pattern with the opposite entries zero is forbidden. -/
def DiagFree (M : Nat → Nat → Bool) : Prop :=
  ∀ i j k l : Nat, i < j → k < l → M i k = true → M j l = true →
    M i l = true ∨ M j k = true

def below (p l : Int × Int) : Prop := p.2 ≤ l.1 * p.1 + l.2

/-- Lower halfplanes in descending slope order, points in ascending x order.
    No strictness is required in either of those coordinate comparisons. -/
theorem halfplane_forbidden_diagonal {p q l k : Int × Int}
    (ha : k.1 ≤ l.1) (hx : p.1 ≤ q.1)
    (hp : below p l) (hq : below q k) : below q l ∨ below p k := by
  by_cases h : below q l
  · exact Or.inl h
  · right
    unfold below at *
    have hd : 0 ≤ q.1 - p.1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right ha hd
    rw [Int.mul_sub, Int.mul_sub] at hm
    omega

/-- The dual ordered matrix avoids the same pattern. -/
theorem diagFree_transpose {M : Nat → Nat → Bool} (h : DiagFree M) :
    DiagFree (fun i j => M j i) := by
  intro i j k l hij hkl h1 h2
  exact (h k l i j hkl hij h1 h2).symm

/-- Complementary alternating rows on an ordered triple are impossible.
    Hence the row set system, and by transpose the column set system,
    have VC dimension at most two. -/
theorem alternating_triple_impossible {M : Nat → Nat → Bool}
    (h : DiagFree M) {i j a b c : Nat} (hab : a < b) (hbc : b < c)
    (hia : M i a = true) (hib : M i b = false) (hic : M i c = true)
    (hja : M j a = false) (hjb : M j b = true) (hjc : M j c = false) : False := by
  rcases Nat.lt_trichotomy i j with hij | hij | hij
  · rcases h i j a b hij hab hia hjb with hh | hh
    · simp [hib] at hh
    · simp [hja] at hh
  · subst j
    simp [hia] at hja
  · rcases h j i b c hij hbc hjb hic with hh | hh
    · simp [hjc] at hh
    · simp [hib] at hh

/-- Relative order of rows i<j after stable sorting zeros below ones.
    true means i has moved above j (inverted relative to the starting order). -/
def step (old a b : Bool) : Bool := if a = b then old else a

def reversedThrough (M : Nat → Nat → Bool) (i j : Nat) : Nat → Bool
  | 0 => false
  | n+1 => step (reversedThrough M i j n) (M i n) (M j n)

/-- A pair has been reversed exactly if it has seen a 1/0 column.
    Once reversed, a later 0/1 column is forbidden. -/
theorem reversed_iff_seen {M : Nat → Nat → Bool} (h : DiagFree M)
    {i j : Nat} (hij : i < j) (n : Nat) :
    reversedThrough M i j n = true ↔ ∃ k < n, M i k = true ∧ M j k = false := by
  induction n with
  | zero => simp [reversedThrough]
  | succ n ih =>
    cases ha : M i n <;> cases hb : M j n
    · simp [reversedThrough, step, ha, hb, ih]
      constructor
      · rintro ⟨k, hk, h1, h2⟩
        exact ⟨k, by omega, h1, h2⟩
      · rintro ⟨k, hk, h1, h2⟩
        have hne : k ≠ n := by
          intro he
          subst k
          simp [ha] at h1
        exact ⟨k, by omega, h1, h2⟩
    · simp [reversedThrough, step, ha, hb]
      intro k hk h1
      have hkn : k < n := by
        by_cases he : k = n
        · subst k
          simp [ha] at h1
        · omega
      rcases h i j k n hij hkn h1 hb with hh | hh
      · simp [ha] at hh
      · exact hh
    · simp [reversedThrough, step, ha, hb]
      exact ⟨n, by omega, ha, hb⟩
    · simp [reversedThrough, step, ha, hb, ih]
      constructor
      · rintro ⟨k, hk, h1, h2⟩
        exact ⟨k, by omega, h1, h2⟩
      · rintro ⟨k, hk, h1, h2⟩
        have hne : k ≠ n := by
          intro he
          subst k
          simp [hb] at h2
        exact ⟨k, by omega, h1, h2⟩

/-- Each pair of wires changes relative order at most once. -/
theorem reversed_monotone {M : Nat → Nat → Bool} (h : DiagFree M)
    {i j n m : Nat} (hij : i < j) (hnm : n ≤ m)
    (hn : reversedThrough M i j n = true) : reversedThrough M i j m = true := by
  obtain ⟨k, hk, h1, h2⟩ := (reversed_iff_seen h hij n).mp hn
  exact (reversed_iff_seen h hij m).mpr ⟨k, by omega, h1, h2⟩

/-- At each column the updated order puts the zero row below the one row. -/
theorem step_respects_column {a b old : Bool} (h : a ≠ b) : step old a b = a := by
  simp [step, h]

#print axioms halfplane_forbidden_diagonal
#print axioms diagFree_transpose
#print axioms alternating_triple_impossible
#print axioms reversed_iff_seen
#print axioms reversed_monotone
#print axioms step_respects_column

end OrderedCrossBiclique
