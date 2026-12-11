import Std

namespace CarouselEven111

/-- Signed-order tournament: same signs use the order, opposite signs reverse it. -/
def arc (i j : Nat) (a b : Bool) : Prop :=
  (i < j ∧ a = b) ∨ (j < i ∧ a ≠ b)

/-- Moving a first letter to the end and negating it preserves its arc to each
remaining vertex. Arcs between remaining vertices are unchanged by translation. -/
theorem move_first_arc (i n : Nat) (a b : Bool) (hi : 0 < i) (hn : i ≤ n) :
    arc 0 i a b ↔ arc n (i-1) (!a) b := by
  cases a <;> cases b <;> simp [arc] <;> omega

theorem translate_arc (i j : Nat) (a b : Bool) (hi : 0 < i) (hj : 0 < j) :
    arc i j a b ↔ arc (i-1) (j-1) a b := by
  have hlt : i < j ↔ i-1 < j-1 := by omega
  have hgt : j < i ↔ j-1 < i-1 := by omega
  simp only [arc, hlt, hgt]

/-- Int-valued signs and the row-sum formula for a vertex in a signed order. -/
def sign (b : Bool) : Int := if b then 1 else -1

def row (left : List Bool) (a : Bool) (right : List Bool) : Int :=
  sign a * ((right.map sign).sum - (left.map sign).sum)

/-- A same-sign consecutive pair has row-sum difference exactly two. This
obstructs regularity independently of all other vertices and their signs. -/
theorem same_adjacent_rows (l r : List Bool) (a : Bool) :
    row l a (a :: r) - row (l ++ [a]) a r = 2 := by
  cases a <;> simp [row, sign, List.sum_append] <;> omega

