import Std

def distances : Array Nat := #[0,19,23,28,31,38,47,51,57,62]

def rounded (x y : Fin 10) : Fin 10 :=
  Fin.ofNat 10 ((List.range 10).foldl (fun r k =>
    if distances[k]! <= distances[x.val]! + distances[y.val]! then k else r) 0)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem roundAssoc : ∀ (x y z : Fin 10), rounded (rounded x y) z = rounded x (rounded y z) := by decide

set_option maxHeartbeats 0 in
theorem roundIdentity : ∀ (x : Fin 10), rounded 0 x = x ∧ rounded x 0 = x := by decide

set_option maxHeartbeats 0 in
theorem roundComm : ∀ (x y : Fin 10), rounded x y = rounded y x := by decide

set_option maxHeartbeats 0 in
theorem roundMono : ∀ (x y z : Fin 10), x ≤ y → rounded x z ≤ rounded y z := by decide

theorem roundTrade : (3 : Fin 10) < 4 ∧
  rounded 1 4 < rounded 2 3 ∧
  rounded 3 3 < rounded (rounded 1 1) 1 ∧
  rounded (rounded 2 2) 2 < rounded 4 4 := by decide

#print axioms roundAssoc
#print axioms roundIdentity
#print axioms roundComm
#print axioms roundMono
#print axioms roundTrade
