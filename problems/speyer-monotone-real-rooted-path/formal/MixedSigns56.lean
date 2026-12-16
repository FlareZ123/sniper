import Std

/-! Arbitrary signed coefficient support. `none` is a frozen coefficient,
    `some true` an increasing one, `some false` a decreasing one.
    `true` in a mask means an imposed zero in the cofactor direction.
    This is the finite combinatorial part of the mixed-sign theorem;
    total positivity, real-rootedness and global compactness are prose. -/
namespace MixedSigns56

inductive Fits : List Bool → List (Option Bool) → Prop where
  | nil (xs) : Fits [] xs
  | skip (x) : Fits ss xs → Fits ss (x :: xs)
  | take : (x = none ∨ x = some s) → Fits ss xs → Fits (s :: ss) (x :: xs)

def Alt (s : Bool) : List Bool → Prop
  | [] => True
  | t :: ts => t = s ∧ Alt (!s) ts

def MaskOK (s : Bool) : List (Option Bool) → List Bool → Prop
  | [], [] => True
  | x :: xs, z :: zs => (z = false → x = some s) ∧ MaskOK (if z then !s else s) xs zs
  | _, _ => False

def tailMask (s : Bool) : List (Option Bool) → List Bool
  | [] => []
  | x :: xs => if x = some s then false :: tailMask s xs else true :: tailMask (!s) xs

def tailWitness (s : Bool) : List (Option Bool) → List Bool
  | [] => []
  | x :: xs => if x = some s then tailWitness s xs else (!s) :: tailWitness (!s) xs

-- A selected row after the first retained free row has sign opposite
-- to the current cofactor sign. A frozen row accepts either sign.
theorem tailWitness_fits (s : Bool) (xs : List (Option Bool)) : Fits (tailWitness s xs) xs := by
  induction xs generalizing s with
  | nil => exact Fits.nil []
  | cons x xs ih =>
    by_cases h : x = some s
    · simp [tailWitness, h]
      exact Fits.skip (some s) (ih s)
    · simp [tailWitness, h]
      apply Fits.take _ (ih (!s))
      cases x with
      | none => exact Or.inl rfl
      | some t =>
        right
        cases s <;> cases t <;> simp_all

theorem tailWitness_alt (s : Bool) (xs : List (Option Bool)) : Alt (!s) (tailWitness s xs) := by
  induction xs generalizing s with
  | nil => simp [tailWitness, Alt]
  | cons x xs ih =>
    by_cases h : x = some s
    · simpa [tailWitness, h] using ih s
    · simpa [tailWitness, h, Alt] using ih (!s)

theorem tailMask_ok (s : Bool) (xs : List (Option Bool)) : MaskOK s xs (tailMask s xs) := by
  induction xs generalizing s with
  | nil => simp [tailMask, MaskOK]
  | cons x xs ih =>
    by_cases h : x = some s
    · simp [tailMask, h, MaskOK, ih]
    · simp [tailMask, h, MaskOK, ih]

theorem tailMask_length (s : Bool) (xs : List (Option Bool)) : (tailMask s xs).length = xs.length := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x = some s <;> simp [tailMask, h, ih]

theorem tailWitness_length (s : Bool) (xs : List (Option Bool)) :
    (tailWitness s xs).length = (tailMask s xs).count true := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x = some s <;> simp [tailMask, tailWitness, h, ih]

def flipN (s : Bool) : Nat → Bool
  | 0 => s
  | a+1 => !(flipN s a)

theorem flipN_succ_cancel (s : Bool) (a : Nat) : !(flipN s (a+1)) = flipN s a := by
  simp [flipN]

def leadMask (a : Nat) (s : Bool) (xs : List (Option Bool)) : List Bool :=
  List.replicate a true ++ false :: tailMask s xs

def leadWitness (a : Nat) (s : Bool) (xs : List (Option Bool)) : List Bool :=
  match a with
  | 0 => s :: tailWitness s xs
  | a+1 => flipN s (a+1) :: leadWitness a s xs

theorem leadMask_ok (a : Nat) (s : Bool) (xs : List (Option Bool)) :
    MaskOK (flipN s a) (List.replicate a none ++ some s :: xs) (leadMask a s xs) := by
  induction a with
  | zero => simp [flipN, leadMask, MaskOK, tailMask_ok]
  | succ a ih =>
    simp only [leadMask, List.replicate_succ, List.cons_append, MaskOK, Bool.true_eq_false,
      false_implies, true_and, ite_true]
    simpa [flipN, leadMask] using ih

theorem leadWitness_alt (a : Nat) (s : Bool) (xs : List (Option Bool)) :
    Alt (flipN s a) (leadWitness a s xs) := by
  induction a with
  | zero => simp [flipN, leadWitness, Alt, tailWitness_alt]
  | succ a ih => simpa [leadWitness, Alt, flipN] using ih

theorem leadWitness_fits (a : Nat) (s : Bool) (xs : List (Option Bool)) :
    Fits (leadWitness a s xs) (List.replicate a none ++ some s :: xs) := by
  induction a with
  | zero =>
    simp [leadWitness]
    exact Fits.take (Or.inr rfl) (tailWitness_fits s xs)
  | succ a ih =>
    simp only [leadWitness, List.replicate_succ, List.cons_append]
    exact Fits.take (Or.inl rfl) ih

