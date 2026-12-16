import Std

namespace FerrersTail50

/-- The selected edges of a spatial-position / visible-age bijection:
    exact for the first k positions and the first a age ranks. -/
def Agree (b k a : Nat) (q r : Nat → Nat) : Prop :=
  ∀ i, i < b → (i < k ∨ q i < a ∨ r i < a) → q i = r i

def oldIndex (h j : Nat) := if h < j then j - 1 else j

def insertNew (b h : Nat) (q : Nat → Nat) (j : Nat) : Nat :=
  if j = h then b else q (oldIndex h j)

def insertOld (h : Nat) (q : Nat → Nat) (j : Nat) : Nat :=
  if j = h then 0 else q (oldIndex h j) + 1

theorem oldIndex_lt {b h j : Nat} (hh : h ≤ b) (hj : j < b + 1)
    (hne : j ≠ h) : oldIndex h j < b := by
  unfold oldIndex
  split <;> omega

/-- The variable spatial detail rule never needs an unrecorded survivor
    after an insertion. -/
theorem spatial_survivor {k k' h j : Nat} (hk : k' ≤ k + 1)
    (hg : k < k' → h < k') (hj : j < k') (hne : j ≠ h) : oldIndex h j < k := by
  unfold oldIndex
  by_cases hh : h < j
  · simp [hh]; omega
  · simp [hh]
    by_cases hkk : k' ≤ k
    · omega
    · have hhh := hg (by omega)
      omega

/-- Adding the youngest visible age preserves the cross-prefix projection. -/
theorem insert_new_agree {b k k' a h : Nat} {q r : Nat → Nat}
    (hh : h ≤ b) (hk : k' ≤ k + 1) (hg : k < k' → h < k')
    (hr : Agree b k a q r) :
    Agree (b+1) k' a (insertNew b h q) (insertNew b h r) := by
  intro j hj hw
  by_cases he : j = h
  · simp [insertNew, he]
  · simp only [insertNew, ite_eq_right he] at hw ⊢
    apply hr (oldIndex h j) (oldIndex_lt hh hj he)
    rcases hw with hs | ha | ha
    · exact Or.inl (spatial_survivor hk hg hs he)
    · exact Or.inr (Or.inl ha)
    · exact Or.inr (Or.inr ha)

/-- Adding the oldest shifts all surviving age ranks up by one; it cannot
    reveal an unrecorded survivor age edge. -/
theorem insert_old_agree {b k k' a h : Nat} {q r : Nat → Nat}
    (hh : h ≤ b) (hk : k' ≤ k + 1) (hg : k < k' → h < k')
    (hr : Agree b k a q r) :
    Agree (b+1) k' a (insertOld h q) (insertOld h r) := by
  intro j hj hw
  by_cases he : j = h
  · simp [insertOld, he]
  · simp only [insertOld, ite_eq_right he] at hw ⊢
    have heq : q (oldIndex h j) = r (oldIndex h j) := by
      apply hr (oldIndex h j) (oldIndex_lt hh hj he)
      rcases hw with hs | ha | ha
      · exact Or.inl (spatial_survivor hk hg hs he)
      · exact Or.inr (Or.inl (by omega))
      · exact Or.inr (Or.inr (by omega))
    rw [heq]

/-- A nonincreasing age threshold, together with a spatial prefix. -/
def AgreeBoard (b k : Nat) (a : Nat → Nat) (q r : Nat → Nat) : Prop :=
  ∀ i, i < b → (i < k ∨ q i < a i ∨ r i < a i) → q i = r i

theorem oldIndex_le (h j : Nat) : oldIndex h j ≤ j := by
  unfold oldIndex
  split <;> omega

/-- The nonincreasing threshold ensures that an inserted youngest age
    cannot expose an unrecorded surviving edge of the Ferrers board. -/
theorem insert_new_board {b k k' h : Nat} {a q r : Nat → Nat}
    (hh : h ≤ b) (hk : k' ≤ k + 1) (hg : k < k' → h < k')
    (ha : ∀ i j, i ≤ j → a j ≤ a i) (hr : AgreeBoard b k a q r) :
    AgreeBoard (b+1) k' a (insertNew b h q) (insertNew b h r) := by
  intro j hj hw
  by_cases he : j = h
  · simp [insertNew, he]
  · simp only [insertNew, ite_eq_right he] at hw ⊢
    apply hr (oldIndex h j) (oldIndex_lt hh hj he)
    have hb := ha (oldIndex h j) j (oldIndex_le h j)
    rcases hw with hs | hq | hs
    · exact Or.inl (spatial_survivor hk hg hs he)
    · exact Or.inr (Or.inl (by omega))
    · exact Or.inr (Or.inr (by omega))

/-- Likewise for the inserted oldest age, which increments every
    surviving age rank. -/
theorem insert_old_board {b k k' h : Nat} {a q r : Nat → Nat}
    (hh : h ≤ b) (hk : k' ≤ k + 1) (hg : k < k' → h < k')
    (ha : ∀ i j, i ≤ j → a j ≤ a i) (hr : AgreeBoard b k a q r) :
    AgreeBoard (b+1) k' a (insertOld h q) (insertOld h r) := by
  intro j hj hw
  by_cases he : j = h
  · simp [insertOld, he]
  · simp only [insertOld, ite_eq_right he] at hw ⊢
    have heq : q (oldIndex h j) = r (oldIndex h j) := by
      apply hr (oldIndex h j) (oldIndex_lt hh hj he)
      have hb := ha (oldIndex h j) j (oldIndex_le h j)
      rcases hw with hs | hq | hs
      · exact Or.inl (spatial_survivor hk hg hs he)
      · exact Or.inr (Or.inl (by omega))
      · exact Or.inr (Or.inr (by omega))
    rw [heq]

/-- All feasible numbers of anonymous run ages can be attained by taking
    a prefix of a list of the anonymous labels. The distinctness assumption
    is supplied by the literal FIFO queue. -/
theorem anonymous_subset_size {α : Type} (xs : List α) (s : Nat)
    (hs : s ≤ xs.length) : ∃ ys : List α, ys.Sublist xs ∧ ys.length = s := by
  refine ⟨xs.take s, List.take_sublist _ _, ?_⟩
  simp [List.length_take, Nat.min_eq_left hs]

/-- For a signed row the minimum of the two allowed endpoint weights
    bounds every intervening weight, without a positivity assumption. -/
theorem signed_endpoint {a b k d : Int} (ha : a ≤ k) (hb : k ≤ b) :
    min (a*d) (b*d) ≤ k*d := by
  by_cases hd : 0 ≤ d
  · exact Int.le_trans (Int.min_le_left _ _) (Int.mul_le_mul_of_nonneg_right ha hd)
  · exact Int.le_trans (Int.min_le_right _ _) (Int.mul_le_mul_of_nonpos_right hb (by omega))

#print axioms oldIndex_lt
#print axioms spatial_survivor
#print axioms insert_new_agree
#print axioms insert_old_agree
#print axioms oldIndex_le
#print axioms insert_new_board
#print axioms insert_old_board
#print axioms anonymous_subset_size
#print axioms signed_endpoint

end FerrersTail50
