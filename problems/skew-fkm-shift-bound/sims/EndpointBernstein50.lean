import Lean

def endpointFactor (C s : Nat) : Int × Int :=
  (Int.ofNat (C + 1 - s), Int.ofNat (C - s))

def AllNonneg : List (Int × Int) → Prop
  | [] => True
  | (a, b) :: xs => 0 ≤ a ∧ 0 ≤ b ∧ AllNonneg xs

def wordCoeffs : List (Int × Int) → Nat → Int
  | [], k => if k = 0 then 1 else 0
  | (a, b) :: xs, k =>
      a * wordCoeffs xs k + (if k = 0 then 0 else b * wordCoeffs xs (k - 1))

def BoundedShifts (C : Nat) : List Nat → Prop
  | [] => True
  | s :: ss => s ≤ C ∧ BoundedShifts C ss

def endpointFactors (C : Nat) : List Nat → List (Int × Int)
  | [] => []
  | s :: ss => endpointFactor C s :: endpointFactors C ss

theorem endpointFactor_constant_pos (C s : Nat) (h : s ≤ C) :
    0 < (endpointFactor C s).1 := by
  simp [endpointFactor]
  omega

theorem endpointFactor_linear_nonneg (C s : Nat) (_h : s ≤ C) :
    0 ≤ (endpointFactor C s).2 := by
  simp [endpointFactor]


theorem endpointFactor_ratio_bound (C s : Nat) (h : s ≤ C) :
    (Int.ofNat (C + 1)) * (endpointFactor C s).2 ≤
      (Int.ofNat C) * (endpointFactor C s).1 := by
  have hNat : C + 1 - s = C - s + 1 := by omega
  have hcast : Int.ofNat (C + 1 - s) = Int.ofNat (C - s) + 1 := by
    rw [hNat, Int.ofNat_eq_natCast, Int.natCast_add]
    rfl
  have hle : Int.ofNat (C - s) ≤ Int.ofNat C := by
    apply Int.ofNat_le.mpr
    omega
  change (Int.ofNat (C + 1)) * Int.ofNat (C - s) ≤
    Int.ofNat C * Int.ofNat (C + 1 - s)
  rw [hcast]
  rw [Int.ofNat_eq_natCast, Int.natCast_add]
  calc
    (Int.ofNat C + 1) * Int.ofNat (C - s) =
        Int.ofNat C * Int.ofNat (C - s) + Int.ofNat (C - s) := by simp [Int.add_mul]
    _ ≤ Int.ofNat C * Int.ofNat (C - s) + Int.ofNat C :=
        Int.add_le_add_left hle _
    _ = Int.ofNat C * (Int.ofNat (C - s) + 1) := by simp [Int.mul_add]

theorem wordCoeffs_nonneg : ∀ (xs : List (Int × Int)), AllNonneg xs → ∀ k,
    0 ≤ wordCoeffs xs k := by
  intro xs
  induction xs with
  | nil =>
      intro _ k
      cases k with
      | zero => simp [wordCoeffs]
      | succ k => simp [wordCoeffs]
  | cons pair xs ih =>
      intro h k
      rcases pair with ⟨a, b⟩
      rcases h with ⟨ha, hb, hxs⟩
      simp only [wordCoeffs]
      have hA : 0 ≤ a * wordCoeffs xs k := Int.mul_nonneg ha (ih hxs k)
      have hB : 0 ≤ (if k = 0 then 0 else b * wordCoeffs xs (k - 1)) := by
        by_cases hk : k = 0
        · simp [hk]
        · simp [hk]
          exact Int.mul_nonneg hb (ih hxs (k - 1))
      exact Int.add_nonneg hA hB

theorem endpointFactors_nonneg (C : Nat) : ∀ ss : List Nat,
    BoundedShifts C ss → AllNonneg (endpointFactors C ss) := by
  intro ss
  induction ss with
  | nil =>
      intro _
      simp [endpointFactors, AllNonneg]
  | cons s ss ih =>
      intro h
      rcases h with ⟨hs, hss⟩
      have hc := endpointFactor_constant_pos C s hs
      have hl := endpointFactor_linear_nonneg C s hs
      have ht := ih hss
      simp only [endpointFactors, AllNonneg]
      exact ⟨by omega, hl, ht⟩

theorem endpointWordCoeffs_nonneg (C : Nat) (ss : List Nat)
    (h : BoundedShifts C ss) (k : Nat) :
    0 ≤ wordCoeffs (endpointFactors C ss) k := by
  exact wordCoeffs_nonneg (endpointFactors C ss) (endpointFactors_nonneg C ss h) k

theorem wordCoeffs_cons_recurrence (a b : Int) (xs : List (Int × Int)) (k : Nat) :
    wordCoeffs ((a, b) :: xs) k =
      a * wordCoeffs xs k + (if k = 0 then 0 else b * wordCoeffs xs (k - 1)) := by
  rfl

theorem wordCoeffs_empty_constant : wordCoeffs [] 0 = 1 := by
  rfl
