import Lean

/-!
For a word of even length N with shifts s_i in [0,C], put
  t = -C - 1 + z/(1+z).
Then
  (1+z)(t+s_i) = -(C+1-s_i) -(C-s_i)z.
The N minus signs cancel. The coefficient recurrence below is the exact
recurrence for the resulting product of factors
  (C+1-s_i) + (C-s_i)z.
-/

def endpointFactor (C s : Nat) : Nat × Nat := (C + 1 - s, C - s)

def wordCoeffs : List (Nat × Nat) → Nat → Nat
  | [], k => if k = 0 then 1 else 0
  | (a, b) :: xs, k =>
      a * wordCoeffs xs k + (if k = 0 then 0 else b * wordCoeffs xs (k - 1))

theorem endpointFactor_constant_pos (C s : Nat) (_h : s ≤ C) :
    0 < (endpointFactor C s).1 := by
  simp [endpointFactor]
  omega

theorem endpointFactor_linear_nonneg (C s : Nat) (_h : s ≤ C) :
    0 ≤ (endpointFactor C s).2 := by
  exact Nat.zero_le _

theorem wordCoeffs_nonneg (xs : List (Nat × Nat)) (k : Nat) :
    0 ≤ wordCoeffs xs k := by
  exact Nat.zero_le _

theorem wordCoeffs_cons_recurrence (a b : Nat) (xs : List (Nat × Nat)) (k : Nat) :
    wordCoeffs ((a, b) :: xs) k =
      a * wordCoeffs xs k + (if k = 0 then 0 else b * wordCoeffs xs (k - 1)) := by
  rfl

theorem wordCoeffs_empty_constant : wordCoeffs [] 0 = 1 := by
  rfl

theorem wordCoeffs_empty_positive (k : Nat) (h : 0 < k) : wordCoeffs [] k = 0 := by
  simp [wordCoeffs, Nat.ne_of_gt h]
