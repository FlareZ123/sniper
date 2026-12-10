import Std

namespace SagesEncoding37

abbrev Color := Fin 3
abbrev Hist := Color → Nat

def hist (w : List Color) : Hist := fun c => w.count c

def full (l p r : List Color) (c : Color) : Hist := hist (l ++ [c] ++ p ++ r)

-- Cancel the fixed observed interior symbol and fixed endpoint histogram.
-- The left/right lists below need not agree in order, only in total histogram.
theorem constant_endpoint_pair_injective
    (l₁ r₁ l₂ r₂ p₁ p₂ : List Color) (c : Color)
    (he : ∀ a : Color, (l₁ ++ r₁).count a = (l₂ ++ r₂).count a)
    (hf : full l₁ p₁ r₁ c ≠ full l₂ p₂ r₂ c) : hist p₁ ≠ hist p₂ := by
  intro h
  apply hf
  funext a
  have hp := congrFun h a
  specialize he a
  simp [full, hist, List.count_append, List.count_cons] at *
  omega

-- All k-index subsets, in the same include/exclude sense as combinations.
def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

abbrev allTrue (w : List Bool) : Bool := w.all id

theorem choose_true (xs : List Bool) (k : Nat) :
    (choose k xs).any allTrue = decide (k ≤ xs.count true) := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choose, allTrue]
  | cons x xs ih =>
    cases k with
    | zero => simp [choose, allTrue]
    | succ k =>
      cases x <;> simp [choose, List.any_append, List.any_map, Function.comp_def, allTrue, ih] <;> omega

-- For the negative threshold clauses choose all-false subsets. This is the
-- identical lemma after negating the Boolean input.
theorem choose_false (xs : List Bool) (k : Nat) :
    (choose k xs).any (fun w => w.all (!·)) = decide (k ≤ xs.count false) := by
  induction xs generalizing k with
  | nil => cases k <;> simp [choose]
  | cons x xs ih =>
    cases k with
    | zero => simp [choose]
    | succ k =>
      cases x <;> simp [choose, List.any_append, List.any_map, Function.comp_def, ih] <;> omega

theorem count_bool (xs : List Bool) : xs.count true + xs.count false = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => cases x <;> simp [List.count_cons] <;> omega

-- Exactly the two families of implications in the Python generator.
def thresholdOK (xs : List Bool) (k : Nat) (t : Bool) : Prop :=
  ((choose k xs).any allTrue = true → t = true) ∧
  ((choose (xs.length-k+1) xs).any (fun w => w.all (!·)) = true → t = false)

theorem threshold_exact (xs : List Bool) (k : Nat) (hk : k ≤ xs.length) (t : Bool) :
    thresholdOK xs k t ↔ t = decide (k ≤ xs.count true) := by
  unfold thresholdOK
  rw [choose_true, choose_false]
  have h := count_bool xs
  by_cases hlt : k ≤ xs.count true
  · have hn : ¬ xs.length - k + 1 ≤ xs.count false := by omega
    simp [hlt, hn]
  · have hn : xs.length - k + 1 ≤ xs.count false := by omega
    simp [hlt, hn]

-- Literal lexicographic seating/view enumeration. No externally supplied
-- seating table is part of these definitions.
def words (n : Nat) : List (List Nat) :=
  match n with
  | 0 => [[]]
  | k+1 => (List.range 5).flatMap fun x => (words k).map (x::·)

def arrangements (n : Nat) : List (List Nat) := (words n).filter fun w => decide w.Nodup

def seats := arrangements 5
def pairIDs := arrangements 2
def tripleIDs := arrangements 3

def seatViews (w : List Nat) : List Nat :=
  [pairIDs.idxOf (w.take 2), 40 + tripleIDs.idxOf (w.take 3),
    40 + tripleIDs.idxOf ((w.drop 1).take 3),
    40 + tripleIDs.idxOf ((w.drop 2).take 3),
    20 + pairIDs.idxOf (w.drop 3)]

def incidence := seats.map seatViews

def conflict (a b : List Nat) : Bool := a.any fun x => b.contains x

def conflictCount : Nat :=
  (incidence.zipIdx.flatMap fun (v,i) =>
    (incidence.drop (i+1)).filter (conflict v)).length

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem literal_seats : seats.length = 120 ∧ pairIDs.length = 20 ∧ tripleIDs.length = 60 := by decide

theorem all_view_incidence :
    ((List.range 100).all fun j => (incidence.filter fun w => w.contains j).length == 6) = true := by native_decide

theorem literal_conflict_count : conflictCount = 1260 := by native_decide

#print axioms constant_endpoint_pair_injective
#print axioms choose_true
#print axioms choose_false
#print axioms threshold_exact
#print axioms literal_seats
#print axioms all_view_incidence
#print axioms literal_conflict_count
end SagesEncoding37
