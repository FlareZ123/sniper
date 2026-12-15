import Lean

namespace VincularSuccession10

def pA : List Nat := [3, 2, 4, 1]
def pB : List Nat := [3, 4, 2, 1]

def has2314 (p : List Nat) : Bool :=
  (List.range p.length).any fun i =>
    (List.range p.length).any fun j =>
      (List.range p.length).any fun k =>
        decide (i + 1 < j ∧ j < k ∧ k < p.length) &&
        decide (p[j]! < p[i]! ∧ p[i]! < p[i + 1]! ∧ p[i + 1]! < p[k]!)

def avoids2314 (p : List Nat) : Bool := !(has2314 p)

def rminCount (p : List Nat) : Nat :=
  (List.range p.length).countP fun i =>
    (List.range p.length).all fun j => decide (j ≤ i ∨ p[i]! < p[j]!)

def lminCount (p : List Nat) : Nat :=
  (List.range p.length).countP fun i =>
    (List.range p.length).all fun j => decide (i ≤ j ∨ p[i]! < p[j]!)

def ascentTop (p : List Nat) : List Nat :=
  (List.range (p.length - 1)).filterMap fun i =>
    if p[i]! < p[i + 1]! then some p[i + 1]! else none

def minOpt : List Nat → Option Nat
  | [] => none
  | x :: xs => match minOpt xs with
    | none => some x
    | some y => some (min x y)

def labelF (p : List Nat) : Nat × Nat × Nat × Nat × Nat :=
  let n := p.length
  let u := match minOpt (ascentTop p) with
    | some m => m - 1
    | none => n
  (rminCount p, u, p.headD 0,
    (List.range (n - 1)).countP fun i => decide (p[i]! < p[i + 1]!),
    lminCount p)

def insertMax (p : List Nat) (pos : Nat) : List Nat :=
  p.take pos ++ [p.length + 1] ++ p.drop pos

def childCount (p : List Nat) : Nat :=
  (List.range (p.length + 1)).countP fun pos =>
    avoids2314 (insertMax p pos)

theorem same_label_different_child_count :
    avoids2314 pA = true ∧ avoids2314 pB = true ∧
    labelF pA = labelF pB ∧ labelF pA = (1, 3, 3, 1, 3) ∧
    childCount pA = 4 ∧ childCount pB = 3 := by
  decide

#print axioms same_label_different_child_count

end VincularSuccession10
