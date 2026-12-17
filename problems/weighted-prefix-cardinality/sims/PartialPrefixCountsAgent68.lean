import Std

/-- Count occurrences of the first letter in a binary word. -/
def aCount : List Bool -> Nat
  | [] => 0
  | true :: xs => aCount xs + 1
  | false :: xs => aCount xs

/-- Count occurrences of the second letter in a binary word. -/
def bCount : List Bool -> Nat
  | [] => 0
  | true :: xs => bCount xs
  | false :: xs => bCount xs + 1

/-- The two letter counts partition the length of every binary word. -/
theorem binary_counts_sum (xs : List Bool) :
    aCount xs + bCount xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x <;> simp [aCount, bCount] <;> omega

/-- Two prefixes of one word with equal lengths are equal. -/
theorem take_eq_of_length_eq (xs : List alpha) :
    forall n m : Nat,
      (xs.take n).length = (xs.take m).length -> xs.take n = xs.take m := by
  induction xs with
  | nil =>
    intro n m h
    simp
  | cons a xs ih =>
    intro n m h
    cases n with
    | zero =>
      cases m with
      | zero => rfl
      | succ m => simp at h
    | succ n =>
      cases m with
      | zero => simp at h
      | succ m =>
        simp at h
        have htail : (xs.take n).length = (xs.take m).length := by simpa using h
        have hEq := ih n m htail
        simp [hEq]

/--
If two prefixes of the same binary word have the same a- and b-counts,
then they are the same prefix. This is the prefix-uniqueness fact used
in the partial-prefix completion-shell injection.
-/
theorem equal_binary_prefix_counts_give_same_prefix
    (xs : List Bool) (n m : Nat)
    (ha : aCount (xs.take n) = aCount (xs.take m))
    (hb : bCount (xs.take n) = bCount (xs.take m)) :
    xs.take n = xs.take m := by
  have hlen : (xs.take n).length = (xs.take m).length := by
    calc
      (xs.take n).length = aCount (xs.take n) + bCount (xs.take n) :=
        (binary_counts_sum (xs.take n)).symm
      _ = aCount (xs.take m) + bCount (xs.take m) := by rw [ha, hb]
      _ = (xs.take m).length := binary_counts_sum (xs.take m)
  exact take_eq_of_length_eq xs n m hlen
