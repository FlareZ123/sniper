import Std
namespace PairedHamming33
def A : List Nat := [0,8,72,76,78,94,30,28,20,52,54,118,102,100,101,97,105,41,45,61,63,127,123,115,51,49,17,25,89,93,85,87,23,7,15,11,75,67,66,82,80,112,120,56,58,42,34,32]
def B : List Nat := [1,9,73,77,69,68,84,86,22,6,2,10,74,90,88,24,16,48,50,114,98,96,104,40,44,46,62,126,124,125,121,113,81,83,19,27,31,29,21,53,55,119,103,111,107,43,35,33]
def adj (x y : Nat) : Bool := (List.range 7).any fun j => x ^^^ (2^j) == y
def syndrome (x : Nat) : Nat := (List.range 7).foldl (fun s j => if x.testBit j then s ^^^ (j+1) else s) 0
def cycleEdges (p : List Nat) : List (Nat × Nat) := p.zip (p.drop 1 ++ p.take 1)
def isCycleEdge (p : List Nat) (x y : Nat) : Bool := (cycleEdges p).any fun (a,b) => (a==x && b==y)||(a==y && b==x)
def validCoil (p : List Nat) : Bool := p.length == 48 && p.all (fun x => x < 128) && p.all (fun x => p.all (fun y => adj x y == isCycleEdge p x y))
def dominates (p : List Nat) : Bool := (List.range 128).all fun x => p.any fun y => x == y || adj x y
def containsCoset (p : List Nat) (s : Nat) : Bool := (List.range 128).all fun x => syndrome x != s || p.contains x
theorem a_coil : validCoil A = true ∧ A.Nodup := by decide
theorem b_coil : validCoil B = true ∧ B.Nodup := by decide
theorem a_coset : containsCoset A 0 = true := by decide
theorem b_coset : containsCoset B 1 = true := by decide
theorem a_dominates : dominates A = true := by decide
theorem b_dominates : dominates B = true := by decide
theorem disjoint_coils : A.all (fun x => !(B.contains x)) = true := by decide
#print axioms a_coil
#print axioms b_coil
#print axioms a_coset
#print axioms b_coset
#print axioms a_dominates
#print axioms b_dominates
#print axioms disjoint_coils
end PairedHamming33
