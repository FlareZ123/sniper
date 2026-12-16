import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 5000000

namespace FanoMixed20

def choose2 (n : Int) : Int := n * (n - 1) / 2

def delta (a b : Int) : Int := 6*a + a*a - a*b + b*b

theorem layer_penalty (a : Fin 5) (b : Fin 3) :
    let x : Int := a.val
    let y : Int := b.val
    choose2 (8+x) + choose2 (2-x+y) + choose2 (2-y) = 30 + delta x y := by
  decide +revert

theorem scalar_penalties (a : Fin 5) (b : Fin 3) :
    let x : Int := a.val
    let y : Int := b.val
    x <= 2*y ->
      delta x y >= y ∧ delta x y >= 6*x+y ∧
      delta x y >= 5*x+3*y-2 ∧ delta x y >= 8*x-y ∧
      (delta x y = y ↔ x=0 ∧ (y=0 ∨ y=1)) := by
  decide +revert

def quota : List (List Nat) := [
 [8,2,2,0,0,0,0], [0,8,0,2,0,2,0], [0,0,8,2,0,0,2],
 [2,0,0,8,2,0,0], [0,2,0,0,8,0,2], [0,0,2,0,2,8,0],
 [2,0,0,0,0,2,8]]

def witness : List (List Nat) := [
 [0,1,2,0,4,5,0], [0,1,2,0,4,5,0], [0,1,2,4,4,4,6],
 [0,1,2,4,4,4,6], [0,3,3,3,4,5,6], [0,3,3,3,4,5,6],
 [0,5,2,3,4,5,5], [0,5,6,3,6,5,6], [1,1,2,3,1,5,5],
 [1,1,6,3,1,5,6], [2,1,2,3,4,2,6], [2,1,2,3,6,2,6]]

def cols (m : List (List Nat)) : List (List Nat) :=
  (List.range 7).map fun b => m.map fun row => row[b]!

def hist (v : List Nat) : List Nat := (List.range 7).map fun z => v.count z

def overlap (h k : List Nat) : Nat := (h.zipWith min k).sum

def pairSum (rows : List (List Nat)) : Nat :=
  match rows with
  | [] => 0
  | h :: t => (t.map fun k => overlap h k).sum + pairSum t

theorem witness_quota : (cols witness).map hist = quota := by decide

theorem witness_cost : pairSum (witness.map hist) = 212 := by decide

theorem witness_shape : witness.length = 12 ∧
    witness.all (fun r => r.length == 7 && r.all (· < 7)) = true := by decide

def slotD6 : List Nat := ((List.range 12).flatMap fun r => List.replicate 6 r)
def slotE6 : List Nat := ((List.range 23).flatMap fun s =>
  List.replicate (6 * ((List.range 12).filter fun r => r < s-r && s-r < 12 && r+(s-r)==s).length) s)

def lb (p q r l e : Nat) : Nat :=
  p*(p-1)/2+q*(q-1)/2+r*(r-1)/2+180+
  (slotD6.take (12-l)).sum+(slotE6.take (66-e)).sum

def starFeasible (p q r a b : Nat) : Bool :=
  p >= 8 && p <= 12 && q <= 5 && r <= q && r <= 3 && q <= p &&
  p+q+r >= 12 && a <= 2*b && b <= 2 &&
  8+a <= p && 2+b <= a+q && 2 <= b+r

-- All possible star layers and star loop / edge counts; exact finite inequality.
def starCases : Bool :=
  (List.range 13).all fun p => (List.range 6).all fun q =>
  (List.range 4).all fun r => (List.range 5).all fun a =>
  (List.range 3).all fun b => !starFeasible p q r a b ||
  (List.range 9).all fun l => (List.range 5).all fun e =>
    l+2*e+12 != p+q+r || lb p q r l e + (2-b) >= 479

theorem star_lower : starCases = true := by decide

def rankFloor (p : Nat) : Nat := [0,0,0,0,0,0,0,0,479,483,489,496,504][p]!

def starCasesByP : Bool :=
  (List.range 13).all fun p => (List.range 6).all fun q =>
  (List.range 4).all fun r => (List.range 5).all fun a =>
  (List.range 3).all fun b => !starFeasible p q r a b ||
  (List.range 9).all fun l => (List.range 5).all fun e =>
    l+2*e+12 != p+q+r || lb p q r l e + (2-b) >= rankFloor p

theorem star_lower_by_p : starCasesByP = true := by decide

theorem slot_check : slotD6.length = 72 ∧ slotE6.length = 396 := by decide

#print axioms layer_penalty
#print axioms scalar_penalties
#print axioms witness_quota
#print axioms witness_cost
#print axioms witness_shape
#print axioms star_lower
#print axioms star_lower_by_p
#print axioms slot_check
end FanoMixed20
