import Lean

def natWordCoeffs : List Nat → Nat → Nat
  | [], k => if k = 0 then 1 else 0
  | a :: xs, k => a * natWordCoeffs xs k +
      (if k = 0 then 0 else natWordCoeffs xs (k - 1))

def positiveCount (xs : List Nat) : Nat :=
  (xs.filter (fun a => 0 < a)).length

theorem positiveCount_cons (a : Nat) (xs : List Nat) :
    positiveCount (a :: xs) = positiveCount xs + (if 0 < a then 1 else 0) := by
  by_cases ha : 0 < a <;> simp [positiveCount, ha]

theorem natWordCoeffs_pos_iff (xs : List Nat) (k : Nat) :
    0 < natWordCoeffs xs k ↔
      k ≤ xs.length ∧ positiveCount xs ≥ xs.length - k := by
  induction xs generalizing k with
  | nil =>
      cases k <;> simp [natWordCoeffs, positiveCount]
  | cons a xs ih =>
      cases k with
      | zero =>
          simp only [natWordCoeffs, Nat.zero_sub, Nat.zero_le]
          rw [positiveCount_cons]
          have hcount : positiveCount xs ≤ xs.length := by
            exact List.length_filter_le _ _
          constructor
          · intro h
            have ha : 0 < a := Nat.pos_of_mul_pos_right h
            have hc : 0 < natWordCoeffs xs 0 := Nat.pos_of_mul_pos_left h
            have hp := (ih 0).mp hc
            simp [ha]
            omega
          · intro h
            have ha : 0 < a := by
              by_cases ha : 0 < a
              · exact ha
              · simp [ha] at h
                omega
            have hp : positiveCount xs ≥ xs.length := by
              simp [ha] at h
              omega
            have hc := (ih 0).mpr ⟨by omega, by omega⟩
            exact Nat.mul_pos ha hc
      | succ k =>
          simp only [natWordCoeffs, Nat.succ_ne_zero, ite_false, Nat.succ_sub_one]
          have hrec :
              (0 < a * natWordCoeffs xs (k + 1) + natWordCoeffs xs k) ↔
              ((0 < a) ∧ (0 < natWordCoeffs xs (k + 1))) ∨
                0 < natWordCoeffs xs k := by
            by_cases ha : 0 < a
            · simp [Nat.add_pos_iff_pos_or_pos, ha]
            · have ha0 : a = 0 := by omega
              simp [ha0]
          rw [hrec, positiveCount_cons, ih (k + 1), ih k]
          by_cases ha : 0 < a <;> simp [ha] <;> omega

/-- The coefficient of z^k in a product of factors (a + z) is positive
exactly when at least N-k of the constants a are positive. -/
theorem wordCoefficient_positive_iff (constants : List Nat) (k : Nat) :
    0 < natWordCoeffs constants k ↔
      k ≤ constants.length ∧
        (constants.filter (fun a => 0 < a)).length ≥ constants.length - k := by
  simpa [positiveCount] using natWordCoeffs_pos_iff constants k
