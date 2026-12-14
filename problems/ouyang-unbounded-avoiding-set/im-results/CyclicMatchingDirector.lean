import Std.Tactic

namespace CyclicMatchingDirector
set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- The actual relation of forbidden pairs, not just a cardinality inequality. -/
def degree (q : Nat) (S B : List Nat) (a : Nat) : Nat :=
  (B.filter fun b => S.contains ((a+b)%q)).length

def valid (q k : Nat) (S A B : List Nat) : Bool :=
  decide (0 < q ∧ S.length = k ∧ q < A.length+B.length) &&
  decide S.Nodup && decide A.Nodup && decide B.Nodup &&
  (S ++ A ++ B).all (fun x => x < q) &&
  A.all (fun a => degree q S B a ≤ 1) &&
  B.all (fun b => degree q S A b ≤ 1)

theorem order9 : valid 9 3 [0,1,3] [0,3,4,6,7] [1,2,4,7,8] = true := by decide

theorem order27 : valid 27 4 [0,1,3,9]
    [0,3,6,7,9,10,12,15,16,18,19,21,24,25]
    [1,4,5,7,8,10,13,14,16,19,22,23,25,26] = true := by decide

#print axioms order9
#print axioms order27
end CyclicMatchingDirector
