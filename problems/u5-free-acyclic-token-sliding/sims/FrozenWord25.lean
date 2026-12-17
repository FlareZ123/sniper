import Std

namespace FrozenWord25

def ones : List Bool → Nat
  | [] => 0
  | true :: xs => 1 + ones xs
  | false :: xs => ones xs

def badMass : List Bool → Nat
  | [] => 0
  | true :: xs => badMass xs
  | false :: xs => ones xs

def monotone : List Bool → Prop
  | [] => True
  | true :: xs => monotone xs
  | false :: xs => ones xs = 0

inductive EraseOne : List Bool → List Bool → Prop where
  | head (xs : List Bool) : EraseOne (true :: xs) xs
  | tail (b : Bool) {xs ys : List Bool} : EraseOne xs ys → EraseOne (b :: xs) (b :: ys)

def canSlide (xs : List Bool) : Prop := ∃ ys, EraseOne xs ys ∧ monotone ys

theorem erase_ones {xs ys : List Bool} (h : EraseOne xs ys) : ones xs = ones ys + 1 := by
  induction h with
  | head xs => simp [ones]; omega
  | tail b h ih => cases b <;> simp [ones] at * <;> omega

theorem exists_erase (xs : List Bool) (h : 0 < ones xs) : ∃ ys, EraseOne xs ys := by
  induction xs with
  | nil => simp [ones] at h
  | cons b xs ih =>
    cases b with
    | true => exact ⟨xs, EraseOne.head xs⟩
    | false =>
      obtain ⟨ys, he⟩ := ih (by simpa [ones] using h)
      exact ⟨false :: ys, EraseOne.tail false he⟩

theorem monotone_iff_zero (xs : List Bool) : monotone xs ↔ badMass xs = 0 := by
  induction xs with
  | nil => simp [monotone, badMass]
  | cons b xs ih => cases b <;> simp [monotone, badMass, ih]

theorem bad_le_ones (xs : List Bool) : badMass xs ≤ ones xs := by
  induction xs with
  | nil => simp [badMass, ones]
  | cons b xs ih => cases b <;> simp [badMass, ones] <;> omega

theorem canSlide_true (xs : List Bool) : canSlide (true :: xs) ↔ monotone xs ∨ canSlide xs := by
  constructor
  · rintro ⟨ys, he, hm⟩
    cases he with
    | head => exact Or.inl hm
    | tail _ he => exact Or.inr ⟨_, he, hm⟩
  · rintro (hm | ⟨ys, he, hm⟩)
    · exact ⟨xs, EraseOne.head xs, hm⟩
    · exact ⟨true :: ys, EraseOne.tail true he, hm⟩

theorem canSlide_false (xs : List Bool) : canSlide (false :: xs) ↔ ones xs = 1 := by
  constructor
  · rintro ⟨ys, he, hm⟩
    cases he with
    | tail _ he =>
      have hn := erase_ones he
      simp [monotone] at hm
      omega
  · intro h
    obtain ⟨ys, he⟩ := exists_erase xs (by omega)
    have hn := erase_ones he
    exact ⟨false :: ys, EraseOne.tail false he, by simp [monotone]; omega⟩

-- A repeated true bit represents one occupied donor token. Erasing exactly one
-- true is possible with a monotone remaining word iff there is at least one
-- donor and at most one true after the first false.
theorem word_test (xs : List Bool) : canSlide xs ↔ 0 < ones xs ∧ badMass xs ≤ 1 := by
  induction xs with
  | nil =>
    constructor
    · rintro ⟨_, h, _⟩; cases h
    · simp [ones]
  | cons b xs ih =>
    cases b with
    | false => rw [canSlide_false]; simp [ones, badMass]; omega
    | true =>
      rw [canSlide_true, monotone_iff_zero, ih]
      simp [ones, badMass]
      have h := bad_le_ones xs
      omega

#print axioms word_test
end FrozenWord25
