import Std

/- The field is the polynomial quotient F_2[T]/(T^3+T+1), with binary
   coefficients encoded in 0..7.  The operations and field laws are also
   exhaustively checked below. -/
namespace ModelII8Lift30

set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev F := Nat
abbrev P := Nat × Nat × Nat
abbrev Line := P × P

def els : List F := List.range 8

def add (a b : F) : F := Nat.xor a b

def xtime (a : F) : F := if a < 4 then 2*a else Nat.xor (2*a) 11

def mul (a b : F) : F :=
  add (if b % 2 = 1 then a else 0)
    (add (if b / 2 % 2 = 1 then xtime a else 0)
         (if b / 4 % 2 = 1 then xtime (xtime a) else 0))

def sq (a : F) : F := mul a a

def tr (a : F) : F := add a (add (sq a) (sq (sq a)))

def plus (p q : P) : P := (add p.1 q.1, add p.2.1 q.2.1, add p.2.2 q.2.2)

def scale (t : F) (p : P) : P := (mul t p.1,mul t p.2.1,mul t p.2.2)

def dot (p q : P) : F := add (mul p.1 q.1) (add (mul p.2.1 q.2.1) (mul p.2.2 q.2.2))

def points : List P := els.flatMap fun x => els.flatMap fun y => els.map fun z => (x,y,z)

def normals : List P := (els.flatMap fun a => els.map fun b => (1,a,b)) ++
  (els.map fun b => (0,1,b)) ++ [(0,0,1)]

def hole (p : P) : Bool := p.2.1 == sq p.1 && tr p.2.2 == 0

def lines : List Line := [
  ((0,0,1),(1,0,7)),
  ((0,0,3),(1,4,4)),
  ((0,0,5),(1,3,2)),
  ((0,0,7),(1,6,7)),
  ((0,1,0),(1,5,3)),
  ((0,1,1),(1,7,0)),
  ((0,1,2),(1,6,3)),
  ((0,1,3),(1,6,3)),
  ((0,1,4),(1,4,6)),
  ((0,1,5),(1,4,6)),
  ((0,1,6),(1,2,5)),
  ((0,1,7),(1,2,5)),
  ((0,2,0),(1,6,5)),
  ((0,2,1),(1,6,5)),
  ((0,2,2),(1,5,6)),
  ((0,2,3),(1,5,6)),
  ((0,2,4),(1,0,5)),
  ((0,2,5),(1,3,0)),
  ((0,2,6),(1,7,1)),
  ((0,2,7),(1,7,1)),
  ((0,3,0),(0,0,1)),
  ((0,4,0),(1,3,6)),
  ((0,4,1),(1,3,6)),
  ((0,4,2),(1,7,7)),
  ((0,4,3),(1,7,7)),
  ((0,4,4),(1,2,7)),
  ((0,4,5),(1,2,7)),
  ((0,4,6),(1,4,3)),
  ((0,4,7),(1,4,3)),
  ((0,5,0),(1,7,4)),
  ((0,5,1),(1,7,4)),
  ((0,5,2),(1,4,1)),
  ((0,5,3),(1,2,1)),
  ((0,5,4),(1,3,3)),
  ((0,5,5),(1,3,3)),
  ((0,5,6),(1,5,7)),
  ((0,5,7),(1,0,2)),
  ((0,6,0),(1,4,2)),
  ((0,6,1),(1,4,2)),
  ((0,6,2),(1,5,2)),
  ((0,6,3),(1,5,2)),
  ((0,6,4),(1,2,2)),
  ((0,6,5),(1,0,1)),
  ((0,6,6),(1,6,4)),
  ((0,6,7),(1,6,4)),
  ((0,7,0),(1,3,1)),
  ((0,7,1),(1,3,1)),
  ((0,7,2),(1,5,5)),
  ((0,7,3),(1,5,5)),
  ((0,7,4),(1,2,4)),
  ((0,7,5),(1,2,4)),
  ((0,7,6),(1,7,6)),
  ((0,7,7),(1,6,0)),
  ((1,0,7),(0,1,6)),
  ((2,0,5),(0,1,5)),
  ((3,4,0),(0,0,1)),
  ((4,1,0),(0,0,1)),
  ((5,0,6),(0,1,2)),
  ((6,7,0),(0,0,1)),
  ((7,0,3),(0,1,0))
]

def onLine (l : Line) : List P := els.map fun t => plus l.1 (scale t l.2)

def covered : List P := lines.flatMap onLine

