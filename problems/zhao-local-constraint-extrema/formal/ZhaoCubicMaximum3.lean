import Std

namespace ZhaoCubicMaximum3

def edges : List (Nat × Nat) := [(0,8),(0,3),(0,9),(1,3),(1,9),(1,7),(2,4),(2,13),(2,12),(4,9),(4,5),(5,14),(5,8),(6,10),(6,16),(6,15),(7,12),(7,8),(10,11),(10,17),(11,14),(11,15),(12,13),(13,15),(14,16),(16,17)]

def adj (u v : Nat) : Bool := edges.contains (u,v) || edges.contains (v,u)
def neighbors (u : Nat) : List Nat := (List.range 18).filter (adj u)
def degree (u : Nat) : Nat := (neighbors u).length

theorem noLoops : (List.range 18).all (fun u => !(adj u u)) = true := by decide
theorem terminalsOnly : (List.range 18).all (fun u => degree u == if u==3 || u==17 then 2 else 3) = true := by decide

def cycles : List (List Nat) := [[0,3,1,9],[2,13,12],[4,9,0,8,5],[6,10,17,16],[7,1,3,0,8],[10,6,15,11],[14,11,10,6,16]]

def validCycle (xs : List Nat) : Bool :=
  xs.length >= 3 && xs.length <= 5 && xs.eraseDups.length == xs.length &&
  (xs.zip (xs.drop 1 ++ xs.take 1)).all (fun (u,v) => adj u v)

theorem shortCycleWitness : cycles.all validCycle = true := by decide
theorem allVerticesCovered : (List.range 18).all (fun u => cycles.any (fun xs => xs.contains u)) = true := by decide
theorem terminalsNonadjacent : adj 3 17 = false := by decide

-- Exact include/exclude recursion, with no memoization or floating arithmetic.
-- Each step removes the head, so fuel=|S| is sufficient. The second branch
-- deletes its neighbors as well. A list S always represents distinct vertices.
def count : Nat → List Nat → Nat
  | 0, _ => 1
  | _+1, [] => 1
  | fuel+1, u::us => count fuel us + count fuel (us.filter (fun v => !(adj u v)))

def Z (removed : List Nat) : Nat :=
  let S := (List.range 18).filter (fun v => !removed.contains v)
  count S.length S

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem counts : Z [] = 2772 ∧ Z [3] = 1876 ∧ Z [17] = 1881 ∧ Z [3,17] = 1273 := by decide

theorem exactRankOne : 2772 * 1273 = 1876 * 1881 := by decide
-- Exact counts with the terminal states fixed: rows x=0,1, columns y=0,1.
theorem factor : 1273=67*19 ∧ 1876-1273=67*9 ∧ 1881-1273=32*19 ∧ 2772+1273-1876-1881=32*9 := by decide

theorem joinConstant : 19^2 + 2*19*9 = 703 := by decide

-- B = [[99,99],[67,0]], tr(B) = 99, det(B) = -6633.
def step (p : Nat × Nat) : Nat × Nat := (p.2,99*p.2 + 6633*p.1)
def A (n : Nat) : Nat := ((List.range n).foldl (fun p _ => step p) (2,99)).1

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem strictDefect : A 58 ^ 56 < A 56 ^ 58 := by decide

#print axioms counts
#print axioms shortCycleWitness
#print axioms allVerticesCovered
#print axioms strictDefect
end ZhaoCubicMaximum3
