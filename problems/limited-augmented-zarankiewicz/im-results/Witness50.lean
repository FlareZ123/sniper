import Std

namespace Fano50
abbrev Cell := Nat × Nat
abbrev Pair := Cell × Cell

def rowMasks : List Nat := [3,5,6,25,97,42,82,76,52]
def base : List Cell := (List.range 9).flatMap fun i =>
  ((List.range 7).filter fun j => (rowMasks[i]!).testBit j).map fun j => (i,j)
def pairs : List Pair := [( (0,2),(6,5)),((2,0),(8,6)),((1,4),(3,1)),((4,1),(6,2)),((2,3),(7,4)),((4,3),(8,0)),((0,3),(7,5)),((1,5),(5,6))]
def ends : List Cell := pairs.flatMap fun (u,v) => [u,v]
def occupied (c : Cell) : Bool := (base ++ ends).contains c
def checkPair (e : Pair) : Bool :=
  let ((i,j),(p,q)) := e
  let c2 := i == p || j == q || !(occupied (i,q) && occupied (p,j))
  let c3 := (List.range 9).all fun k => (List.range 7).all fun l =>
    k == i || k == p || l == j || l == q ||
    !(occupied (k,l) && occupied (k,j) && occupied (k,q) && occupied (i,l) && occupied (p,l))
  c2 && c3

theorem base_count : base.length = 24 := by decide
theorem base_rectangle_free :
  (List.range 9).all (fun i => (List.range 9).all (fun p => (List.range 7).all (fun j => (List.range 7).all (fun q =>
    i == p || j == q || !(base.contains (i,j) && base.contains (i,q) && base.contains (p,j) && base.contains (p,q)))))) = true := by decide
theorem literal_lower : pairs.length = 8 ∧ ends.Nodup ∧ (ends.all fun u => u.1 < 9 && u.2 < 7 && !base.contains u) = true ∧ pairs.all checkPair = true := by decide

-- The counter update is an equivalence, not only a one-way constraint.
theorem count_encoding (a b y c : Bool) :
  ((!a || c) && (!y || !b || c) && (!c || a || y) && (!c || a || b)) = true ↔ c = (a || (y && b)) := by
  cases a <;> cases b <;> cases y <;> cases c <;> decide

theorem eq_encoding (e x y z : Bool) :
  ((!z || e) && (!z || !x || y) && (!z || x || !y) && (!e || x || y || z) && (!e || !x || !y || z)) = true ↔ z = (e && (x == y)) := by
  cases e <;> cases x <;> cases y <;> cases z <;> decide

#print axioms base_count
#print axioms base_rectangle_free
#print axioms literal_lower
#print axioms count_encoding
#print axioms eq_encoding
end Fano50
