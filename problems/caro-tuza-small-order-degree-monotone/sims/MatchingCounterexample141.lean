import Std
namespace CaroTuza141
abbrev V := Fin 24

def part (v : V) : Nat :=
  if v.val < 2 then 1 else if v.val < 5 then 2 else
  if v.val < 8 then 3 else if v.val < 13 then 4 else
  if v.val < 18 then 5 else 6

def deleted : List (Nat × Nat) := [(5,13),(6,18),(7,19),(14,20),(15,21),(16,22),(17,23)]
def edge (v w : V) : Bool :=
  part v != part w && !deleted.contains (min v.val w.val, max v.val w.val)
def deg (v : V) : Nat := ((List.finRange 24).filter (edge v)).length
def edgeCount : Nat := ((List.finRange 24).map fun v =>
  ((List.finRange 24).filter fun w => decide (v.val < w.val) && edge v w).length).sum

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem degree_formula : ∀ v : V, deg v = 23 - part v := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem edgeCount_eq : edgeCount = 227 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem degree_range : ∀ v : V, 17 ≤ deg v ∧ deg v ≤ 22 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem unequal_adjacent : ∀ v w : V, edge v w = true → deg v ≠ deg w := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem simple_symmetric : (∀ v : V, edge v v = false) ∧
  (∀ v w : V, edge v w = edge w v) := by decide

def Mono (up : Bool) : List V → Prop
  | [] => True
  | [_] => True
  | v :: w :: xs => edge v w = true ∧
      (if up then deg v ≤ deg w else deg w ≤ deg v) ∧ Mono up (w :: xs)

theorem asc_bound (v : V) (xs : List V) (h : Mono true (v :: xs)) :
    deg v + xs.length ≤ 22 := by
  induction xs generalizing v with
  | nil => simpa using (degree_range v).2
  | cons w xs ih =>
    simp only [Mono, if_true] at h
    have hb := ih w h.2.2
    have hn := unequal_adjacent v w h.1
    have hle := h.2.1
    simp only [List.length_cons]
    omega

theorem desc_bound (v : V) (xs : List V) (h : Mono false (v :: xs)) :
    17 + xs.length ≤ deg v := by
  induction xs generalizing v with
  | nil => simpa using (degree_range v).1
  | cons w xs ih =>
    simp only [Mono, Bool.false_eq_true, if_false] at h
    have hb := ih w h.2.2
    have hn := unequal_adjacent v w h.1
    have hle := h.2.1
    simp only [List.length_cons]
    omega

theorem monotone_walk_le_six (up : Bool) (xs : List V) (h : Mono up xs) :
    xs.length ≤ 6 := by
  cases xs with
  | nil => simp
  | cons v xs =>
    have hb := degree_range v
    cases up with
    | false => have hh := desc_bound v xs h; simp only [List.length_cons]; omega
    | true => have hh := asc_bound v xs h; simp only [List.length_cons]; omega

-- Enumerate strictly increasing positive partitions. The recursive search
-- retains precisely every next part between lo and the remaining sum.
def parts : Nat → Nat → Nat → List (List Nat)
  | 0, rem, _ => if rem = 0 then [[]] else []
  | k+1, rem, lo => (List.range (rem+1)).flatMap fun a =>
      if lo ≤ a then (parts k (rem-a) (a+1)).map (a :: ·) else []
def missing (p : List Nat) : Nat := (p.map fun a => a*(a-1)/2).sum
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem finite_partition_min :
    ((parts 6 24 1).map missing).min? = some 50 := by decide

theorem proposed_value_226 : 24*23/2 - 50 = 226 := by decide
#print axioms degree_formula
#print axioms edgeCount_eq
#print axioms unequal_adjacent
#print axioms simple_symmetric
#print axioms monotone_walk_le_six
#print axioms finite_partition_min
end CaroTuza141
