import Std

/-! Finite certificates only. The analytic group-theoretic reductions
    are in the accompanying manuscript. All natural-number labels are
    little-endian base-p coordinate vectors. -/
namespace EAStability

def op (p r x y : Nat) (sub : Bool) : Nat :=
  (List.range r).foldl (fun s i =>
    let a := (x / p^i) % p
    let b := (y / p^i) % p
    s + ((if sub then a+p-b else a+b) % p) * p^i) 0

def valid (p r : Nat) (a : List Nat) : Bool :=
  a.all (fun x => x < p^r) && a.eraseDups.length == a.length

def diff (p r : Nat) (a : List Nat) : List Nat :=
  (a.flatMap (fun x => a.map (fun y => op p r x y true))).eraseDups

def maximal (p r : Nat) (a b : List Nat) : Bool :=
  let d := diff p r a
  b.all (fun x => b.all (fun y => x == y || !(d.contains (op p r x y true)))) &&
  (List.range (p^r)).all (fun x => b.any (fun y => d.contains (op p r x y true)))

def witness (p r : Nat) (a b c : List Nat) : Bool :=
  valid p r a && valid p r b && valid p r c && (a.contains 0) &&
  b.length != c.length && maximal p r a b && maximal p r a c

def basis (p r : Nat) (a : List Nat) : Bool :=
  valid p r a && (List.range (p^r)).all (fun x => (diff p r a).contains x)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary6 : witness 2 5 [0,11,22,12,21,27] [17,9,27,3] [4,27] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary7 : witness 2 5 [0,26,1,24,16,4,5] [18,4] [6,8,1,15] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary8 : witness 2 5 [0,26,25,22,10,1,15,5] [16,14] [24,12,30,10] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary9 : witness 2 7 [0,84,57,122,93,119,65,7,81] [98,105,106,9,37,22,112,104] [51,102,18,9,82,33] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem binary10 : witness 2 6 [0,4,48,8,49,39,26,45,59,20] [53,29,51,27] [63,13] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ternary4 : witness 3 3 [0,22,13,5] [14,17,13,20] [23,9,7] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ternary5 : witness 3 4 [0,16,79,37,61] [34,21,37,62,42,77,9,58,20] [71,21,6,9,37,40,44,32] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p5k3 : witness 5 2 [0,12,2] [7,18,1,10,24,23,2] [24,7,13,18,4] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p7k8 : witness 7 2 [0,21,45,1,24,38,41,5] [34,40,9] [30,27] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p11k3 : witness 11 2 [0,96,37]
  [40,45,33,24,75,63,53,99,32,98,103,56,109,42,12,46,55,1,11,64,54,22,113,35,110,86,23,0,52,34,43]
  [86,76,97,63,46,44,34,45,62,109,120,100,77,79,59,42,65,94,106,108,66,78,55,43,56,37,87,48,64] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basis3 : basis 3 3 [0,15,7,18,17,3] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basis5 : basis 5 2 [0,22,14,16,21,11] = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basis7 : basis 7 2 [0,35,13,23,41,11,32,42,27] = true := by decide

#print axioms binary6
#print axioms binary7
#print axioms binary8
#print axioms binary9
#print axioms binary10
#print axioms ternary4
#print axioms ternary5
#print axioms p5k3
#print axioms p7k8
#print axioms p11k3
#print axioms basis3
#print axioms basis5
#print axioms basis7
end EAStability
