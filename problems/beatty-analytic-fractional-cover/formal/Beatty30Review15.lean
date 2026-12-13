import Std
namespace Beatty30Review15
def b : Array Nat := #[2,4,6,8,10,12,14,16,16,14,12,10,8,6,4]
def cap (I J : List Nat) : Nat :=
  (List.range 15).foldl (fun s j =>
    if (I.contains (j % 5)) != (J.contains (j % 3)) then s + b.getD j 0 else s) 0
def rowCap (i : Nat) : Nat :=
  (List.range 15).foldl (fun s j => if j % 5 = i then s + b.getD j 0 else s) 0
def colCap (i : Nat) : Nat :=
  (List.range 15).foldl (fun s j => if j % 3 = i then s + b.getD j 0 else s) 0
def r0 : Array Int := #[-15,15,-15,15,-15]
def r1 : Array Int := #[15,15,-15,15,-15]
def c0 : Array Int := #[-15,15,-15]
def c1 : Array Int := #[-15,-45,45]
def c2 : Array Int := #[45,-45,-15]
def c3 : Array Int := #[15,15,-15]
def c4 : Array Int := #[15,-45,45]
def c5 : Array Int := #[-45,15,45]
def sumR (R : Array Int) (I : List Nat) : Int :=
  (List.range 5).foldl (fun s i => if I.contains i then s + R.getD i 0 else s) 0
def sumC (C : Array Int) (J : List Nat) : Int :=
  (List.range 3).foldl (fun s i => if J.contains i then s + C.getD i 0 else s) 0
theorem rowCapacities : rowCap 0 = 26 ∧ rowCap 1 = 28 ∧ rowCap 2 = 30 ∧ rowCap 3 = 30 ∧ rowCap 4 = 28 := by decide
theorem colCapacities : colCap 0 = 46 ∧ colCap 1 = 48 ∧ colCap 2 = 48 := by decide
theorem contradictionCase1 : cap [1,3] [0,2] = 56 ∧ Int.natAbs (sumR r0 [1,3] - sumC c0 [0,2]) = 60 := by decide
theorem contradictionCase2 : cap [0] [2] = 50 ∧ Int.natAbs (sumR r0 [0] - sumC c1 [2]) = 60 := by decide
theorem contradictionCase3 : cap [0,1,3] [1,2] = 60 ∧ Int.natAbs (sumR r0 [0,1,3] - sumC c2 [1,2]) = 75 := by decide
theorem contradictionCase4 : cap [0,1,3] [2] = 56 ∧ Int.natAbs (sumR r1 [0,1,3] - sumC c3 [2]) = 60 := by decide
theorem contradictionCase5 : cap [0] [1] = 50 ∧ Int.natAbs (sumR r1 [0] - sumC c4 [1]) = 60 := by decide
theorem contradictionCase6 : cap [1,3] [0] = 60 ∧ Int.natAbs (sumR r1 [1,3] - sumC c5 [0]) = 75 := by decide
#print axioms rowCapacities
#print axioms colCapacities
#print axioms contradictionCase1
#print axioms contradictionCase2
#print axioms contradictionCase3
#print axioms contradictionCase4
#print axioms contradictionCase5
#print axioms contradictionCase6
end Beatty30Review15
