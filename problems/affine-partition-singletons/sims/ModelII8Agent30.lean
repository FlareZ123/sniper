import Std

namespace ModelII8Agent30

-- Polynomial-basis GF(8), reduction X^3+X+1.
def add (a b : Nat) : Nat := a ^^^ b
def xtime (a : Nat) : Nat := if a < 4 then 2*a else (2*a) ^^^ 11
def mul (a b : Nat) : Nat :=
  add (add (if b % 2 = 1 then a else 0)
    (if b / 2 % 2 = 1 then xtime a else 0))
    (if b / 4 % 2 = 1 then xtime (xtime a) else 0)
def trace (a : Nat) : Nat := add a (add (mul a a) (mul (mul a a) (mul a a)))
abbrev Point := Nat × Nat × Nat
abbrev Line := Point × Point

def lines : List Line := [
  ((0,1,0),(1,0,5)),
  ((0,1,1),(0,0,5)),
  ((0,1,2),(4,0,2)),
  ((0,1,3),(5,0,5)),
  ((0,1,4),(2,0,1)),
  ((0,1,5),(3,0,6)),
  ((0,1,6),(7,0,4)),
  ((0,1,7),(6,0,4)),
  ((1,0,0),(0,1,7)),
  ((1,0,1),(0,0,7)),
  ((1,0,2),(0,2,4)),
  ((1,0,3),(0,3,5)),
  ((1,0,4),(0,5,2)),
  ((1,0,5),(0,4,2)),
  ((1,0,6),(0,7,0)),
  ((1,0,7),(0,6,0)),
  ((1,1,1),(0,1,6)),
  ((1,1,3),(0,3,4)),
  ((1,1,5),(0,5,3)),
  ((1,1,7),(0,7,1)),
  ((1,2,4),(0,1,3)),
  ((1,2,5),(0,7,6)),
  ((1,2,6),(0,4,7)),
  ((1,2,7),(0,2,5)),
  ((1,3,1),(0,4,5)),
  ((1,3,3),(0,6,2)),
  ((1,3,4),(0,7,7)),
  ((1,3,6),(0,5,6)),
  ((1,4,2),(0,6,6)),
  ((1,4,3),(0,4,3)),
  ((1,4,6),(0,1,1)),
  ((1,4,7),(0,3,7)),
  ((1,5,0),(0,5,1)),
  ((1,5,1),(0,2,0)),
  ((1,5,1),(0,2,2)),
  ((1,5,2),(0,3,0)),
  ((1,5,2),(0,3,1)),
  ((1,5,3),(0,4,0)),
  ((1,5,4),(0,1,0)),
  ((1,5,5),(0,6,5)),
  ((1,5,5),(0,6,7)),
  ((1,5,6),(0,7,4)),
  ((1,5,6),(0,7,5)),
  ((1,5,7),(0,0,3)),
  ((1,6,2),(0,1,5)),
  ((1,6,3),(0,5,7)),
  ((1,6,4),(0,2,6)),
  ((1,6,5),(0,6,1)),
  ((1,7,0),(0,7,3)),
  ((1,7,1),(0,2,1)),
  ((1,7,1),(0,2,3)),
  ((1,7,2),(0,3,2)),
  ((1,7,2),(0,3,3)),
  ((1,7,3),(0,0,1)),
  ((1,7,4),(0,5,4)),
  ((1,7,4),(0,5,5)),
  ((1,7,5),(0,6,4)),
  ((1,7,6),(0,1,2)),
  ((1,7,7),(0,4,4)),
  ((1,7,7),(0,4,6))]

def enc (p : Point) : Nat := 64*p.1 + 8*p.2.1 + p.2.2
def dec (n : Nat) : Point := (n/64,n/8%8,n%8)
def eval (l : Line) (t : Nat) : Point :=
  (add l.2.1 (mul t l.1.1),
   add l.2.2.1 (mul t l.1.2.1),
   add l.2.2.2 (mul t l.1.2.2))
def hole (p : Point) : Bool := p.2.1 == mul p.1 p.1 && trace p.2.2 == 0
def pts (l : Line) : List Nat := (List.range 8).map (fun t => enc (eval l t))
def cover : List Nat := lines.flatMap pts
def complement : List Nat := (List.range 512).filter (fun n => !(hole (dec n)))
def g (p : Point) : Point := (add p.1 1,add p.2.1 1,add p.2.2 (add p.1 p.2.1))
def gpts (l : Line) : List Nat := (List.range 8).map (fun t => enc (g (eval l t)))

theorem line_count : lines.length = 60 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem hole_count : complement.length = 480 := by decide
-- A 512-bit set representation and the total size establish multiset equality.
def bits (l : List Nat) : Nat := l.foldl (fun b n => b ||| (1 <<< n)) 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cover_count : cover.length = 480 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_cover : bits cover = bits complement := by decide

-- Each image line under the free shear is a listed line.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shear_invariant : (lines.all (fun l =>
  (lines.map (fun k => bits (pts k))).contains (bits (gpts l)))) = true := by decide

theorem independent_directions :
  (lines.map Prod.fst).contains (1,0,0) = true ∧
  (lines.map Prod.fst).contains (0,1,0) = true ∧
  (lines.map Prod.fst).contains (0,1,1) = true := by decide

#print axioms line_count
#print axioms hole_count
#print axioms cover_count
#print axioms exact_cover
#print axioms shear_invariant
#print axioms independent_directions
end ModelII8Agent30
