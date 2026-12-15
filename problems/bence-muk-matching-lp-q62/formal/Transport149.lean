import Std

namespace Transport149

inductive PointwiseLE : List Nat → List Nat → Prop where
  | nil : PointwiseLE [] []
  | cons {x y : Nat} {xs ys : List Nat} : x ≤ y → PointwiseLE xs ys → PointwiseLE (x :: xs) (y :: ys)

/-- A list of inequalities can be summed. -/
theorem sum_le_of_pointwise (xs ys : List Nat) (h : PointwiseLE xs ys) :
    xs.sum ≤ ys.sum := by
  induction h with
  | nil => simp
  | cons hxy hrest ih => simp only [List.sum_cons]; omega

/-- Integer-weighted average of actual pair and matching constraints. -/
structure Row where
  gain : Nat
  load : List Nat
  weight : Nat

def lhs (rs : List Row) : Nat := (rs.map fun r => r.weight * r.gain).sum
def rhs (rs : List Row) : Nat := (rs.map fun r => r.weight * r.load.sum).sum

theorem weightedRows (rs : List Row) (h : ∀ r ∈ rs, r.gain ≤ r.load.sum) :
    lhs rs ≤ rhs rs := by
  induction rs with
  | nil => simp [lhs, rhs]
  | cons r rs ih =>
    have hr := Nat.mul_le_mul_left r.weight (h r (by simp))
    have hs := ih (fun s hs => h s (by simp [hs]))
    simp only [lhs, rhs, List.map_cons, List.sum_cons] at *
    omega

theorem sum_le_length_mul (xs : List Nat) (D : Nat) (h : ∀ d ∈ xs, d ≤ D) :
    xs.sum ≤ xs.length * D := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun d hd => h d (by simp [hd]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- Exact bound from transported initial loads, unit terminal capacities,
    and dropped source units, each costing at most the deficit denominator. -/
theorem routingBound
    (rs : List Row) (sent arrived discarded capacities : List Nat) (D lost : Nat)
    (validRows : ∀ r ∈ rs, r.gain ≤ r.load.sum)
    (sourceAccounting : rhs rs = sent.sum + discarded.sum)
    (pathsMonotone : PointwiseLE sent arrived)
    (terminalCapacity : arrived.sum ≤ capacities.sum)
    (dropCount : discarded.length = lost)
    (dropBound : ∀ d ∈ discarded, d ≤ D) :
    lhs rs ≤ capacities.sum + lost * D := by
  have hw := weightedRows rs validRows
  have hp := sum_le_of_pointwise sent arrived pathsMonotone
  have hd := sum_le_length_mul discarded D dropBound
  rw [dropCount] at hd
  omega

/-- A single cut charges a pair group only when every possible target
    belongs to the cut. In particular its charge never exceeds that of
    any individual pair choice. -/
def charge (cut : Nat → Bool) (targets : List Nat) : Nat :=
  if targets.all cut then 1 else 0

def indicator (cut : Nat → Bool) (s : Nat) : Nat := if cut s then 1 else 0

theorem groupChargeLe (cut : Nat → Bool) (targets : List Nat) (s : Nat)
    (hs : s ∈ targets) : charge cut targets ≤ indicator cut s := by
  unfold charge indicator
  split
  next h =>
    have hs' : cut s = true := List.all_eq_true.mp h s hs
    simp [hs']
  next => simp

/-- A nonnegative weighted mixture of cuts is a valid lower bound for
    every actual pair target. -/
theorem mixedChargeLe (cuts : List (Nat × (Nat → Bool))) (targets : List Nat)
    (s : Nat) (hs : s ∈ targets) :
    (cuts.map fun q => q.1 * charge q.2 targets).sum ≤
    (cuts.map fun q => q.1 * indicator q.2 s).sum := by
  induction cuts with
  | nil => simp
  | cons q qs ih =>
    have h := Nat.mul_le_mul_left q.1 (groupChargeLe q.2 targets s hs)
    simp only [List.map_cons, List.sum_cons]
    omega

/-- If every cut is a later upset, its weighted deficit function is monotone. -/
theorem mixedDeficitMonotone (cuts : List (Nat × (Nat → Bool)))
    (a b : Nat) (h : ∀ q ∈ cuts, q.2 a = true → q.2 b = true) :
    (cuts.map fun q => q.1 * indicator q.2 a).sum ≤
    (cuts.map fun q => q.1 * indicator q.2 b).sum := by
  induction cuts with
  | nil => simp
  | cons q qs ih =>
    have hi : indicator q.2 a ≤ indicator q.2 b := by
      unfold indicator
      split
      next ha => simp [h q (by simp) ha]
      next => simp
    have hm := Nat.mul_le_mul_left q.1 hi
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp only [List.map_cons, List.sum_cons]
    omega

end Transport149
