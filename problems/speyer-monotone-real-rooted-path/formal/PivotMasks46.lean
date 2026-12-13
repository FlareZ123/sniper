import Std

/-! Unbounded pivot-mask invariants for the strict tangent construction.
`none` is a frozen row, `some s` a signed free row. A marked row
flips the state; a retained row must have the current sign. -/
namespace PivotMasks46

abbrev Row := Option Bool

def next (s : Bool) : Row → Bool
  | none => !s
  | some t => t

def mark (s : Bool) (x : Row) : Bool := x != some s

def scanMask (s : Bool) : List Row → List Bool
  | [] => []
  | x :: xs => mark s x :: scanMask (next s x) xs

def scanEnd (s : Bool) : List Row → Bool
  | [] => s
  | x :: xs => scanEnd (next s x) xs

def score (s : Bool) (xs : List Row) : Nat := (scanMask s xs).count true

theorem mark_next (s : Bool) (x : Row) :
    next s x = if mark s x then !s else s := by
  cases s <;> cases x <;> simp [next, mark]
  all_goals rename_i b; cases b <;> rfl

theorem score_cons (s : Bool) (x : Row) (xs : List Row) :
    score s (x :: xs) = (if mark s x then 1 else 0) + score (next s x) xs := by
  cases h : mark s x <;> simp [score, scanMask, h, Nat.add_comm]

