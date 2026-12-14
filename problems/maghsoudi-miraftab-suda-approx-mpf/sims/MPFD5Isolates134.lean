import Std
namespace MPFD5Isolates134
def edgeIndex (i j : Nat) : Nat :=
  let a := min i j
  let b := max i j
  (a * (11 - a)) / 2 + b - a - 1
def adj (m i j : Nat) : Nat :=
  if i = j then 0 else if m.testBit (edgeIndex i j) then 1 else 0
def entry (b c i j : Nat) : Nat :=
  (List.range 6).foldl (fun s k => s + adj b i k * adj c k j) 0
def mismatchCount (b c a : Nat) : Nat :=
  (List.range 6).foldl
    (fun s i => s + (List.range 6).foldl
      (fun t j => t + if entry b c i j == adj a i j then 0 else 1) 0) 0
def degree (a i : Nat) : Nat :=
  (List.range 6).foldl (fun s j => s + adj a i j) 0
def degreeVector (a : Nat) : List Nat := (List.range 6).map (degree a)
def edgeCount (a : Nat) : Nat :=
  (List.range 15).foldl (fun s i => s + if a.testBit i then 1 else 0) 0
def edgeDisjoint (b c : Nat) : Bool :=
  (List.range 6).all (fun i => (List.range 6).all (fun j => adj b i j * adj c i j == 0))
-- Edge masks use the lexicographic order 01,02,03,04,05,12,...,45.
example : mismatchCount 2 1 32 = 1 := by decide
example : mismatchCount 74 36 4609 = 1 := by decide
example : mismatchCount 587 36 4675 = 1 := by decide
example : edgeDisjoint 2 1 = true := by decide
example : edgeDisjoint 74 36 = true := by decide
example : edgeDisjoint 587 36 = true := by decide
example : edgeCount 32 = 1 := by decide
example : edgeCount 4609 = 3 := by decide
example : edgeCount 4675 = 5 := by decide
example : mismatchCount 0 0 0 = 0 := by decide
example : mismatchCount 66 36 513 = 0 := by decide
example : mismatchCount 579 36 579 = 0 := by decide
example : degreeVector 32 = [0, 1, 1, 0, 0, 0] := by decide
example : degreeVector 4609 = [1, 1, 1, 2, 1, 0] := by decide
example : degreeVector 4675 = [2, 2, 2, 3, 1, 0] := by decide
example : edgeCount 0 = 0 := by decide
example : edgeCount 513 = 2 := by decide
example : edgeCount 579 = 4 := by decide
end MPFD5Isolates134
