import Std
namespace Goh106Agent97

def V := List.range 106
def B (x : Nat) : Bool := x % 53 < 11
def C (skipPoint : Bool) (x : Nat) : Bool := 18 ≤ x % 53 && x % 53 < 27 && (!skipPoint || x != 18)
def sums (skipPoint : Bool) := ((V.filter B).flatMap fun x => (V.filter fun y => B y || C skipPoint y).map fun y => (x+y)%106).eraseDups
def S (skipPoint : Bool) (z : Nat) : Bool := (sums skipPoint).contains z
def degree (skipPoint : Bool) (x : Nat) : Nat := (V.filter fun y => C skipPoint y && x != y && !(S skipPoint ((x+y)%106))).length
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem full_witness : (V.filter B).length = 22 ∧ (V.filter (C false)).length = 18 ∧
  (V.filter (S false)).length = 74 ∧ (V.filter fun x => B x && C false x).length = 0 ∧
  (V.filter (C false)).all (fun x => degree false x >= 16) = true ∧
  degree false 18 = 16 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem partial_witness : (V.filter B).length = 22 ∧ (V.filter (C true)).length = 17 ∧
  (V.filter (S true)).length = 74 ∧ (V.filter fun x => B x && C true x).length = 0 ∧
  (V.filter (C true)).all (fun x => degree true x == 16) = true := by decide
#print axioms full_witness
#print axioms partial_witness
end Goh106Agent97