theorem regular_forces_opposite (l r : List Bool) (a b : Bool)
    (h : row l a (b :: r) = 0) (h' : row (l ++ [a]) b r = 0) : a ≠ b := by
  intro e
  subst b
  have := same_adjacent_rows l r a
  omega

/-- A sequence with opposite consecutive signs. -/
def alternating : List Bool → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => a ≠ b ∧ alternating (b :: xs)

def word : Nat → Bool → List Bool
  | 0, _ => []
  | n+1, a => a :: word n (!a)

theorem word_length (n : Nat) (a : Bool) : (word n a).length = n := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => simp [word, ih]

theorem word_alt (n : Nat) (a : Bool) : alternating (word n a) := by
  induction n generalizing a with
  | zero => trivial
  | succ n ih =>
    cases n with
    | zero => trivial
    | succ n =>
      change a ≠ !a ∧ alternating (word (n+1) (!a))
      exact ⟨by cases a <;> decide, ih (!a)⟩

/-- Exact row sums for alternating words, separately by length parity. -/
theorem word_sum_even (k : Nat) (a : Bool) : ((word (2*k) a).map sign).sum = 0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have he : 2*(k+1) = (2*k)+1+1 := by omega
    rw [he]
    cases a <;> simp [word, sign, ih]

theorem word_sum_odd (k : Nat) (a : Bool) : ((word (2*k+1) a).map sign).sum = sign a := by
  simp [word, word_sum_even]

/-- Deleting an interior letter of an alternating word creates an equal pair. -/
theorem interior_delete_obstruction (l r : List Bool) (a : Bool) :
    ¬ alternating (l ++ a :: a :: r) := by
  induction l with
  | nil => simp [alternating]
  | cons b l ih =>
    cases l with
    | nil => simp [alternating]
    | cons c l =>
      change ¬ (b ≠ c ∧ alternating (c :: l ++ a :: a :: r))
      exact fun h => ih h.2

/-- Actual row predicate: every row sum of the signed-order tournament vanishes. -/
def allZero (l : List Bool) : List Bool → Prop
  | [] => True
  | a :: r => row l a r = 0 ∧ allZero (l ++ [a]) r

theorem opposite_adjacent_rows (l r : List Bool) (a : Bool) :
    row l a ((!a) :: r) + row (l ++ [a]) (!a) r = 0 := by
  cases a <;> simp [row, sign, List.sum_append] <;> omega

theorem allZero_imp_alt (l xs : List Bool) (h : allZero l xs) : alternating xs := by
  induction xs generalizing l with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons b r =>
      change row l a (b :: r) = 0 ∧ allZero (l ++ [a]) (b :: r) at h
      change a ≠ b ∧ alternating (b :: r)
      exact ⟨regular_forces_opposite l r a b h.1 h.2.1, ih (l ++ [a]) h.2⟩

theorem alt_propagates_zero (l xs : List Bool) (ha : alternating xs)
    (hf : match xs with | [] => True | a :: r => row l a r = 0) :
    allZero l xs := by
  induction xs generalizing l with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => exact ⟨hf, trivial⟩
    | cons b r =>
      change a ≠ b ∧ alternating (b :: r) at ha
      have hb : b = !a := by cases a <;> cases b <;> simp_all
      change row l a (b :: r) = 0 at hf
      have hz := opposite_adjacent_rows l r a
      rw [← hb] at hz
      exact ⟨hf, ih (l ++ [a]) ha.2 (by omega)⟩

theorem odd_word_regular (k : Nat) (a : Bool) : allZero [] (word (2*k+1) a) := by
  apply alt_propagates_zero [] _ (word_alt _ _)
  change row [] a (word (2*k) (!a)) = 0
  simp [row, word_sum_even]

def phase : Nat → Bool → Bool
  | 0, a => a
  | n+1, a => phase n (!a)

theorem word_append (i j : Nat) (a : Bool) :
    word (i+j) a = word i a ++ word j (phase i a) := by
  induction i generalizing a with
  | zero => simp [word, phase]
  | succ i ih =>
    have he : i+1+j = (i+j)+1 := by omega
    simp [he, word, phase, ih]

theorem delete_last (n : Nat) (a : Bool) :
    (word (n+1) a).eraseIdx n = word n a := by
  rw [word_append]
  rw [List.eraseIdx_append]
  simp [word_length, word]

theorem delete_interior_not_regular (n i : Nat) (a : Bool)
    (hi : 0 < i) (hj : i+1 < n) : ¬ allZero [] ((word n a).eraseIdx i) := by
  have hs : word n a = word (i-1) a ++
      (phase (i-1) a) :: (!(phase (i-1) a)) :: (phase (i-1) a) ::
      word (n-i-2) (!(phase (i-1) a)) := by
    have he : n = (i-1) + (3+(n-i-2)) := by omega
    calc
      word n a = word ((i-1) + (3+(n-i-2))) a := congrArg (fun x => word x a) he
      _ = word (i-1) a ++ word (3+(n-i-2)) (phase (i-1) a) := word_append _ _ _
      _ = _ := by
        have h3 : 3+(n-i-2) = ((n-i-2)+1)+1+1 := by omega
        rw [h3]
        cases phase (i-1) a <;> simp [word]
  rw [hs, List.eraseIdx_append]
  have hidx : i - (i-1) = 1 := by omega
  simp only [word_length, show ¬ i < i-1 by omega, ite_false, hidx,
    List.eraseIdx_cons_succ, List.eraseIdx_cons_zero]
  intro h
  exact interior_delete_obstruction _ _ _ (allZero_imp_alt [] _ h)

/-- The deletion property is an iff on every valid position of a genuine
alternating word, not just an assumed arithmetic count. -/
theorem even_word_deletion_iff (k i : Nat) (a : Bool) (hk : 0 < k)
    (hi : i < 2*k) :
    allZero [] ((word (2*k) a).eraseIdx i) ↔ i = 0 ∨ i+1 = 2*k := by
  constructor
  · intro h
    by_cases hz : i = 0
    · exact Or.inl hz
    · by_cases hl : i+1 = 2*k
      · exact Or.inr hl
      · exact False.elim (delete_interior_not_regular _ _ _ (by omega) (by omega) h)
  · intro h
    have he : 2*k = (2*(k-1)+1)+1 := by omega
    rcases h with hz | hl
    · subst i
      rw [he]
      change allZero [] (word (2*(k-1)+1) (!a))
      exact odd_word_regular _ _
    · have hlast : i = 2*(k-1)+1 := by omega
      rw [hlast, he, delete_last]
      exact odd_word_regular _ _

/-- Signed-order even carousel incidence count. The two-deletion property
and the extension injection are the combinatorial obligations in the prose.
This lemma verifies the exact integer upper bound once they hold. -/
theorem even_bound (n m oddCopies evenCopies L incidences : Nat)
    (hcount : 2*evenCopies = incidences)
    (hcap : incidences ≤ (n-m)*oddCopies) (hodd : oddCopies ≤ L) :
    2*evenCopies ≤ (n-m)*L := by
  rw [hcount]
  exact Nat.le_trans hcap (Nat.mul_le_mul_left _ hodd)

/-- Incidence equality forces odd-extremality whenever there are exterior
vertices; no division and no rounding loophole. -/
theorem extremal_odd (n m oddCopies evenCopies L incidences : Nat)
    (hn : m < n) (hcount : 2*evenCopies = incidences)
    (hcap : incidences ≤ (n-m)*oddCopies) (hodd : oddCopies ≤ L)
    (heq : 2*evenCopies = (n-m)*L) : oddCopies = L := by
  have hp : 0 < n-m := by omega
  apply Nat.le_antisymm hodd
  by_cases hlt : oddCopies < L
  · have hm := Nat.mul_lt_mul_of_pos_left hlt hp
    omega
  · omega

end CarouselEven111

#print axioms CarouselEven111.move_first_arc
#print axioms CarouselEven111.translate_arc
#print axioms CarouselEven111.same_adjacent_rows
#print axioms CarouselEven111.regular_forces_opposite
#print axioms CarouselEven111.word_length
#print axioms CarouselEven111.word_alt
#print axioms CarouselEven111.word_sum_even
#print axioms CarouselEven111.word_sum_odd
#print axioms CarouselEven111.interior_delete_obstruction
#print axioms CarouselEven111.even_bound
#print axioms CarouselEven111.extremal_odd

#print axioms CarouselEven111.opposite_adjacent_rows
#print axioms CarouselEven111.allZero_imp_alt
#print axioms CarouselEven111.alt_propagates_zero
#print axioms CarouselEven111.odd_word_regular
#print axioms CarouselEven111.word_append
#print axioms CarouselEven111.delete_last
#print axioms CarouselEven111.delete_interior_not_regular
#print axioms CarouselEven111.even_word_deletion_iff
