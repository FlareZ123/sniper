import Std

namespace JonesDensity105

/-- Integer-scaled prefix sums, retaining labelled multiplicity. -/
def prefixSums : List Nat → List Nat
  | [] => [0]
  | a :: as => let p := prefixSums as; p ++ p.map (a + ·)

def insertStart (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b :: bs => if a ≤ b then a :: b :: bs else b :: insertStart a bs

def sortStarts : List Nat → List Nat
  | [] => []
  | a :: as => insertStart a (sortStarts as)

def sortedStarts (as : List Nat) : List Nat :=
  sortStarts (prefixSums as)

/-- Equal-length hulls, given their sorted starting points. -/
def unionLengthAux (r a : Nat) : List Nat → Nat
  | [] => r
  | b :: rest => min r (b-a) + unionLengthAux r b rest

def unionLength (r : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => unionLengthAux r a as

def jones6 : List Nat := [31104,67392,16416,13968,5064,3172]

theorem scale_and_tail : 4*6^6 = 186624 ∧ 4*3^6-2^6 = 2852 := by decide

theorem prefix_count : (prefixSums jones6).length = 64 := by decide

theorem exact_hull_measure : unionLength 2852 (sortedStarts jones6) = 115008 := by decide

theorem gap_loss_numerator : 2*4^6 = 8192 := by decide

theorem positive_boundary_numerator :
    2*(115008-8192) - 186624 = 27008 ∧ 0 < 27008 := by decide

theorem p3_boundary_arithmetic : 2*38-45 = 31 := by decide

#print axioms scale_and_tail
#print axioms prefix_count
#print axioms exact_hull_measure
#print axioms gap_loss_numerator
#print axioms positive_boundary_numerator
#print axioms p3_boundary_arithmetic

end JonesDensity105
