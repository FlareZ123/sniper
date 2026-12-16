import Std

namespace SingletonMarkerOne

abbrev Letter := Bool
abbrev Word := List Letter
abbrev Factorization := List Word

def marker : Letter := true

def wordOfFactors : Factorization → Word
  | [] => []
  | w :: ws => w ++ wordOfFactors ws

def markerWord : Nat → Word
  | 0 => []
  | n + 1 => marker :: markerWord n

def markerFactors : Nat → Factorization
  | 0 => []
  | n + 1 => [ [marker] ] ++ markerFactors n

theorem wordOfFactors_append (xs ys : Factorization) :
    wordOfFactors (xs ++ ys) = wordOfFactors xs ++ wordOfFactors ys := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [wordOfFactors, ih, List.append_assoc]

theorem wordOfMarkerFactors (n : Nat) :
    wordOfFactors (markerFactors n) = markerWord n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [markerFactors, wordOfFactors, markerWord, ih]

theorem markerWord_add (m n : Nat) :
    markerWord (m + n) = markerWord m ++ markerWord n := by
  induction m with
  | zero => simp [markerWord]
  | succ m ih => simp [Nat.succ_add, markerWord, ih, List.append_assoc]

theorem markerWord_sub_add (m n : Nat) (h : m ≤ n) :
    markerWord (n - m) ++ markerWord m = markerWord n := by
  rw [← markerWord_add, Nat.sub_add_cancel h]

structure NormalizedRealization where
  left : Nat
  right : Nat
  core : Word
  factors : Factorization
  factor_word : wordOfFactors factors =
    markerWord left ++ core ++ markerWord right

/-- Add boundary copies of the singleton marker to reach prescribed exterior runs. -/
def padTo (r : NormalizedRealization) (L R : Nat) : Factorization :=
  markerFactors (L - r.left) ++ r.factors ++ markerFactors (R - r.right)

theorem wordOfPadTo (r : NormalizedRealization) (L R : Nat)
    (hL : r.left ≤ L) (hR : r.right ≤ R) :
    wordOfFactors (padTo r L R) =
      markerWord L ++ r.core ++ markerWord R := by
  unfold padTo
  rw [wordOfFactors_append, wordOfFactors_append,
      wordOfMarkerFactors, wordOfMarkerFactors, r.factor_word]
  rw [markerWord_sub_add r.left L hL]
  rw [← markerWord_add r.right (R - r.right), Nat.sub_add_cancel hR]
  simp [List.append_assoc]

/-- For marker length one there is only one residue/phase. -/
theorem uniquePhase (x y : Nat) : x % 1 = y % 1 := by
  simp

/-- Two distinct normalized realizations with the same core can be padded
    to two distinct factorizations of the same literal word. -/
theorem sameCoreGivesAmbiguity (r s : NormalizedRealization)
    (hcore : r.core = s.core)
    (hne : padTo r (max r.left s.left) (max r.right s.right) ≠
           padTo s (max r.left s.left) (max r.right s.right)) :
    ∃ x y : Factorization,
      wordOfFactors x = wordOfFactors y ∧ x ≠ y := by
  let L := max r.left s.left
  let R := max r.right s.right
  have hrL : r.left ≤ L := Nat.le_max_left _ _
  have hsL : s.left ≤ L := Nat.le_max_right _ _
  have hrR : r.right ≤ R := Nat.le_max_left _ _
  have hsR : s.right ≤ R := Nat.le_max_right _ _
  refine ⟨padTo r L R, padTo s L R, ?_, hne⟩
  rw [wordOfPadTo r L R hrL hrR, wordOfPadTo s L R hsL hsR, hcore]

end SingletonMarkerOne
