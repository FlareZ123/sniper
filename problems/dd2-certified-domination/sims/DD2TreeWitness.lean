import Std
namespace DD2TreeWitness
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def neighbors : List (List Nat) :=
  [[1,6,10], [0,2], [1,3], [2,4,5], [3], [3],
   [0,7], [6,8], [7,9], [8], [0,11], [10]]
def vertices : List Nat := List.range 12
def inMask (m i : Nat) : Bool := m.testBit i
def size (m : Nat) : Nat := (vertices.filter (inMask m)).length
def dominates (m : Nat) : Bool := vertices.all fun i =>
  inMask m i || (neighbors[i]!).any (inMask m)
def certified (m : Nat) : Bool := dominates m && vertices.all fun i =>
  !(inMask m i) || ((neighbors[i]!).filter (fun j => !(inMask m j))).length != 1
def minDom : Nat := ((List.range 4096).filter dominates).foldl (fun x m => min x (size m)) 12
def minCert : Nat := ((List.range 4096).filter certified).foldl (fun x m => min x (size m)) 12

theorem domination_number : minDom = 4 := by decide
theorem certified_domination_number : minCert = 5 := by decide
theorem explicit_dom : dominates (2^0 + 2^3 + 2^8 + 2^10) = true := by decide
theorem explicit_cert : certified (2^1 + 2^3 + 2^6 + 2^8 + 2^10) = true := by decide
#print axioms domination_number
#print axioms certified_domination_number
#print axioms explicit_dom
#print axioms explicit_cert
end DD2TreeWitness
