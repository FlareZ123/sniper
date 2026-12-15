import Std

/-! Independent finite Lean certificate for the cap-sensitive 17-point gadget.
The bit mask represents the selected subset of the 21 listed distinct edges.
Full search uses native_decide (Lean native evaluator, not axiom-free). -/
namespace HallGadget42

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def edges : List (List Nat) :=
  [[0,2,7,16],[1,2,9,15],[2,10,14,15],[3,12,14,15],
   [1,5,8,15],[2,3,11,12],[6,7,9,16],[3,8,10,11],
   [3,4,8,16],[1,6,7,14],[3,5,12,13],[1,8,9,13],
   [0,1,2,4],[0,6,8,11],[4,6,10,14],[7,9,10,13],
   [6,10,11,16],[4,5,11,13],[4,12,13,16],[0,5,7,15],
   [5,9,12,14]]

def indices : List Nat := List.range 21

def incidence : Array (List Nat) :=
  ((List.range 17).map fun v => indices.filter fun i => (edges[i]!).contains v).toArray

def degree (mask v : Nat) : Nat :=
  (incidence[v]!).countP (fun i => mask.testBit i)

def card (mask : Nat) : Nat := indices.countP (fun i => mask.testBit i)

def capacity (mask rootCap : Nat) : Bool :=
  degree mask 0 <= rootCap && (List.range 17).all (fun v => degree mask v <= 3)

def checkUpper (rootCap upper : Nat) : Bool :=
  (List.range (2^21)).all fun mask => card mask <= upper || !capacity mask rootCap

-- All data checks refer to the displayed edge list, not copied degree tables.
theorem edgeCount : edges.length = 21 := by decide
theorem distinctEdges : edges.Nodup := by decide
theorem simpleFour : edges.all (fun e => e.length == 4 && e.eraseDups.length == 4 && e.all (· < 17)) = true := by decide
theorem prescribedDegrees : (List.range 17).all (fun v => degree (2^21-1) v == if v == 0 then 4 else 5) = true := by decide

-- Full mask search, including every cardinality above each bound.
theorem upperThreeCheck : checkUpper 3 12 = true := by native_decide
theorem upperTwoCheck : checkUpper 2 11 = true := by native_decide

-- Extract the semantic statement for each represented subset.
theorem upperFromCheck (rootCap upper : Nat) (h : checkUpper rootCap upper = true)
    (mask : Nat) (hm : mask < 2^21) (hc : capacity mask rootCap = true) : card mask <= upper := by
  have ha := List.all_eq_true.mp h
  have hh := ha mask (List.mem_range.mpr hm)
  simp [hc] at hh
  exact hh

theorem capThreeUpper (mask : Nat) (hm : mask < 2^21) (hc : capacity mask 3 = true) : card mask <= 12 :=
  upperFromCheck 3 12 upperThreeCheck mask hm hc

theorem capTwoUpper (mask : Nat) (hm : mask < 2^21) (hc : capacity mask 2 = true) : card mask <= 11 :=
  upperFromCheck 2 11 upperTwoCheck mask hm hc

def witness3 : Nat := [0,2,3,4,6,7,9,10,12,13,17,18].foldl (fun m i => m+2^i) 0
def witness2 : Nat := [0,1,3,4,5,8,9,15,16,17,20].foldl (fun m i => m+2^i) 0

theorem capThreeWitness : witness3 < 2^21 ∧ capacity witness3 3 = true ∧ card witness3 = 12 := by decide
theorem capTwoWitness : witness2 < 2^21 ∧ capacity witness2 2 = true ∧ card witness2 = 11 := by decide

-- The all-maximum obstruction on a connected five-regular central skeleton:
-- t selected links lower the capacity of 2t distinct gadget roots.
-- The semantic hypergraph decomposition is proved in the accompanying manuscript.
theorem packingBound (n t internal : Nat) (ht : 2*t <= 5*n)
    (h : internal <= 11*(2*t) + 12*(5*n-2*t)) : internal+t+t <= 60*n := by omega

theorem centralHallForcesGap (n t : Nat) (h : 2*t <= 3*n)
    (hall : 2*(3*n-2*t) <= 5*n-2*t) : n <= 2*t := by omega

#print axioms capThreeUpper
#print axioms capTwoUpper
#print axioms capThreeWitness
#print axioms capTwoWitness
#print axioms packingBound
#print axioms centralHallForcesGap
end HallGadget42
