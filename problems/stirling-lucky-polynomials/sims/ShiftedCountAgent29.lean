import Std

/-
The multiplicity-function form of the multiset shift identity
  M + {A} = map Nat.succ M + {A-k}.
The recurrence alone forces the multiplicity function to be exactly one
on [A-k,A) and zero elsewhere; no finite-support hypothesis is needed.
-/
theorem shifted_count_forces_interval
    (m : Nat -> Nat) (A k : Nat) (hk : 0 < k) (hka : k <= A)
    (hcount : forall x, m x + (if x = A then 1 else 0) =
      (if x = 0 then 0 else m (x - 1)) + (if x = A - k then 1 else 0)) :
    forall x, m x = if A - k <= x /\ x < A then 1 else 0 := by
  have hA : 0 < A := by omega
  intro x
  induction x with
  | zero =>
      have hz := hcount 0
      simp [hA] at hz
      by_cases hB : A - k = 0
      · simp [hB] at hz
        simp [hB]
        omega
      · simp [hB] at hz
        simp [hB]
        omega
  | succ x ih =>
      have hs := hcount (x + 1)
      simp [Nat.succ_ne_zero] at hs
      by_cases hB : x + 1 = A - k
      · have hAneq : Not (x + 1 = A) := by omega
        simp [hB, hAneq] at hs
        have hprev : m x = 0 := by
          rw [ih]
          have hx : x < A - k := by omega
          simp [Nat.not_le_of_gt hx]
        rw [hprev] at hs
        simp [hB]
        omega
      · by_cases hAeq : x + 1 = A
        · simp [hAeq, hB] at hs
          have hprev : A - k <= x /\ x < A := by omega
          rw [ih, if_pos hprev] at hs
          simp [hAeq, hB]
          omega
        · simp [hAeq, hB] at hs
          by_cases hmid : A - k <= x + 1 /\ x + 1 < A
          · have hprev : A - k <= x /\ x < A := by omega
            rw [ih, if_pos hprev] at hs
            simp [hmid]
            omega
          · have hprev : !(A - k <= x /\ x < A) := by
              intro hp
              apply hmid
              constructor <;> omega
            rw [ih, if_neg hprev] at hs
            simp [hmid]
            omega

/-- The actual multiset-shift identity implies the multiplicity recurrence above. -/
theorem shifted_multiset_forces_interval
    (M : Multiset Nat) (A k : Nat) (hk : 0 < k) (hka : k <= A)
    (hM : M + ({A} : Multiset Nat) = M.map Nat.succ + ({A-k} : Multiset Nat)) :
    forall x, Multiset.count x M = if A - k <= x /\\ x < A then 1 else 0 := by
  apply shifted_count_forces_interval (m := fun x => Multiset.count x M) A k hk hka
  intro x
  have hx := congrArg (fun s : Multiset Nat => Multiset.count x s) hM
  have hmap : Multiset.count x (M.map Nat.succ) =
      (if x = 0 then 0 else Multiset.count (x - 1) M) := by
    cases x with
    | zero => simp
    | succ y => simp
  simpa [Multiset.count_add, Multiset.count_singleton, hmap] using hx
