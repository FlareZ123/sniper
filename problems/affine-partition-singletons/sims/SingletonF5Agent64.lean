import Std

namespace SingletonF5Agent64
abbrev Point := Nat × Nat × Nat

def els := List.range 5
def pts : List Point := els.flatMap fun x => els.flatMap fun y => els.map fun z => (x,y,z)
def add5 (a b : Nat) : Nat := (a+b)%5
def mul5 (a b : Nat) : Nat := (a*b)%5

def plus (a b : Point) : Point := (add5 a.1 b.1, add5 a.2.1 b.2.1, add5 a.2.2 b.2.2)
def smul (t : Nat) (a : Point) : Point := (mul5 t a.1,mul5 t a.2.1,mul5 t a.2.2)
def dot (a b : Point) : Nat := add5 (add5 (mul5 a.1 b.1) (mul5 a.2.1 b.2.1)) (mul5 a.2.2 b.2.2)
def zero : Point := (0,0,0)
def line (a v : Point) : List Point := els.map fun t => plus a (smul t v)
def plane (v : Point) (c : Nat) : List Point := pts.filter fun p => dot v p == c

-- Base points and directions of 22 affine lines.
def parameters : List (Point × Point) := [
  ((4,4,0),(0,0,1)),
  ((0,0,1),(0,1,0)),
  ((1,0,3),(0,1,1)),
  ((3,0,3),(0,1,3)),
  ((2,0,3),(0,1,4)),
  ((0,0,0),(1,0,0)),
  ((0,3,2),(1,0,1)),
  ((0,1,0),(1,0,3)),
  ((0,2,3),(1,0,3)),
  ((0,1,3),(1,1,0)),
  ((0,2,4),(1,1,1)),
  ((0,4,0),(1,1,2)),
  ((0,0,2),(1,2,0)),
  ((0,4,3),(1,2,2)),
  ((0,2,2),(1,2,3)),
  ((0,3,0),(1,2,4)),
  ((0,0,3),(1,3,1)),
  ((0,3,4),(1,3,2)),
  ((0,4,2),(1,3,2)),
  ((0,1,4),(1,3,4)),
  ((0,4,4),(1,4,3)),
  ((0,1,2),(1,4,4))]

def lines : List (List Point) := parameters.map fun av => line av.1 av.2
def holes : List Point := [
  (0,0,4),
  (0,2,0),
  (0,3,3),
  (1,1,2),
  (1,4,1),
  (1,4,4),
  (2,0,2),
  (2,0,4),
  (2,3,1),
  (3,1,0),
  (3,2,3),
  (3,4,4),
  (4,1,4),
  (4,2,4),
  (4,3,4)]
def blocks : List (List Point) := lines ++ holes.map fun p => [p]
def subset (a b : List Point) : Bool := a.all fun p => b.contains p
def eqSet (a b : List Point) : Bool := subset a b && subset b a
def closed (a : List Point) : Bool := blocks.all fun b => !(b.any fun p => a.contains p) || subset b a
def block (a : List Point) : Bool := blocks.any fun b => eqSet a b

def validPartition : Bool := pts.all fun p => (blocks.filter fun b => b.contains p).length == 1
def validParameters : Bool := parameters.all fun av => pts.contains av.1 && pts.contains av.2 && av.2 != zero
def validLines : Bool := lines.all fun l => l.length == 5 && l.Nodup && subset l pts
-- A proper closed line is a block or consists entirely of singleton points.
def noHoleLine : Bool := holes.all fun a => pts.all fun v => v == zero || !subset (line a v) holes
-- Every nonzero linear functional is nonzero on at least one line direction,
-- so its every affine level plane meets but does not contain that line.
def directionSpan : Bool := pts.all fun v => v == zero || parameters.any fun av => dot v av.2 != 0
-- For every affine plane, a line direction outside its direction space
-- guarantees a selected line meets it transversely. Thus directionSpan suffices.

def fieldLaws : Bool := els.all fun a => els.all fun b => els.all fun c =>
  els.contains (add5 a b) && els.contains (mul5 a b) &&
  add5 a b == add5 b a && mul5 a b == mul5 b a &&
  add5 (add5 a b) c == add5 a (add5 b c) &&
  mul5 (mul5 a b) c == mul5 a (mul5 b c) &&
  mul5 a (add5 b c) == add5 (mul5 a b) (mul5 a c) &&
  add5 a 0 == a && add5 a (5-a) == 0 && mul5 a 1 == a &&
  (a == 0 || els.any fun b => mul5 a b == 1)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem concrete_field : fieldLaws = true := by decide
theorem concrete_partition : validPartition = true := by decide
theorem concrete_parameters : validParameters = true := by decide
theorem concrete_lines : validLines = true := by decide
theorem concrete_no_hole_line : noHoleLine = true := by decide
theorem concrete_directions : directionSpan = true := by decide
theorem concrete_counts : lines.length = 22 ∧ holes.length = 15 ∧ holes.Nodup ∧ subset holes pts = true := by decide

#print axioms concrete_field
#print axioms concrete_partition
#print axioms concrete_parameters
#print axioms concrete_lines
#print axioms concrete_no_hole_line
#print axioms concrete_directions
#print axioms concrete_counts
end SingletonF5Agent64
