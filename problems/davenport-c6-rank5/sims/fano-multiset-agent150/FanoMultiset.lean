import Std

/-! Finite incidence and scalar checks for the multiset-plane reduction.
The literal subset-sum search is separately exhaustive C++ code. -/
namespace FanoMultiset
abbrev F3 := Fin 3

def G : List Nat := [3,5,7,8,10,12,14]
def masks := List.range 128
def bits (m : Nat) := (List.range 7).filter fun i => m.testBit i
def syndrome (m : Nat) := (bits m).foldl (fun g i => g ^^^ (G.getD i 0)) 0
def blocks := masks.filter fun m => syndrome m == 0 && (bits m).length == 4

theorem block_list : blocks = [30,45,51,75,85,102,120] := by decide

theorem kernel_masks : masks.filter (fun m => syndrome m == 0) = 0 :: blocks := by decide

theorem core_cosets : (List.range 7).all (fun i =>
  masks.all (fun m => (syndrome m == (G.getD i 0)) == ((0::blocks).contains (m ^^^ (2^i))))) = true := by decide

theorem complementary_syndromes : masks.all (fun m => syndrome (127 ^^^ m) == syndrome m ^^^ 1) = true := by decide

def incidence (i j : Nat) : Nat := if (blocks.getD i 0).testBit j then 1 else 0
def inverse (j i : Nat) : Nat := if (blocks.getD i 0).testBit j then 1 else 2

theorem inverse_matrix : (List.range 7).all (fun i => (List.range 7).all (fun j =>
  ((List.range 7).foldl (fun s k => s + incidence i k * inverse k j) 0) % 3 == (if i=j then 1 else 0))) = true := by decide

theorem column_sums : (List.range 7).all (fun j =>
  ((List.range 7).foldl (fun s k => s + inverse k j) 0) % 3 == 1) = true := by decide

def noIncidence (i : Nat) : List Nat := (List.range 7).filter fun j => !(blocks.getD j 0).testBit i

theorem triple_lengths : (List.range 7).all (fun i => (noIncidence i).length == 3) = true := by decide

-- The coefficient of each block label in a recovered singleton is 1
-- plus the indicator of the triple of blocks not containing it.
theorem singleton_coefficient : (List.range 7).all (fun i => (List.range 7).all (fun j =>
  inverse i j == (1 + (if (noIncidence i).contains j then 1 else 0) : Nat))) = true := by decide

theorem offset_if_disjoint : ∀ h l : F3, (h+l)-l=h := by decide
theorem offset_if_incident : ∀ h l : F3, (h-l)-l=h+l := by decide

theorem interior_pair : ∀ x y l e : F3, x+y=e ↔ (x+l)+(y+l)=e-l := by decide

theorem exterior_pair : ∀ x y l u e : F3, x+y=e ↔ u=e-l-(x+l+u)-(y+l+u) := by decide

theorem complement_interior : ∀ r s e Y : F3, (e+Y-r)+(e+Y-s)=e ↔ r+s=e-Y := by decide

theorem complement_exterior : ∀ r s e Y : F3, e-((e+Y-r)+(e+Y-s))=Y-(e-r-s) := by decide

#print axioms block_list
#print axioms kernel_masks
#print axioms core_cosets
#print axioms complementary_syndromes
#print axioms inverse_matrix
#print axioms column_sums
#print axioms triple_lengths
#print axioms singleton_coefficient
#print axioms offset_if_disjoint
#print axioms offset_if_incident
#print axioms interior_pair
#print axioms exterior_pair
#print axioms complement_interior
#print axioms complement_exterior
end FanoMultiset
