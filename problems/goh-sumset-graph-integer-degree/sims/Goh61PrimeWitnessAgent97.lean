import Std
namespace Goh61PrimeWitnessAgent97

def V := List.range 61
def B (x : Nat) : Bool := x < 13
def C (x : Nat) : Bool := 21 <= x && x < 31
def sums := ((V.filter B).flatMap fun x =>
  (V.filter fun y => B y || C y).map fun y => (x + y) % 61).eraseDups
def S (z : Nat) : Bool := sums.contains z
def degree (x : Nat) : Nat :=
  (V.filter fun y => C y && x != y && !(S ((x + y) % 61))).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ordinary_witness :
  (V.filter B).length = 13 ∧
  (V.filter C).length = 10 ∧
  sums.length = 43 ∧
  (V.filter fun x => B x && C x).length = 0 ∧
  (V.filter C).all (fun x => degree x >= 9) = true ∧
  degree 21 = 9 := by decide

theorem exact_ratio : 13 * 9 * 43 = 43 * 117 := by decide

#print axioms ordinary_witness
#print axioms exact_ratio
end Goh61PrimeWitnessAgent97
