import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace AffineCircumference3

-- Column i is the four-bit vector (1,i_0,i_1,i_2), encoded as 8+i.
def points : List Nat := List.range 8

def selected (m : Nat) : List Nat := points.filter (fun i => m.testBit i)
def weight (m : Nat) : Nat := (selected m).length
def columnXor (m : Nat) : Nat := (selected m).foldl (fun x i => x ^^^ (8+i)) 0

def masks : List Nat := List.range 256

def submask (a b : Nat) : Bool := (a &&& b) == a

def independent (m : Nat) : Bool :=
  masks.all (fun a => a == 0 || !submask a m || columnXor a != 0)

def circuit (m : Nat) : Bool := m != 0 && !independent m &&
  masks.all (fun a => a == m || !submask a m || independent a)

def bases : List Nat := masks.filter (fun m => weight m == 4 && independent m)

theorem affine_base_count : bases.length = 56 := by decide

theorem rank_four : (masks.any (fun m => weight m == 4 && independent m)) = true ∧
  (masks.all (fun m => !independent m || weight m <= 4)) = true := by decide

theorem all_circuits_size_four :
  (masks.all (fun m => !circuit m || weight m == 4)) = true := by decide

theorem exact_circuit_count : (masks.filter circuit).length = 14 := by decide

theorem conjecture_violated : (56 : Nat)^3 > 20^4 := by decide

theorem divisible_example : (12 : Nat) % 3 = 0 ∧ 24 % (12/3) = 0 ∧
  56^3 = 175616 ∧ 20^4 = 160000 ∧ 56^3 > 20^4 := by decide

#print axioms affine_base_count
#print axioms rank_four
#print axioms all_circuits_size_four
#print axioms exact_circuit_count
#print axioms conjecture_violated
#print axioms divisible_example
end AffineCircumference3
