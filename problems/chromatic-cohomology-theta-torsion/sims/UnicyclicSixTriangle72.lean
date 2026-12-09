import Std

namespace UnicyclicSixTriangle72

def evenMask : Fin 64 := ⟨21, by decide⟩
def oddMask : Fin 64 := ⟨42, by decide⟩

def edgeCount (s : Fin 64) : Nat :=
  (if Nat.testBit s.val 0 then 1 else 0) +
  (if Nat.testBit s.val 1 then 1 else 0) +
  (if Nat.testBit s.val 2 then 1 else 0) +
  (if Nat.testBit s.val 3 then 1 else 0) +
  (if Nat.testBit s.val 4 then 1 else 0) +
  (if Nat.testBit s.val 5 then 1 else 0)

def adjacentPairs (s : Fin 64) : Bool :=
  (Nat.testBit s.val 0 && Nat.testBit s.val 1) ||
  (Nat.testBit s.val 1 && Nat.testBit s.val 2) ||
  (Nat.testBit s.val 2 && Nat.testBit s.val 3) ||
  (Nat.testBit s.val 3 && Nat.testBit s.val 4) ||
  (Nat.testBit s.val 4 && Nat.testBit s.val 5) ||
  (Nat.testBit s.val 5 && Nat.testBit s.val 0)

theorem exactly_two_three_edge_matchings :
    forall s : Fin 64, edgeCount s = 3 -> adjacentPairs s = false ->
      s = evenMask \/ s = oddMask := by
  decide

theorem nonalternating_three_edges_have_adjacent_pair :
    forall s : Fin 64, edgeCount s = 3 -> s ≠ evenMask -> s ≠ oddMask ->
      adjacentPairs s = true := by
  decide

theorem exceptional_order (m : Nat) (hm : 4 <= m) :
    m * (2 * (m - 1) - m) = m * (m - 2) := by
  have h : 2 * (m - 1) - m = m - 2 := by omega
  rw [h]

theorem exceptional_degree (m : Nat) (hm : 4 <= m) :
    (m + (m - 1) - 3) + 3 * ((m - 1) - 1) = 5 * (m - 2) := by
  omega

#print axioms exactly_two_three_edge_matchings
#print axioms nonalternating_three_edges_have_adjacent_pair
#print axioms exceptional_order
#print axioms exceptional_degree

end UnicyclicSixTriangle72