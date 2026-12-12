import Std
namespace Goh122PeriodicWitnessAgent97

def V := List.range 122
def B (x : Nat) : Bool := x % 61 < 13
def C (x : Nat) : Bool := 21 <= x % 61 && x % 61 < 31
def sums := ((V.filter B).flatMap fun x =>
  (V.filter fun y => B y || C y).map fun y => (x + y) % 122).eraseDups
def S (z : Nat) : Bool := sums.contains z
def degree (x : Nat) : Nat :=
  (V.filter fun y => C y && x != y && !(S ((x + y) % 122))).length

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem full_periodic_witness :
  (V.filter B).length = 26 ∧
  (V.filter C).length = 20 ∧
  sums.length = 86 ∧
  (V.filter fun x => B x && C x).length = 0 ∧
  (V.filter C).all (fun x => degree x >= 18) = true ∧
  degree 21 = 18 := by decide

theorem exact_ratio : 26 * 18 * 43 = 86 * 234 := by decide

#print axioms full_periodic_witness
#print axioms exact_ratio
end Goh122PeriodicWitnessAgent97
