import Std
namespace Goh94Agent97

def V := List.range 94
def B (x : Nat) : Bool := x % 47 < 7
def C (x : Nat) : Bool := 15 ≤ x % 47 && x % 47 < 24
def sums := ((V.filter B).flatMap fun x => (V.filter fun y => B y || C y).map fun y => (x+y)%94).eraseDups
def S (z : Nat) : Bool := sums.contains z
def degree (x : Nat) : Nat := (V.filter fun y => C y && x != y && !(S ((x+y)%94))).length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness : (V.filter B).length = 14 ∧ (V.filter C).length = 18 ∧
  (V.filter S).length = 56 ∧ (V.filter fun x => B x && C x).length = 0 ∧
  (V.filter C).all (fun x => degree x == 17) = true := by decide
#print axioms witness
end Goh94Agent97
