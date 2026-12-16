import Std

/-!
Combinatorial arithmetic for the 29-primitive normal form at exponents (6,3).
The associated group theory and classical finite representation theorem are
proved in the companion manuscripts; they are not axioms of this file.
-/
namespace LowCube15

inductive Label where
  | pureHigh (u : Nat)
  | pureLow (v : Nat)
  | mixed (v w t : Nat)
  | fork (i : Nat)
  | branch
  | selfDual
  deriving DecidableEq, Repr

def Valid : Label → Prop
  | .pureHigh u => u ≤ 6
  | .pureLow v => v ≤ 3
  | .mixed v w t => v < w ∧ w ≤ 3 ∧ 1 ≤ t ∧ t ≤ 2
  | .fork i => i ≤ 3
  | .branch | .selfDual => True

instance (t : Label) : Decidable (Valid t) := by
  cases t <;> unfold Valid <;> infer_instance

def high : Label → Nat
  | .pureHigh _ | .mixed _ _ _ | .branch => 1
  | .pureLow _ => 0
  | .fork _ | .selfDual => 2

def low : Label → Nat
  | .pureHigh _ => 0
  | .pureLow _ | .mixed _ _ _ | .fork _ => 1
  | .branch | .selfDual => 2

def rank : Label → Nat
  | .pureHigh u | .pureLow u => u
  | .mixed v w t => v + w + t
  | .fork i => 6 + i
  | .branch => 6
  | .selfDual => 9

def dual : Label → Label
  | .pureHigh u => .pureHigh (6 - u)
  | .pureLow v => .pureLow (3 - v)
  | .mixed v w t => .mixed (3 - w) (3 - v) (3 - t)
  | .fork i => .fork (3 - i)
  | .branch => .branch
  | .selfDual => .selfDual

theorem dual_valid (t : Label) (ht : Valid t) : Valid (dual t) := by
  cases t <;> simp only [Valid, dual] at * <;> omega

theorem dual_involutive (t : Label) (ht : Valid t) : dual (dual t) = t := by
  cases t <;> simp only [Valid, dual] at * <;> congr 1 <;> omega

theorem dual_high (t : Label) : high (dual t) = high t := by
  cases t <;> rfl

theorem dual_low (t : Label) : low (dual t) = low t := by
  cases t <;> rfl

theorem dual_rank (t : Label) (ht : Valid t) :
    rank t + rank (dual t) = 6 * high t + 3 * low t := by
  cases t <;> simp only [Valid, rank, dual, high, low] at * <;> omega

def catalog : List Label :=
  [.pureHigh 0, .pureHigh 1, .pureHigh 2, .pureHigh 3,
   .pureHigh 4, .pureHigh 5, .pureHigh 6,
   .pureLow 0, .pureLow 1, .pureLow 2, .pureLow 3,
   .mixed 0 1 1, .mixed 0 1 2, .mixed 0 2 1, .mixed 0 2 2,
   .mixed 0 3 1, .mixed 0 3 2, .mixed 1 2 1, .mixed 1 2 2,
   .mixed 1 3 1, .mixed 1 3 2, .mixed 2 3 1, .mixed 2 3 2,
   .fork 0, .fork 1, .fork 2, .fork 3, .branch, .selfDual]

theorem catalog_length : catalog.length = 29 := by decide

theorem catalog_nodup : catalog.Nodup := by decide

theorem catalog_valid : catalog.all (fun t => decide (Valid t)) = true := by decide

theorem catalog_complete (t : Label) : Valid t ↔ t ∈ catalog := by
  constructor
  · intro ht
    cases t with
    | pureHigh u =>
        have h : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 := by
          unfold Valid at ht
          omega
        rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
    | pureLow v =>
        have h : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 := by
          unfold Valid at ht
          omega
        rcases h with rfl | rfl | rfl | rfl <;> decide
    | mixed v w t =>
        unfold Valid at ht
        have hv : v = 0 ∨ v = 1 ∨ v = 2 := by omega
        have hw : w = 1 ∨ w = 2 ∨ w = 3 := by omega
        have hh : t = 1 ∨ t = 2 := by omega
        rcases hv with rfl | rfl | rfl <;>
          rcases hw with rfl | rfl | rfl <;>
          rcases hh with rfl | rfl <;>
          first | decide | omega
    | fork i =>
        have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
          unfold Valid at ht
          omega
        rcases h with rfl | rfl | rfl | rfl <;> decide
    | branch => decide
    | selfDual => decide
  · intro ht
    exact of_decide_eq_true ((List.all_eq_true.mp catalog_valid) t ht)

def capacityCount (r s : Nat) : Nat :=
  (catalog.filter (fun t => high t == r && low t == s)).length

theorem capacity_counts :
    capacityCount 1 0 = 7 ∧ capacityCount 0 1 = 4 ∧
    capacityCount 1 1 = 12 ∧ capacityCount 2 1 = 4 ∧
    capacityCount 1 2 = 1 ∧ capacityCount 2 2 = 1 := by decide

def listRank (ts : List Label) : Nat := (ts.map rank).sum
def listHigh (ts : List Label) : Nat := (ts.map high).sum
def listLow (ts : List Label) : Nat := (ts.map low).sum

theorem list_dual_involutive (ts : List Label) (ht : ∀ t ∈ ts, Valid t) :
    (ts.map dual).map dual = ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
      simp only [List.map_cons]
      rw [dual_involutive t (ht t (by simp))]
      rw [ih (fun u hu => ht u (by simp [hu]))]

theorem list_dual_rank (ts : List Label) (ht : ∀ t ∈ ts, Valid t) :
    listRank ts + listRank (ts.map dual) =
      6 * listHigh ts + 3 * listLow ts := by
  induction ts with
  | nil => simp [listRank, listHigh, listLow]
  | cons t ts ih =>
      have h := dual_rank t (ht t (by simp))
      have h' := ih (fun u hu => ht u (by simp [hu]))
      simp only [listRank, listHigh, listLow, List.map_cons, List.sum_cons,
        Nat.mul_add] at *
      omega

theorem list_dual_capacities (ts : List Label) :
    listHigh (ts.map dual) = listHigh ts ∧
    listLow (ts.map dual) = listLow ts := by
  induction ts with
  | nil => simp [listHigh, listLow]
  | cons t ts ih =>
      simpa [listHigh, listLow, dual_high, dual_low] using ih

#print axioms dual_valid
#print axioms dual_involutive
#print axioms dual_high
#print axioms dual_low
#print axioms dual_rank
#print axioms catalog_length
#print axioms catalog_nodup
#print axioms catalog_valid
#print axioms catalog_complete
#print axioms capacity_counts
#print axioms list_dual_involutive
#print axioms list_dual_rank
#print axioms list_dual_capacities

end LowCube15