theorem scanEnd_append (s : Bool) (xs ys : List Row) :
    scanEnd s (xs ++ ys) = scanEnd (scanEnd s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [scanEnd, ih]

theorem score_append (s : Bool) (xs ys : List Row) :
    score s (xs ++ ys) = score s xs + score (scanEnd s xs) ys := by
  induction xs generalizing s with
  | nil => simp [score, scanMask, scanEnd]
  | cons x xs ih =>
    simp only [List.cons_append, score_cons, scanEnd, ih]
    omega

theorem scanEnd_some (s t : Bool) (xs : List Row) :
    scanEnd s (xs ++ [some t]) = t := by
  rw [scanEnd_append]
  rfl

theorem score_some (s t : Bool) :
    score s [some t] = if s = t then 0 else 1 := by
  cases s <;> cases t <;> rfl

theorem score_none_some (s t : Bool) :
    score s [none, some t] = 1 + score s [some (!t)] := by
  cases s <;> cases t <;> rfl

-- The cost between two signed sentinels is invariant under reversal,
-- for arbitrary intervening frozen and nonfrozen rows.
theorem sentinel_reverse (s t : Bool) (xs : List Row) :
    score s (xs ++ [some t]) = score t (xs.reverse ++ [some s]) := by
  induction xs generalizing s t with
  | nil => cases s <;> cases t <;> rfl
  | cons x xs ih =>
    cases x with
    | none =>
      simp only [List.cons_append, List.reverse_cons]
      rw [score_cons]
      change 1 + score (!s) (xs ++ [some t]) = score t ((xs.reverse ++ [none]) ++ [some s])
      rw [List.append_assoc]
      change 1 + score (!s) (xs ++ [some t]) = score t (xs.reverse ++ [none, some s])
      rw [score_append t xs.reverse [none, some s], score_none_some,
        ← Nat.add_assoc, Nat.add_comm (score t xs.reverse) 1, Nat.add_assoc,
        ← score_append t xs.reverse [some (!s)], ← ih (!s) t]
    | some u =>
      simp only [List.cons_append, List.reverse_cons]
      rw [score_cons, score_append t (xs.reverse ++ [some u]) [some s], scanEnd_some, ← ih u t, score_some]
      cases s <;> cases u <;> simp [mark, next, Nat.add_comm]

-- Given a pivot, scan its prefix backward and suffix forward. Starting
-- the ordinary forward scan in the backward scan's final state has
-- exactly the same total number of marks. No finite-size restriction.
theorem pivot_score (p : Bool) (xs ys : List Row) :
    let c := scanEnd p xs.reverse
    score c (xs ++ some p :: ys) = score p xs.reverse + score p ys := by
  dsimp
  have hprefix : xs ++ some p :: ys = (xs ++ [some p]) ++ ys := by simp
  rw [hprefix, score_append, scanEnd_some, sentinel_reverse,
    score_append p xs.reverse [some (scanEnd p xs.reverse)], score_some]
  simp

-- The leftmost state is independent of the chosen nonzero pivot.
def initial (fallback : Bool) : List Row → Bool
  | [] => fallback
  | none :: xs => !(initial fallback xs)
  | some t :: _ => t

theorem reverse_initial (p : Bool) (xs : List Row) :
    scanEnd p xs.reverse = initial p xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | none => simp [List.reverse_cons, scanEnd_append, scanEnd, next, initial, ih]
    | some t => simp [List.reverse_cons, scanEnd_some, initial]

theorem initial_append_some (p q : Bool) (xs ys : List Row) :
    initial q (xs ++ some p :: ys) = initial p xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [initial, ih]

theorem pivot_start_independent (p q : Bool) (xs ys : List Row) :
    scanEnd p xs.reverse = initial q (xs ++ some p :: ys) := by
  rw [reverse_initial, initial_append_some]

-- Mask compatibility is symmetric under reversing all rows and marks
-- and starting from the final mask state.
def MaskOK (s : Bool) : List Row → List Bool → Prop
  | [], [] => True
  | x :: xs, z :: zs => (z = false → x = some s) ∧ MaskOK (if z then !s else s) xs zs
  | _, _ => False

def endMask (s : Bool) : List Bool → Bool
  | [] => s
  | z :: zs => endMask (if z then !s else s) zs

theorem scan_ok (s : Bool) (xs : List Row) : MaskOK s xs (scanMask s xs) := by
  induction xs generalizing s with
  | nil => trivial
  | cons x xs ih =>
    simp only [scanMask, MaskOK]
    constructor
    · intro h
      simpa [mark] using h
    · rw [← mark_next]
      exact ih (next s x)

theorem scan_end_mask (s : Bool) (xs : List Row) :
    endMask s (scanMask s xs) = scanEnd s xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih => simp [scanMask, endMask, scanEnd, ← mark_next, ih]

theorem mask_append (s : Bool) (xs ys : List Row) (ms ns : List Bool)
    (hx : MaskOK s xs ms) (hy : MaskOK (endMask s ms) ys ns) :
    MaskOK s (xs ++ ys) (ms ++ ns) := by
  induction xs generalizing s ms with
  | nil => cases ms <;> simp_all [MaskOK, endMask]
  | cons x xs ih =>
    cases ms with
    | nil => simp [MaskOK] at hx
    | cons z zs =>
      have hh : (z = false → x = some s) ∧ MaskOK (if z then !s else s) xs zs := hx
      exact ⟨hh.1, ih (if z then !s else s) zs hh.2 hy⟩

theorem mask_length (s : Bool) (xs : List Row) (ms : List Bool) (h : MaskOK s xs ms) :
    xs.length = ms.length := by
  induction xs generalizing s ms with
  | nil => cases ms <;> simp_all [MaskOK]
  | cons x xs ih =>
    cases ms with
    | nil => simp [MaskOK] at h
    | cons z zs =>
      have hh : (z = false → x = some s) ∧ MaskOK (if z then !s else s) xs zs := h
      simp [ih _ _ hh.2]

theorem endMask_append (s : Bool) (ms ns : List Bool) :
    endMask s (ms ++ ns) = endMask (endMask s ms) ns := by
  induction ms generalizing s with
  | nil => rfl
  | cons z zs ih => simp [endMask, ih]

theorem endMask_reverse (s : Bool) (ms : List Bool) :
    endMask (endMask s ms) ms.reverse = s := by
  induction ms generalizing s with
  | nil => rfl
  | cons z zs ih =>
    simp only [endMask, List.reverse_cons, endMask_append, ih]
    cases z <;> cases s <;> rfl

theorem mask_reverse (s : Bool) (xs : List Row) (ms : List Bool) (h : MaskOK s xs ms) :
    MaskOK (endMask s ms) xs.reverse ms.reverse := by
  induction xs generalizing s ms with
  | nil => cases ms <;> simp_all [MaskOK, endMask]
  | cons x xs ih =>
    cases ms with
    | nil => simp [MaskOK] at h
    | cons z zs =>
      have hh : (z = false → x = some s) ∧ MaskOK (if z then !s else s) xs zs := h
      simp only [endMask, List.reverse_cons]
      apply mask_append _ _ _ _ _ (ih _ _ hh.2)
      rw [endMask_reverse]
      cases z <;> simp_all [MaskOK]

-- The actual two-sided mask retains the selected pivot and has a
-- valid cofactor orientation at every retained row.
def pivotMask (p : Bool) (xs ys : List Row) : List Bool :=
    (scanMask p xs.reverse).reverse ++ false :: scanMask p ys

theorem pivot_mask_ok (p : Bool) (xs ys : List Row) :
    MaskOK (scanEnd p xs.reverse) (xs ++ some p :: ys) (pivotMask p xs ys) := by
  unfold pivotMask
  have hh := mask_reverse p xs.reverse (scanMask p xs.reverse) (scan_ok p xs.reverse)
  rw [scan_end_mask, List.reverse_reverse] at hh
  apply mask_append _ _ _ _ _ hh
  rw [← scan_end_mask, endMask_reverse]
  exact ⟨fun _ => rfl, scan_ok p ys⟩

theorem pivot_retained (p : Bool) (xs ys : List Row) :
    (pivotMask p xs ys)[xs.length]? = some false := by
  have hl := mask_length p xs.reverse (scanMask p xs.reverse) (scan_ok p xs.reverse)
  have hlen : ((scanMask p xs.reverse).reverse).length = xs.length := by simpa using hl.symm
  simp [pivotMask, ← hlen]

-- The pivoted mask has the same number of marks as the left-to-right
-- canonical mask, for every signed list and every nonzero pivot.
theorem pivot_count (p : Bool) (xs ys : List Row) :
    (pivotMask p xs ys).count true = score (scanEnd p xs.reverse) (xs ++ some p :: ys) := by
  rw [pivot_score]
  simp [pivotMask, score, List.count_append, List.count_reverse]

#print axioms sentinel_reverse
#print axioms pivot_score
#print axioms pivot_start_independent
#print axioms pivot_mask_ok
#print axioms pivot_retained
#print axioms pivot_count
end PivotMasks46
