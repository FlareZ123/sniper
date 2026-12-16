import Std

namespace LinFuTruncationCritic

def liftEntry (x : Nat) (keepZero : Bool) : Nat :=
  if x = 0 then (if keepZero then 0 else 1) else x + 1

/-- The selected old zero indices, numbered starting at one. -/
def retained (j i t : Nat) : Prop :=
  if i = 1 then t < j else t <= j ∧ t ≠ j-i+1

 theorem lift_zero (b : Bool) : liftEntry 0 b = 0 ↔ b = true := by
  cases b <;> simp [liftEntry]

 theorem lift_one (x : Nat) (b : Bool) : liftEntry x b = 1 ↔ x = 0 ∧ b = false := by
  cases b <;> by_cases h : x = 0 <;> simp [liftEntry, h] <;> omega

 theorem lift_positive_eq (x a : Nat) (b : Bool) (ha : 0 < a) :
    liftEntry x b = a+1 ↔ x = a := by
  cases b <;> by_cases h : x = 0 <;> simp [liftEntry, h] <;> omega

 theorem lift_positive_le (x a : Nat) (b : Bool) (_ha : 0 < a) :
    liftEntry x b <= a+1 ↔ x <= a := by
  cases b <;> by_cases h : x = 0 <;> simp [liftEntry, h] <;> omega

 theorem deletion_positive (x r a : Nat) (ha : 0 < a) :
    x-r = a ↔ x = r+a := by omega

 theorem deletion_threshold (x r a : Nat) : x-r <= a ↔ x <= r+a := by omega

 theorem first_zero_converted (j i : Nat) (hi : 1 <= i) (hij : i <= j) :
    ¬ retained j i 1 ↔ i = j := by
  by_cases he : i = 1 <;> simp [retained, he] <;> omega

 theorem last_zero_converted (k j i : Nat) (_hi : 1 <= i) (hij : i <= j) (hjk : j <= k) :
    ¬ retained j i k ↔ i = 1 ∨ j < k := by
  by_cases he : i = 1 <;> simp [retained, he] <;> omega

 theorem omitted_index_inverse (j i : Nat) (hi : 1 < i) (hij : i <= j) :
    1 <= j-i+1 ∧ j-i+1 < j ∧ j-(j-i+1)+1 = i := by omega

 theorem block_index_inverse (j h : Nat) (hh : 1 <= h) (hhj : h < j) :
    1 < j-h+1 ∧ j-h+1 <= j ∧ j-(j-h+1)+1 = h := by omega

 theorem only_last_zero (k j i : Nat) (hi : 1 <= i) (hij : i <= j) (hjk : j <= k) :
    (∀ t, 1 <= t → t <= k → (retained j i t ↔ t < k)) ↔ j = k ∧ i = 1 := by
  constructor
  · intro H
    by_cases hlt : j < k
    · have h := H j (by omega) (by omega)
      have hk := H k (by omega) (by omega)
      by_cases he : i = 1
      · simp [retained, he] at h
        omega
      · have ho := H (j+1) (by omega) (by omega)
        simp [retained, he] at h ho hk
        -- j itself is retained for i>1; if k=j+1, the selected mask
        -- would retain all j old zeros, but its omitted index is <j.
        have hbad := H (j-i+1) (by omega) (by omega)
        simp [retained, he] at hbad
        omega
    · have heq : j = k := by omega
      have hk := H k (by omega) (by omega)
      by_cases he : i = 1
      · exact ⟨heq, he⟩
      · simp [retained, he] at hk
        omega
  · rintro ⟨rfl, rfl⟩ t _ _
    simp [retained]

#print axioms lift_zero
#print axioms lift_one
#print axioms lift_positive_eq
#print axioms lift_positive_le
#print axioms deletion_positive
#print axioms deletion_threshold
#print axioms first_zero_converted
#print axioms last_zero_converted
#print axioms omitted_index_inverse
#print axioms block_index_inverse
#print axioms only_last_zero

end LinFuTruncationCritic
