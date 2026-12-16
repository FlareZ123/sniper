import Std

namespace SparseHybrid92

abbrev Pair := Nat × Nat
abbrev Color := Fin 3
abbrev TypeId := Fin 3

def marker (c : Color) : Pair :=
  if c.val = 1 then (1,0) else if c.val = 2 then (0,1) else (0,0)

def plus (p q : Pair) : Pair := (p.1+q.1,p.2+q.2)

def profile (t : TypeId) : Pair :=
  if t.val = 0 then (1,1) else if t.val = 1 then (1,2) else (2,1)

def unit (p q : Pair) : Bool :=
  p.1+1 == q.1 || q.1+1 == p.1 || p.2+1 == q.2 || q.2+1 == p.2

structure Bundle where
  tail : TypeId
  head : TypeId
  a : Color -- eligible tail port
  b : Color -- eligible head port
  c : Color -- ordinary tail port
  d : Color -- ordinary head port
  inner : Color -- L3 middle edge
  leaf : Color -- D1 private edge
  deriving DecidableEq

def valid (w : Bundle) : Bool :=
  let p := profile w.tail
  let q := profile w.head
  let mid := plus (marker w.c) (marker w.d)
  let decorated := plus (plus (marker w.a) (marker w.b)) (marker w.leaf)
  w.a != w.b && unit p q && unit p mid && unit q mid &&
  unit p (plus (marker w.a) (marker w.inner)) &&
  unit q (plus (marker w.b) (marker w.inner)) &&
  unit p decorated && unit q decorated

def root : List Bundle := [
  ⟨0,1,0,1,0,0,1,1⟩,
  ⟨1,2,2,0,2,2,0,1⟩,
  ⟨2,0,1,2,1,1,0,2⟩]

def child : List Bundle := [
  ⟨1,0,0,1,0,0,0,1⟩,
  ⟨2,0,0,2,0,0,0,2⟩,
  ⟨0,1,0,1,0,2,1,1⟩,
  ⟨2,1,0,2,0,0,0,1⟩,
  ⟨0,2,0,1,0,1,0,0⟩,
  ⟨1,2,0,2,0,0,2,1⟩]

def load (ws : List Bundle) (t : TypeId) : Pair :=
  ws.foldl (fun acc w =>
    plus acc (plus (if w.tail = t then plus (marker w.a) (marker w.c) else (0,0))
                   (if w.head = t then plus (marker w.b) (marker w.d) else (0,0)))) (0,0)

def ids : List TypeId := [0,1,2]
def colors : List Color := [0,1,2]

theorem root_valid : root.all valid = true := by decide

theorem root_loads : ids.all (fun t => load root t == profile t) = true := by decide

theorem child_valid : child.all valid = true := by decide

theorem child_parent_zero : child.all (fun w => w.a == 0 && w.c == 0) = true := by decide

theorem child_loads : ids.all (fun t => load (child.filter (fun w => w.head == t)) t == profile t) = true := by decide

theorem child_complete : ids.all (fun t => ids.all (fun s =>
    if s = t then true else (child.filter (fun w => w.tail == s && w.head == t)).length == 1)) = true := by decide

theorem direct_unit : ids.all (fun t => ids.all (fun s =>
    if s = t then true else unit (profile s) (profile t))) = true := by decide

theorem background_safe : ids.all (fun t => unit (profile t) (0,0)) = true := by decide

theorem inward_two : ids.all (fun t => colors.all (fun a =>
    (colors.filter (fun z => unit (profile t) (plus (marker a) (marker z)))).length >= 2)) = true := by decide

-- The actual literal edge may have any background counts.  A marker-unit
-- comparison is still a unit in the complete three-coordinate count vector.
theorem marker_unit_full (p q : Pair) (h : unit p q = true) :
    (p.1+1=q.1 ∨ q.1+1=p.1 ∨ p.2+1=q.2 ∨ q.2+1=p.2) := by
  simpa [unit, or_assoc] using h

#print axioms root_valid
#print axioms root_loads
#print axioms child_valid
#print axioms child_parent_zero
#print axioms child_loads
#print axioms child_complete
#print axioms direct_unit
#print axioms background_safe
#print axioms inward_two
#print axioms marker_unit_full

end SparseHybrid92
