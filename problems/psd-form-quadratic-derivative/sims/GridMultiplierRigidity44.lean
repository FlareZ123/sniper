import Std
set_option maxHeartbeats 0
namespace GridMultiplier44

def fall (n k : Nat) : Nat := (List.range k).foldl (fun a j => a * (n-j)) 1

theorem tripleSquareFourth : fall 2 4 = 0 := by decide +kernel

theorem tripleIdealFourth : fall 4 4 = 24 ∧ fall 1 4 = 0 := by decide +kernel

-- The degree-two node restriction basis consists of the constant, six
-- one-label indicators, and twelve two-label products. The chosen evaluation
-- points have at most two nonzero labels, in increasing support order.
def nodes : List (Nat × Nat × Nat) := (List.range 3).flatMap fun a => (List.range 3).flatMap fun b => (List.range 3).map fun c => (a,b,c)
def selected : List (Nat × Nat × Nat) := nodes.filter fun (a,b,c) => a==0 || b==0 || c==0

def feature (v : Nat × Nat × Nat) : List Int :=
  let (a,b,c) := v
  let r := [a,b,c]
  [1] ++ (List.range 3).flatMap (fun i => [1,2].map fun x => if r[i]! == x then 1 else 0) ++
  [(0,1),(0,2),(1,2)].flatMap fun (i,j) => [1,2].flatMap fun x => [1,2].map fun y => if r[i]! == x && r[j]! == y then 1 else 0

def pts : List (Nat × Nat × Nat) := [(0,0,0),(1,0,0),(2,0,0),(0,1,0),(0,2,0),(0,0,1),(0,0,2), (1,1,0),(1,2,0),(2,1,0),(2,2,0),(1,0,1),(1,0,2),(2,0,1),(2,0,2),(0,1,1),(0,1,2),(0,2,1),(0,2,2)]
def matrix : List (List Int) := pts.map feature

theorem rankBasisSize : selected.length = 19 ∧ matrix.length = 19 ∧ matrix.all (fun r => r.length == 19) = true := by decide +kernel

theorem unitLowerTriangular : (List.range 19).all (fun i => (List.range 19).all fun j => if i==j then matrix[i]![j]! == 1 else if i<j then matrix[i]![j]! == 0 else true) = true := by decide +kernel

theorem rankCodimension : 7*8/2 - 3*3 = 19 := by decide +kernel

-- Integer-scaled square completion for the mixed-sign estimate.
theorem completion (x y z : Rat) :
  9*(x*x+y*y+z*z)-12*x*(y+z) = (3*y-2*x)*(3*y-2*x)+(3*z-2*x)*(3*z-2*x)+x*x := by
  grind

#print axioms tripleSquareFourth
#print axioms tripleIdealFourth
#print axioms rankBasisSize
#print axioms unitLowerTriangular
#print axioms rankCodimension
#print axioms completion
end GridMultiplier44
