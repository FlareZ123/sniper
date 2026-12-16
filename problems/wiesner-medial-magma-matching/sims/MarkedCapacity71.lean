import Std

namespace MarkedCapacity71

def bit : Bool → Nat
  | false => 0
  | true => 1

/-- A shared unordered cell can serve both marked incidences only at a
    common marked color, and can serve either only at a marked color. -/
theorem pair_bound (x y unionHit interHit : Bool)
    (hu : (x || y) = true → unionHit = true)
    (hi : (x && y) = true → interHit = true) :
    bit x + bit y ≤ bit unionHit + bit interHit := by
  cases x <;> cases y <;> cases unionHit <;> cases interHit <;>
    simp_all [bit]

/-- Add independently valid cell capacities over an arbitrary finite list. -/
theorem sum_bound {α : Type} (f g : α → Nat) (xs : List α)
    (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : f x ≤ g x := h x (by simp)
    have ht : (xs.map f).sum ≤ (xs.map g).sum :=
      ih (fun y hy => h y (by simp [hy]))
    simpa using Nat.add_le_add hx ht

/-- Distinct high colors cannot both consume a cross-edge twice. -/
theorem disjoint_pair_bound (x y : Bool) (h : (x && y) = false) :
    bit x + bit y ≤ 1 := by
  cases x <;> cases y <;> simp_all [bit]

-- Four-row example: each individual binary color degree vector is realizable.
def C0 : List (List Nat) := [[0,0,0,0],[0,0,0,0],[0,0,1,1],[0,0,1,1]]
def C1 : List (List Nat) := [[0,1,0,0],[1,1,0,1],[0,0,0,0],[0,1,0,1]]
def C2 : List (List Nat) := [[1,1,1,0],[1,0,0,0],[1,0,1,0],[0,0,0,0]]
def symmetric (M : List (List Nat)) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    M[i]![j]! == M[j]![i]!
theorem color0 : C0.map List.sum = [0,0,2,2] ∧ symmetric C0 = true := by decide
theorem color1 : C1.map List.sum = [1,3,0,2] ∧ symmetric C1 = true := by decide
theorem color2 : C2.map List.sum = [3,1,2,0] ∧ symmetric C2 = true := by decide

def H : List (List Nat) := [[0,1,3],[0,3,1],[2,0,2],[2,2,0]]
def marks : List (List Nat) := [[2],[1],[0,2],[0,1]]
def L : Nat := ((List.range 4).map fun i => (marks[i]!.map fun z => H[i]![z]!).sum).sum
def edgecap (i j : Nat) : Nat :=
  if i == j then bit (!marks[i]!.isEmpty)
  else bit (!(marks[i]! ++ marks[j]!).isEmpty) +
       bit (marks[i]!.any fun z => marks[j]!.contains z)
def R : Nat := ((List.range 4).map fun i =>
    ((List.range (4-i)).map fun d => edgecap i (i+d)).sum).sum
theorem strict_example : L = 14 ∧ R = 13 ∧ R < L := by decide

#print axioms pair_bound
#print axioms sum_bound
#print axioms disjoint_pair_bound
#print axioms color0
#print axioms color1
#print axioms color2
#print axioms strict_example
end MarkedCapacity71
