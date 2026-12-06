import Std

namespace SingletonF4Agent64
abbrev Point := Nat × Nat × Nat

def els := List.range 4
def pts : List Point := els.flatMap fun x => els.flatMap fun y => els.map fun z => (x,y,z)
def add4 (a b : Nat) : Nat := a ^^^ b
-- F4 = F2[w]/(w^2+w+1), elements 0, 1, w, w+1 encoded 0,1,2,3.
def mul4 (a b : Nat) : Nat :=
  let c := (if b % 2 == 1 then a else 0) ^^^ (if b / 2 == 1 then 2*a else 0)
  if c >= 4 then c ^^^ 7 else c

def plus (a b : Point) : Point := (add4 a.1 b.1, add4 a.2.1 b.2.1, add4 a.2.2 b.2.2)
def smul (t : Nat) (a : Point) : Point := (mul4 t a.1,mul4 t a.2.1,mul4 t a.2.2)
def dot (a b : Point) : Nat := add4 (add4 (mul4 a.1 b.1) (mul4 a.2.1 b.2.1)) (mul4 a.2.2 b.2.2)
def zero : Point := (0,0,0)
def line (a v : Point) : List Point := els.map fun t => plus a (smul t v)
def plane (v : Point) (c : Nat) : List Point := pts.filter fun p => dot v p == c

-- Base points and directions of 14 affine lines.
def parameters : List (Point × Point) := [
  ((0,0,2),(1,2,1)),
  ((0,1,2),(1,2,3)),
  ((0,0,3),(1,0,0)),
  ((0,3,3),(1,1,2)),
  ((0,2,2),(1,2,0)),
  ((2,0,0),(0,1,3)),
  ((0,3,1),(1,2,2)),
  ((0,2,1),(1,0,3)),
  ((0,3,0),(1,0,2)),
  ((0,2,0),(1,1,3)),
  ((0,2,3),(1,0,3)),
  ((0,1,3),(1,0,1)),
  ((0,3,2),(1,0,2)),
  ((3,0,1),(0,1,2))]

def lines : List (List Point) := parameters.map fun av => line av.1 av.2
def holes : List Point := pts.filter fun p => p.1 < 2 && p.2.1 < 2 && p.2.2 < 2
def blocks : List (List Point) := lines ++ holes.map fun p => [p]
def subset (a b : List Point) : Bool := a.all fun p => b.contains p
def eqSet (a b : List Point) : Bool := subset a b && subset b a
def closed (a : List Point) : Bool := blocks.all fun b => !(b.any fun p => a.contains p) || subset b a
def block (a : List Point) : Bool := blocks.any fun b => eqSet a b

def validPartition : Bool := pts.all fun p => (blocks.filter fun b => b.contains p).length == 1
def validParameters : Bool := parameters.all fun av => pts.contains av.1 && pts.contains av.2 && av.2 != zero
def validLines : Bool := lines.all fun l => l.length == 4 && l.Nodup && subset l pts
-- A proper closed line is a block or consists entirely of singleton points.
def noHoleLine : Bool := pts.all fun a => pts.all fun v => v == zero || !subset (line a v) holes
-- Every nonzero linear functional is nonzero on at least one line direction,
-- so its every affine level plane meets but does not contain that line.
def directionSpan : Bool := pts.all fun v => v == zero || parameters.any fun av => dot v av.2 != 0
-- Also check literal affine planes against the partition (not merely directions).
def irreduciblePlanes : Bool := pts.all fun v => v == zero || els.all fun c => !closed (plane v c) || block (plane v c)

def fieldLaws : Bool := els.all fun a => els.all fun b => els.all fun c =>
  els.contains (add4 a b) && els.contains (mul4 a b) &&
  add4 a b == add4 b a && mul4 a b == mul4 b a &&
  add4 (add4 a b) c == add4 a (add4 b c) &&
  mul4 (mul4 a b) c == mul4 a (mul4 b c) &&
  mul4 a (add4 b c) == add4 (mul4 a b) (mul4 a c) &&
  add4 a 0 == a && add4 a a == 0 && mul4 a 1 == a &&
  (a == 0 || els.any fun b => mul4 a b == 1)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem concrete_field : fieldLaws = true := by decide
theorem concrete_partition : validPartition = true := by decide
theorem concrete_parameters : validParameters = true := by decide
theorem concrete_lines : validLines = true := by decide
theorem concrete_no_hole_line : noHoleLine = true := by decide
theorem concrete_directions : directionSpan = true := by decide
theorem concrete_planes : irreduciblePlanes = true := by decide
theorem concrete_counts : lines.length = 14 ∧ holes.length = 8 := by decide

#print axioms concrete_field
#print axioms concrete_partition
#print axioms concrete_parameters
#print axioms concrete_lines
#print axioms concrete_no_hole_line
#print axioms concrete_directions
#print axioms concrete_planes
#print axioms concrete_counts
end SingletonF4Agent64
