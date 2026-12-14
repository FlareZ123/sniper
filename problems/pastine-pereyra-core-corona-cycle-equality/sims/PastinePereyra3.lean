import Std

namespace PastinePereyra3

-- A cut-vertex has two conditional optima, with nonnegative loss
-- for including the cut vertex before assigning its demand.
def gain (w t : Nat) : Nat := w - t

theorem binary_split (w t u : Nat) :
    gain (min w t) t + gain (w - min w t) u = gain w (t + u) := by
  unfold gain
  omega

theorem zero_one_split (w t : Nat) (hw : w <= 1) :
    min w t <= 1 ∧ w - min w t <= 1 := by omega

theorem glue_conditional (a b w t u : Nat) :
    (a + gain (min w t) t) + (b + gain (w - min w t) u) =
      a + b + gain w (t + u) := by
  rw [← binary_split w t u]
  omega

-- Each edge contributes two vertices, one to cost; a cycle of length
-- 2h+1 contributes h; a singleton contributes one to both.
inductive Part where
  | singleton | edge | odd (h : Nat)
  deriving DecidableEq, Repr

def Part.order : Part → Nat
  | .singleton => 1 | .edge => 2 | .odd h => 2*h+1

def Part.cost : Part → Nat
  | .singleton => 1 | .edge => 1 | .odd h => h

def Part.oddCount : Part → Nat
  | .odd _ => 1 | _ => 0

def Part.singleCount : Part → Nat
  | .singleton => 1 | _ => 0

def total (f : Part → Nat) (ps : List Part) : Nat := (ps.map f).sum

theorem partition_defect (ps : List Part) :
    (total Part.order ps : Int) - 2*(total Part.cost ps : Int) =
    (total Part.oddCount ps : Int) - (total Part.singleCount ps : Int) := by
  induction ps with
  | nil => simp [total]
  | cons p ps ih =>
    cases p <;> simp [total, Part.order, Part.cost, Part.oddCount, Part.singleCount] at * <;> omega

theorem core_empty_defect (ps : List Part) (hq : total Part.singleCount ps = 0)
    (a : Nat) (ha : total Part.cost ps = a) :
    (total Part.order ps : Int) - 2*(a : Int) = total Part.oddCount ps := by
  have h := partition_defect ps
  omega

-- The first equality implies the middle equality; this is the only
-- graph-theoretic implication used in the arithmetic strictness step.
theorem all_strict_iff (p a c k : Nat) (h1 : p <= 2*a) (h2 : 2*a <= c)
    (_h3 : c <= 2*a+k) (heq : p = 2*a → c = 2*a) :
    (p < 2*a ∧ 2*a < c ∧ c < 2*a+k) ↔ (0 < c-2*a ∧ c-2*a < k) := by
  omega

theorem overlap_strict (sigma tau k : Nat) (h : sigma <= tau) (ho : tau+1 <= k) : sigma < k := by omega

-- Three joined identical copies, plus an independent threshold part.
-- u is the corona size of the input graph; a its independence number.
def jAlpha (a t : Nat) : Nat := max a t
def jCore (a t : Nat) : Nat := if a < t then t else 0
def jCorona (a u t : Nat) : Nat := if a < t then t else if a = t then 3*u+t else 3*u

theorem join_threshold (a u t : Nat) (ha : 0 < a) (hu : a <= u) :
    2*jAlpha a t < jCore a t + jCorona a u t ↔ t <= a := by
  unfold jAlpha jCore jCorona
  by_cases h : a < t
  · simp [h, Nat.max_eq_right (by omega : a <= t)]
    omega
  · by_cases he : a = t
    · simp [he]
      omega
    · simp [h, he, Nat.max_eq_left (by omega : t <= a)]
      omega

theorem copy_negative_difference (N t s : Nat) (hN : 0 < N) (hs : s <= N) : s < 2*N+t := by omega

theorem threshold_negative_difference (N t s : Nat) (hN : 0 < N) (ht : t <= N) (hs : s <= t) : s < 3*N := by omega

theorem six_edge_integer_obligation (sigma k : Nat) (h : 0 < sigma ∧ sigma < k) : 2 <= k := by omega

theorem connected_cyclomatic_obligation (n m : Nat) (h : n+1 <= m) : 2 <= m+1-n := by omega

#print axioms binary_split
#print axioms zero_one_split
#print axioms glue_conditional
#print axioms partition_defect
#print axioms core_empty_defect
#print axioms all_strict_iff
#print axioms overlap_strict
#print axioms join_threshold
#print axioms copy_negative_difference
#print axioms threshold_negative_difference
#print axioms six_edge_integer_obligation
#print axioms connected_cyclomatic_obligation

end PastinePereyra3
