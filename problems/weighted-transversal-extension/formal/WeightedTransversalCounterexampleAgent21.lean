/- Seven-color counterexample to the extracted weighted extension conjecture.
   Color bits 0,1,2 are marked. Bits 3,4,5,6 form K4.
   The finite computations use kernel `decide`, not `native_decide`. -/
import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace WeightedTransversalCounterexample
def D : Nat := 7
def A : List Nat := [28,42,49,56,73,82,88,100,104,112]
def hits (t : Nat) (edges : List Nat) : Bool :=
  edges.all (fun e => (t &&& e) != 0)
def minimal (t : Nat) (edges : List Nat) : Bool :=
  hits t edges && (List.range 7).all (fun i =>
    if t.testBit i then !(hits (t - 2^i) edges) else true)
def transversals (edges : List Nat) : List Nat :=
  (List.range 128).filter (fun t => minimal t edges)
def card (t : Nat) : Nat :=
  ((List.range 7).filter (fun i => t.testBit i)).length
def scaledWeight (edges : List Nat) : Nat :=
  ((transversals edges).map (fun t => 3^(7-card t))).sum
theorem uniform_and_marked : A.all (fun e => card e == 3) = true ∧ card D = 3 := by decide
theorem old_transversals : transversals A = A := by decide
theorem new_transversals : transversals (A ++ [D]) = [28,42,49,73,82,100] := by decide
theorem old_scaled_weight : scaledWeight A = 810 := by decide
theorem new_scaled_weight : scaledWeight (A ++ [D]) = 486 := by decide
theorem exact_ratio : 5 * scaledWeight (A ++ [D]) = 3 * scaledWeight A := by decide
#print axioms uniform_and_marked
#print axioms old_transversals
#print axioms new_transversals
#print axioms exact_ratio
end WeightedTransversalCounterexample
