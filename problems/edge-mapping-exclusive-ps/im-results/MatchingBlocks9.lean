import Lean

namespace MatchingBlocks9
-- Literal nonempty one- or two-element intersections of an assigned
-- source edge with a center group of five vertices.
def sources : List Nat := [1,2,4,8,16,3,5,9,17,6,10,18,12,20,24]
def images : List Nat := [6,12,24,17,3,12,10,6,6,24,20,5,17,9,3]
-- Both lists use vertex bit masks. The image of each source is a pair.
def pairs : List Nat := [3,5,9,17,6,10,18,12,20,24]
def rules := sources.zip images

def disjointImages : Bool := rules.all fun (s,f) => pairs.contains f && (s &&& f == 0)
def noExclusivePair : Bool := rules.all fun (s,f) => rules.all fun (t,g) =>
  (s &&& t != 0) || (s &&& g != 0) || (t &&& f != 0)

theorem local_source_complete : sources = [1,2,4,8,16] ++ pairs := by decide
theorem local_images : disjointImages = true := by decide
theorem local_avoid : noExclusivePair = true := by decide

#print axioms local_source_complete
#print axioms local_images
#print axioms local_avoid
end MatchingBlocks9
