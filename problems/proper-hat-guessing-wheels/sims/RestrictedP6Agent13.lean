import Lean

namespace RestrictedP6Agent13
def E (b : Nat) : Nat := if b == 4 then 2 else (b + 4) % 8
def S (a c : Nat) : Nat :=
  let b := (c+1)%8
  if b != a && E b != a then b else (c+2)%8
def good (b c : Nat) : Bool := ((b+8-c)%8 != 0) && ((b+8-c)%8 != 1) && ((b+8-c)%8 != 2)
def M (b d : Nat) : Nat :=
  let c1 := (d+1)%8
  let c2 := (d+2)%8
  let c3 := (d+3)%8
  if good b c1 then c1 else if good b c2 then c2 else if good b c3 then c3 else c1
def A : List Nat := List.range 8
def L (c d : Nat) : Nat := (A.flatMap fun a => A.map fun b =>
  if a != 0 && a != b && b != c && a != E b && b != S a c && c != M b d then 1 else 0).sum
def T (c : Nat) : Nat := (A.flatMap fun a => A.map fun b =>
  if a != 0 && a != b && b != c then 1 else 0).sum
def badCount : Nat := (A.flatMap fun c => A.map fun d =>
  if c != d then L c d * L d c else 0).sum
def worldCount : Nat := (A.flatMap fun c => A.map fun d =>
  if c != d then T c * T d else 0).sum
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem endpointLegal : ∀ b : Fin 8, E b.val < 8 ∧ E b.val ≠ 0 ∧ E b.val ≠ b.val := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem secondLegal : ∀ a c : Fin 8, S a.val c.val < 8 ∧ S a.val c.val ≠ a.val ∧ S a.val c.val ≠ c.val := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem middleLegal : ∀ b d : Fin 8, M b.val d.val < 8 ∧ M b.val d.val ≠ b.val ∧ M b.val d.val ≠ d.val := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactBad : badCount = 28614 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exactWorlds : worldCount = 102942 := by decide
theorem belowTarget : badCount < 29128 := by rw [exactBad]; decide
#print axioms endpointLegal
#print axioms secondLegal
#print axioms middleLegal
#print axioms exactBad
#print axioms exactWorlds
#print axioms belowTarget
end RestrictedP6Agent13
