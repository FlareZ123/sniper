import Lean

namespace UnstabilizedFano146

abbrev Vec := List Int
abbrev Term := Int × (Nat × Nat × Nat)

def u0 : Vec := [-1,-1,-1,1,0,1,1]
def v0 : Vec := [-1,0,1,0,-1,0,1]
def u1 : Vec := [-1,-1,0,0,1,1,0]
def v1 : Vec := [-1,0,1,0,0,0,0]
def du0 : Vec := [1,0,1,-3,0,1,0]
def dv0 : Vec := [0,-1,1,0,0,0,0]
def du1 : Vec := [0,0,0,-1,0,0,1]
def dv1 : Vec := [0,-1,1,0,0,-1,1]

def t00 : List Term := [(1,(1,5,3)),(-1,(4,5,3)),(1,(2,5,1)),(-1,(7,5,1)),(1,(3,5,2)),(-1,(6,5,2))]
def t11 : List Term := [(1,(1,4,2)),(-1,(5,4,2)),(1,(2,4,5)),(-1,(6,4,5))]
def t10 : List Term := [(1,(1,4,3)),(-1,(5,4,3)),(1,(2,4,3)),(-1,(6,4,3))]

def pts := [1,2,3,4,5,6,7]
def image (cols : Nat × Nat × Nat) (x : Nat) : Nat :=
  ((if x.testBit 0 then cols.1 else 0) ^^^ (if x.testBit 1 then cols.2.1 else 0)) ^^^
    (if x.testBit 2 then cols.2.2 else 0)
def pairing (x y : Nat) : Nat :=
  ((List.range 3).filter (fun i => x.testBit i && y.testBit i)).length % 2

def dualImage (cols : Nat × Nat × Nat) (y : Nat) : Nat :=
  (pts.find? (fun z => pts.all (fun x => pairing z (image cols x) == pairing y x))).getD 0

def eval (ts : List Term) (dual : Bool) : List Vec :=
  pts.map fun i => pts.map fun j =>
    (ts.map fun (c,g) => if (if dual then dualImage g j else image g j) == i then c else 0).sum

def outer (u v : Vec) : List Vec := u.map fun x => v.map fun y => x*y

def dot (u v : Vec) : Int := (List.zipWith (· * ·) u v).sum

def valid (ts : List Term) : Bool := ts.all fun (_,g) =>
  pts.all (fun x => (pts.map (image g)).contains x && (pts.map (dualImage g)).contains x)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem group_elements_valid : (valid t00 && valid t11 && valid t10) = true := by decide

theorem point_biorthogonal : (dot v0 u0, dot v0 u1, dot v1 u0, dot v1 u1) = (1,0,0,1) := by decide

theorem line_biorthogonal : (dot dv0 du0, dot dv0 du1, dot dv1 du0, dot dv1 du1) = (1,0,0,1) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem point_units : (eval t00 false, eval t11 false, eval t10 false) =
    (outer u0 v0, outer u1 v1, outer u1 v0) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem line_units : (eval t00 true, eval t11 true, eval t10 true) =
    (outer du0 dv0, outer du1 dv1, outer (du1.map (2*·)) dv0) := by decide

-- A tensor link is a unit if every switched factor is a point action;
-- repeating a line factor m times supplies a multiple of 2^m.
theorem repeated_cut_dvd (m n : Nat) (h : m ≤ n) : 2^m ∣ 2^n := by
  exact Nat.pow_dvd_pow 2 h

#print axioms group_elements_valid
#print axioms point_biorthogonal
#print axioms line_biorthogonal
#print axioms point_units
#print axioms line_units
#print axioms repeated_cut_dvd
end UnstabilizedFano146