def countP (p : P) (xs : List P) : Nat := xs.count p

def fieldLaws : Bool := els.all fun a => els.all fun b =>
  add a b < 8 && mul a b < 8 && add a b == add b a && mul a b == mul b a &&
  add a a == 0 && add a 0 == a && mul a 1 == a && mul a 0 == 0 &&
  (a == 0 || els.any (fun c => mul a c == 1)) &&
  els.all (fun c => add (add a b) c == add a (add b c) &&
    mul (mul a b) c == mul a (mul b c) && mul a (add b c) == add (mul a b) (mul a c))

theorem field_laws : fieldLaws = true := by decide
#print axioms field_laws

theorem trace_binary : els.all (fun x => tr x < 2) = true := by decide
#print axioms trace_binary

theorem dimensions_counts : lines.length = 60 ∧ (points.filter hole).length = 32 ∧
  (lines.filter (fun l => l.2 == (0,0,1))).length = 4 := by decide

theorem valid_affine_lines : lines.all (fun l => l.2 != (0,0,0) &&
    (onLine l).length == 8 && (onLine l).eraseDups.length == 8 &&
    (onLine l).all (fun p => points.contains p)) = true := by decide

/- Exact coverage is computed by a collision-detecting bitset of the 512
   point indices.  The mask is built from the actual affine point list,
   not from a supplied list of covered point indices. -/
def encode (p : P) : Nat := p.1 * 64 + p.2.1 * 8 + p.2.2

def insertPoint (acc : Nat × Bool) (p : P) : Nat × Bool :=
  let bit := Nat.shiftLeft 1 (encode p)
  (Nat.lor acc.1 bit, acc.2 && (Nat.land acc.1 bit == 0))

def coverageCheck : Bool :=
  let a := covered.foldl insertPoint (0,true)
  let b := (points.filter fun p => !hole p).foldl insertPoint (0,true)
  a == b && a.2

theorem exact_coverage : coverageCheck = true := by decide
#print axioms exact_coverage

/- All ordinary planes have at most one contained line.  A vertical
   plane has at most two.  Every plane meets the singleton set in at
   most 8 points (one possible z per x in ordinary planes; at most two
   x roots of a degree-at-most-two equation in vertical planes). -/
def offsets (n : P) : List F :=
  lines.filterMap fun l => if dot n l.2 == 0 then some (dot n l.1) else none

def ordinaryCheckAt (a : F) : Bool := els.all fun b =>
  let ds := offsets (a,b,1)
  ds.eraseDups.length == ds.length

def verticalCheck : Bool := ((els.map fun a => (1,a,0)) ++ [(0,1,0)]).all fun n =>
  let ds := offsets n
  els.all fun d => ds.count d <= 2

theorem ordinary_0 : ordinaryCheckAt 0 = true := by decide
theorem ordinary_1 : ordinaryCheckAt 1 = true := by decide
theorem ordinary_2 : ordinaryCheckAt 2 = true := by decide
theorem ordinary_3 : ordinaryCheckAt 3 = true := by decide
theorem ordinary_4 : ordinaryCheckAt 4 = true := by decide
theorem ordinary_5 : ordinaryCheckAt 5 = true := by decide
theorem ordinary_6 : ordinaryCheckAt 6 = true := by decide
theorem ordinary_7 : ordinaryCheckAt 7 = true := by decide
theorem all_ordinary : els.all ordinaryCheckAt = true := by
  simp only [els, show List.range 8 = [0,1,2,3,4,5,6,7] by decide, List.all_cons, List.all_nil, ordinary_0, ordinary_1, ordinary_2, ordinary_3, ordinary_4, ordinary_5, ordinary_6, ordinary_7]
  <;> decide

theorem all_vertical : verticalCheck = true := by decide
#print axioms all_ordinary
#print axioms all_vertical

/- Analytic bridge: a full nonvertical line in H would have normalized
   direction (1,a,b) or (0,1,b).  For the first case, subtract the
   parabola equation at parameters 0 and 1, and 0 and 2; this forces
   the two inconsistent equations below.  The second case changes y
   at constant x.  A vertical line runs through all z, including 1. -/
theorem no_full_singleton_line_core :
    (els.all fun a => !(mul a 1 == sq 1 && mul a 2 == sq 2)) = true ∧ tr 1 = 1 := by decide
#print axioms no_full_singleton_line_core

#print axioms dimensions_counts
#print axioms valid_affine_lines
end ModelII8Lift30
