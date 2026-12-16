import Std

namespace TraceTernary21

abbrev Tag := Nat × Nat

def exp (h j : Nat) (t : Tag) : Nat :=
  (3 ^ t.2 * (3 ^ j + 3 ^ t.1 - 1)) % (3 ^ h - 1)

def tags (h : Nat) (R : List Nat) : List Tag :=
  R.flatMap (fun r => (List.range h).map (fun i => (r,i)))

def orderedPairs {α : Type} : List α → List (α × α)
  | [] => []
  | a :: as => (a :: as).map (fun b => (a,b)) ++ orderedPairs as

def hits (h j z : Nat) (R : List Nat) : List (Tag × Tag) :=
  (orderedPairs (tags h R)).filter (fun (a,b) =>
    (exp h j a + exp h j b) % (3 ^ h - 1) == z)

theorem h4_zero_pairs : hits 4 3 0 [0,1,2,3] =
  [((0,0),(3,0)),((0,1),(3,1)),((0,2),(3,2)),((0,3),(3,3))] := by decide

theorem h4_coef44 : hits 4 3 44 [0,1,2,3] =
  [((0,3),(2,0)),((3,0),(3,3))] := by decide

theorem h4_coef14 : hits 4 3 14 [0,1,2,3] =
  [((1,0),(2,3)),((1,1),(1,1))] := by decide

theorem h4_coef16 : hits 4 3 16 [0,1,2,3] =
  [((0,3),(1,1)),((1,2),(2,2)),((2,1),(3,3))] := by decide

theorem h4_coef22 : hits 4 3 22 [0,1,2,3] =
  [((0,0),(2,2)),((0,1),(1,2)),((2,1),(3,2))] := by decide

theorem h5_drop3 : hits 5 2 70 [0,1,2,3,4] =
  [((3,0),(3,0))] := by decide

theorem h5_drop2 : hits 5 2 68 [0,1,2,4] =
  [((2,0),(2,1))] := by decide

theorem h5_zero_pairs : hits 5 2 0 [0,1,2,4] =
  [((2,0),(4,3)),((2,1),(4,4)),((2,2),(4,0)),((2,3),(4,1)),((2,4),(4,2))] := by decide

#print axioms h4_zero_pairs
#print axioms h4_coef44
#print axioms h4_coef14
#print axioms h4_coef16
#print axioms h4_coef22
#print axioms h5_drop3
#print axioms h5_drop2
#print axioms h5_zero_pairs

-- F_3[T]/(T^4+T+2), base-three polynomial coordinates.
def digit (a i : Nat) : Nat := a / 3^i % 3

def add (a b : Nat) : Nat :=
  (digit a 0 + digit b 0) % 3 +
  3 * ((digit a 1 + digit b 1) % 3) +
  9 * ((digit a 2 + digit b 2) % 3) +
  27 * ((digit a 3 + digit b 3) % 3)

def mul (a b : Nat) : Nat :=
  let a0 := digit a 0; let a1 := digit a 1; let a2 := digit a 2; let a3 := digit a 3
  let b0 := digit b 0; let b1 := digit b 1; let b2 := digit b 2; let b3 := digit b 3
  let c0 := a0*b0
  let c1 := a0*b1 + a1*b0
  let c2 := a0*b2 + a1*b1 + a2*b0
  let c3 := a0*b3 + a1*b2 + a2*b1 + a3*b0
  let c4 := a1*b3 + a2*b2 + a3*b1
  let c5 := a2*b3 + a3*b2
  let c6 := a3*b3
  (c0+c4)%3 + 3*((c1+2*c4+c5)%3) +
    9*((c2+2*c5+c6)%3) + 27*((c3+2*c6)%3)

def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)

def tr (a : Nat) : Nat := add (add a (pow a 3)) (add (pow a 9) (pow a 27))

def nonzero : List Nat := (List.range 80).map (·+1)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem field81_units : nonzero.all (fun a => pow a 80 == 1) = true := by decide

def subfieldNonzero := nonzero.filter (fun a => pow a 8 == 1)

def residual (x z : Nat) : Bool :=
  let y := mul 2 (pow z 4)
  (pow x 5 == y) && (tr z == 2) &&
  (add (add (pow x 9) (mul (pow y 3) (pow z 9))) (pow y 9) == 0)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem h4_final_contradiction :
  subfieldNonzero.all (fun z => subfieldNonzero.all (fun x => !residual x z)) = true := by decide

#print axioms field81_units
#print axioms h4_final_contradiction

end TraceTernary21
