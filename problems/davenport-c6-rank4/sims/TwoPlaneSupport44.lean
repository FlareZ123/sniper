import Lean
open Lean.Grind

set_option maxHeartbeats 0
set_option maxRecDepth 20000

namespace TwoPlaneSupport44

/-- Boolean support of the two coordinates of each Walsh vector. -/
def vec (row : Nat) (i : Nat) : Nat :=
  if i == 0 then 1 else if i == 1 then 2 else
    (row / (4 ^ (i-2))) % 4

def nz (row : Nat) (i j : Nat) : Nat := if Nat.testBit (vec row i) j then 1 else 0

/-- Count active monomials of a single trilinear evaluation. -/
def count (a b : Nat) (m : Nat) (i j : Nat) : Nat :=
  nz a i 0 * nz b j 0 * (if m.testBit 0 then 1 else 0) +
  nz a i 0 * nz b j 1 * (if m.testBit 1 then 1 else 0) +
  nz a i 1 * nz b j 0 * (if m.testBit 2 then 1 else 0) +
  nz a i 1 * nz b j 1 * (if m.testBit 3 then 1 else 0)

/-- A zero polynomial equation cannot have precisely one nonzero term.
    For a nonzero constant on the right, count it as a term. -/
def sliceOK (a b k m : Nat) : Bool :=
  (List.range 4).all fun i =>
    count a b m i (i ^^^ k) + (if i == 0 && k == 0 then 1 else 0) != 1

def masks (k : Nat) : List Nat :=
  if k == 0 then [1,3,5,7] else if k == 1 then [8,9] else List.range 16
def options (a b k : Nat) := (masks k).filter (sliceOK a b k)

def orbitOK (a b m0 m1 m2 m3 : Nat) : Bool :=
  let ms := #[m0,m1,m2,m3]
  (List.range 4).all fun j => (List.range 4).all fun k =>
    ((List.range 4).map (fun i => count a b ms[i ^^^ k]! i (i ^^^ j))).sum +
      (if j == 0 && k == 0 then 1 else 0) != 1

def hasSupport (a b : Nat) : Bool :=
  (options a b 0).any fun m0 => (options a b 1).any fun m1 =>
    (options a b 2).any fun m2 => (options a b 3).any fun m3 =>
      orbitOK a b m0 m1 m2 m3

/-- Both products in the determinant are zero (not just equal). -/
def detBothZero (a b : Nat) : Bool :=
  nz a 2 0 * nz a 3 1 * nz b 2 1 * nz b 3 0 == 0 &&
  nz a 2 1 * nz a 3 0 * nz b 2 0 * nz b 3 1 == 0

def allExtra (r : Nat) : Bool := vec r 2 != 0 && vec r 3 != 0
def rows : List Nat := (List.range 16).filter allExtra
def noSparseAt (a : Nat) : Bool := rows.all fun b => !detBothZero a b || !hasSupport a b

/-- Nine small kernel checks replace enumeration of field-valued amplitudes.
    The rows are precisely all pairs of nonempty two-bit supports. -/
theorem support5 : noSparseAt 5 = true := by decide
theorem support6 : noSparseAt 6 = true := by decide
theorem support7 : noSparseAt 7 = true := by decide
theorem support9 : noSparseAt 9 = true := by decide
theorem support10 : noSparseAt 10 = true := by decide
theorem support11 : noSparseAt 11 = true := by decide
theorem support13 : noSparseAt 13 = true := by decide
theorem support14 : noSparseAt 14 = true := by decide
theorem support15 : noSparseAt 15 = true := by decide

theorem allSupports : rows.all noSparseAt = true := by decide

#print axioms allSupports
end TwoPlaneSupport44