theorem leadWitness_length (a : Nat) (s : Bool) (xs : List (Option Bool)) :
    (leadWitness a s xs).length = (leadMask a s xs).count true + 1 := by
  induction a with
  | zero => simp [leadWitness, leadMask, tailWitness_length]
  | succ a ih =>
    simp only [leadWitness, List.length_cons, leadMask, List.replicate_succ, List.cons_append,
      List.count_cons, beq_self_eq_true, ite_true]
    change (leadWitness a s xs).length + 1 = (leadMask a s xs).count true + 1 + 1
    omega

theorem leadMask_length (a : Nat) (s : Bool) (xs : List (Option Bool)) :
    (leadMask a s xs).length = (List.replicate a none ++ some s :: xs).length := by
  simp [leadMask, tailMask_length]

theorem leadMask_retains (a : Nat) (s : Bool) (xs : List (Option Bool)) :
    false ∈ leadMask a s xs := by
  simp [leadMask]

-- Full all-length signed support selection, not a finite mask enumeration.
theorem arbitrary_signed_support (a : Nat) (s : Bool) (xs : List (Option Bool)) :
    ∃ (mask witness : List Bool) (start : Bool),
      MaskOK start (List.replicate a none ++ some s :: xs) mask ∧
      Fits witness (List.replicate a none ++ some s :: xs) ∧
      Alt start witness ∧
      witness.length = mask.count true + 1 ∧
      mask.length = (List.replicate a none ++ some s :: xs).length ∧
      false ∈ mask := by
  exact ⟨leadMask a s xs, leadWitness a s xs, flipN s a,
    leadMask_ok a s xs, leadWitness_fits a s xs, leadWitness_alt a s xs,
    leadWitness_length a s xs, leadMask_length a s xs, leadMask_retains a s xs⟩

-- Every nonzero difference vector has the required first-free decomposition.
theorem firstFree (xs : List (Option Bool)) (h : ∃ s, some s ∈ xs) :
    ∃ (a : Nat) (s : Bool) (ts : List (Option Bool)),
      xs = List.replicate a none ++ some s :: ts := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    cases x with
    | some s => exact ⟨0, s, xs, rfl⟩
    | none =>
      have ht : ∃ s, some s ∈ xs := by simpa using h
      obtain ⟨a, s, ts, ht⟩ := ih ht
      exact ⟨a+1, s, ts, by simp only [List.replicate_succ, List.cons_append, ht]⟩

theorem arbitrary_pattern (xs : List (Option Bool)) (h : ∃ s, some s ∈ xs) :
    ∃ (mask witness : List Bool) (start : Bool),
      MaskOK start xs mask ∧ Fits witness xs ∧ Alt start witness ∧
      witness.length = mask.count true + 1 ∧ mask.length = xs.length ∧ false ∈ mask := by
  obtain ⟨a, s, ts, ht⟩ := firstFree xs h
  rw [ht]
  exact arbitrary_signed_support a s ts

theorem flipN_not (s : Bool) (a : Nat) : flipN (!s) a = !(flipN s a) := by
  induction a with
  | zero => rfl
  | succ a ih => simp [flipN, ih]

theorem alt_terminal (s : Bool) (ws : List Bool) (h : Alt s ws) (hne : ws ≠ []) :
    ws.getLast? = some (flipN s (ws.length - 1)) := by
  induction ws generalizing s with
  | nil => contradiction
  | cons t ts ih =>
    have h' : t = s ∧ Alt (!s) ts := h
    cases ts with
    | nil => simp [h'.1, flipN]
    | cons u us =>
      have ht := ih (!s) h'.2 (by simp)
      simp only [List.length_cons, Nat.add_sub_cancel] at ht ⊢
      rw [List.getLast?_cons_cons, ht, flipN_not]
      rfl

-- The state in MaskOK is exactly the cofactor row sign, i.e. the
-- initial sign flipped once for each preceding marked row.
theorem mask_prefix (s : Bool) (xs : List (Option Bool)) (mask : List Bool)
    (ok : MaskOK s xs mask) (i : Nat) (hi : mask[i]? = some false) :
    xs[i]? = some (some (flipN s ((mask.take i).count true))) := by
  induction xs generalizing s mask i with
  | nil =>
    cases mask with
    | nil => simp at hi
    | cons z zs => simp [MaskOK] at ok
  | cons x xs ih =>
    cases mask with
    | nil => simp at hi
    | cons z zs =>
      have h' : (z = false → x = some s) ∧ MaskOK (if z then !s else s) xs zs := ok
      cases i with
      | zero =>
        simp at hi
        simp [h'.1 hi, flipN]
      | succ i =>
        have hit : zs[i]? = some false := by simpa using hi
        have ht := ih (if z then !s else s) zs h'.2 i hit
        cases z with
        | false => simpa using ht
        | true =>
          simp only [List.getElem?_cons_succ, List.take_succ_cons, List.count_cons,
            beq_self_eq_true, ite_true, flipN] at ⊢
          simpa [flipN_not] using ht

#print axioms arbitrary_pattern
#print axioms alt_terminal
#print axioms mask_prefix
#print axioms arbitrary_signed_support
#print axioms leadMask_ok
#print axioms leadWitness_fits
#print axioms leadWitness_alt
#print axioms leadWitness_length
end MixedSigns56
