import Std

namespace SunTail121
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- All losses are derived from actual weight words, not stored loss labels.
def insertions (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b::bs => (a::b::bs) :: (insertions a bs).map (b::·)
def perms : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => (perms as).flatMap (insertions a)
def ins (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::ins a bs
def sort : List Nat → List Nat
  | [] => []
  | a::as => ins a (sort as)
def dedup : List Nat → List Nat
  | [] => []
  | a::as => if as.contains a then dedup as else a::dedup as
def valid (n : Nat) (w : List Nat) : Bool := sort w == List.range n
def loss (w g : List Nat) : Nat :=
  ((List.range g.length).map (fun i => ((w.take (i+1)).sum-i*(i+1)/2)*g[i]!)).sum
def spectrum (w : List (List Nat)) (g : List Nat) : List Nat :=
  sort (dedup (w.map (fun a => loss a g)))
def words5 : List (List Nat) := perms (List.range 5)

theorem valid5 : words5.all (valid 5) = true := by decide
theorem valid4 : (perms (List.range 4)).all (valid 4) = true := by decide
theorem ap4 : spectrum (perms (List.range 4)) [1,1,1] = List.range 11 := by decide
theorem ap5 : spectrum words5 [1,1,1,1] = List.range 21 := by decide
theorem doubledLast : spectrum words5 [1,1,1,2] = List.range 25 := by decide
theorem doubledFirst : spectrum words5 [2,1,1,1] = List.range 25 := by decide
theorem doubledThird : spectrum words5 [1,1,2,1] = List.range 27 := by decide
theorem doubledSecond : spectrum words5 [1,2,1,1] = List.range 27 := by decide

-- Explicit common witness for the bounded integer-prefix exceptional cases.
def words7 : List (List Nat) := [
[0,1,2,3,4,5,6,7],
[0,1,2,3,4,5,7,6],
[0,1,2,3,4,6,7,5],
[0,1,2,3,4,7,6,5],
[0,1,2,3,5,4,7,6],
[0,1,2,3,5,6,7,4],
[0,1,2,3,5,7,4,6],
[0,1,2,3,5,7,6,4],
[0,1,2,3,6,7,4,5],
[0,1,2,3,6,7,5,4],
[0,1,2,3,7,6,5,4],
[0,1,2,4,5,7,6,3],
[0,1,2,4,6,7,5,3],
[0,1,2,4,7,6,3,5],
[0,1,2,4,7,6,5,3],
[0,1,2,5,6,7,3,4],
[0,1,2,5,6,7,4,3],
[0,1,2,5,7,6,4,3],
[0,1,2,6,7,4,5,3],
[0,1,2,6,7,5,4,3],
[0,1,2,7,6,5,4,3],
[0,1,3,5,6,7,4,2],
[0,1,3,5,7,6,4,2],
[0,1,3,6,7,4,5,2],
[0,1,3,6,7,5,4,2],
[0,1,3,7,6,5,4,2],
[0,1,4,5,7,6,3,2],
[0,1,4,6,7,5,2,3],
[0,1,4,6,7,5,3,2]]
def tailCount (x y z : Nat) : Nat :=
  ((spectrum words7 [x,y,z,1,1,1,1]).filter (fun a => a < x+2*y+3*z+22)).length

theorem valid7 : words7.all (valid 8) = true := by decide
theorem uniform7 : tailCount 1 1 1 = 28 := by decide
theorem bounded7 (x : Fin 8) (y : Fin 4) (z : Fin 21) :
    0 < x.val → 0 < y.val → 0 < z.val → x.val+2*y.val ≤ 7 →
    28 + (if x.val=1 ∧ y.val=1 ∧ z.val=1 then 0 else 1) ≤ tailCount x.val y.val z.val := by
  revert x y z
  decide

#print axioms valid5
#print axioms valid4
#print axioms ap4
#print axioms ap5
#print axioms doubledLast
#print axioms doubledFirst
#print axioms doubledThird
#print axioms doubledSecond
#print axioms valid7
#print axioms uniform7
#print axioms bounded7
end SunTail121
