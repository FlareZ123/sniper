import Std

/-! Independent finite numerator comparison for the k=8 hook quotients.
    Instead of inclusion-exclusion over pivots, slice by the last variable.
    The analytic membership and dimension arguments remain in the manuscript. -/
namespace EightHookHilbert52
abbrev Poly := List Int
-- All possible degrees are <= 80 (max of lcm weight and 28+r*s).
def cap : Nat := 81
def zero : Poly := List.replicate cap 0
def one : Poly := 1 :: List.replicate (cap-1) 0
def add (a b : Poly) : Poly := List.zipWith (· + ·) a b
def sub (a b : Poly) : Poly := List.zipWith (· - ·) a b
def shift (a : Poly) (k : Nat) : Poly := (List.replicate k 0 ++ a).take cap
def factor (a : Poly) (k : Nat) : Poly := sub a (shift a k)

-- Input exponents ordered from largest-weight variable to smallest.
-- At x_d exponent e, precisely the generators with head<=e remain.
def sliceNum : Nat → List (List Nat) → Poly
  | 0, gs => if gs.isEmpty then one else zero
  | d+1, gs =>
    if gs.isEmpty then one
    else if gs.any (fun g => g.all (· == 0)) then zero
    else
      let m := gs.foldl (fun s g => max s (g.headD 0)) 0
      let rest := fun e => (gs.filter (fun g => g.headD 0 ≤ e)).map List.tail
      let lo := (List.range m).foldl (fun s e =>
        add s (shift (factor (sliceNum d (rest e)) (d+1)) ((d+1)*e))) zero
      add lo (shift (sliceNum d (rest m)) ((d+1)*m))

def rectangle : Nat → Nat → List Nat
  | 0, _ => [0]
  | r+1, s => (List.range (s+1)).flatMap (fun j => (rectangle r j).map (· + j))
def den (a : Poly) (is : List Nat) : Poly := is.foldl factor a
def expected (r s : Nat) : Poly :=
  let is := (List.range 7).map (·+1)
  let a := den one (is.filter (· > r))
  let b := den one (is.filter (· > s))
  let c := (rectangle r s).foldl (fun acc w => add acc (shift one w)) zero
  sub (add a b) (den c is)

def p2 : List (List Nat) := [[0,0,1,0,0,1,0],[0,0,1,0,0,0,1],[0,0,0,1,0,1,0],[0,0,0,1,0,0,1],[0,0,0,0,1,1,0],[0,0,0,0,1,0,1],[0,0,0,0,0,2,0],[0,0,0,0,0,1,1],[0,3,0,0,0,0,1],[0,0,0,0,0,0,2]]
def p3 : List (List Nat) := [[0,0,0,1,1,0,0],[0,0,0,1,0,1,0],[0,0,0,0,2,0,0],[0,0,0,1,0,0,1],[0,0,0,0,1,1,0],[0,1,1,0,0,1,0],[0,0,0,0,1,0,1],[0,1,1,0,0,0,1],[0,0,0,0,0,2,0],[0,0,0,0,0,1,1],[0,0,2,0,0,0,1],[5,0,1,0,0,0,1],[0,0,0,0,0,0,2],[0,5,0,0,0,0,1]]
def weight (g : List Nat) : Nat := ((List.range g.length).zip g).foldl (fun s (i,x) => s+(i+1)*x) 0
def maxWeight (gs : List (List Nat)) : Nat := weight (gs.foldl (List.zipWith max) (List.replicate 7 0))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem bound2 : maxWeight p2 < cap := by decide
theorem bound3 : maxWeight p3 < cap := by decide
theorem hook611 : sliceNum 7 (p2.map List.reverse) = expected 2 5 := by decide
theorem hook5111 : sliceNum 7 (p3.map List.reverse) = expected 3 4 := by decide
#print axioms bound2
#print axioms bound3
#print axioms hook611
#print axioms hook5111
end EightHookHilbert52
