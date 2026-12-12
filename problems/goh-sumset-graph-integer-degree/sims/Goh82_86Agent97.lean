import Std
namespace Goh82Agent97

def V := List.range 82
def B (x : Nat) : Bool := x % 41 < 6
def C (x : Nat) : Bool := 13 ≤ x % 41 && x % 41 < 21
def sums := ((V.filter B).flatMap fun x => (V.filter fun y => B y || C y).map fun y => (x+y)%82).eraseDups
def S (z : Nat) : Bool := sums.contains z
def degree (x : Nat) : Nat := (V.filter fun y => C y && x != y && !(S ((x+y)%82))).length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness : (V.filter B).length = 12 ∧ (V.filter C).length = 16 ∧
  (V.filter S).length = 48 ∧ (V.filter fun x => B x && C x).length = 0 ∧
  (V.filter C).all (fun x => degree x == 15) = true := by decide
#print axioms witness
end Goh82Agent97

namespace Goh86Agent97

def V := List.range 86
def B (x : Nat) : Bool := x % 43 < 9
def C (x : Nat) : Bool := 15 ≤ x % 43 && x % 43 < 22
def sums := ((V.filter B).flatMap fun x => (V.filter fun y => B y || C y).map fun y => (x+y)%86).eraseDups
def S (z : Nat) : Bool := sums.contains z
def degree (x : Nat) : Nat := (V.filter fun y => C y && x != y && !(S ((x+y)%86))).length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness : (V.filter B).length = 18 ∧ (V.filter C).length = 14 ∧
  (V.filter S).length = 60 ∧ (V.filter fun x => B x && C x).length = 0 ∧
  (V.filter C).all (fun x => degree x == 13) = true := by decide
#print axioms witness
end Goh86Agent97
