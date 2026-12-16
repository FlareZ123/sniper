import Std

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace Weighted204

abbrev Point := Nat × Nat × Nat
abbrev WPoint := Point × Nat

def H : List Nat := [1,2,4,8,9,13,15,16]
def N : List Nat := [3,5,6,7,10,11,12,14]

def light (z : Nat) : List WPoint :=
  [((0,0,z),1)] ++ H.map (fun x => ((x,0,z),1)) ++ H.map (fun y => ((0,y,z),1))
def heavy : List WPoint :=
  [((0,0,0),4)] ++ N.flatMap (fun x => N.map (fun y => ((x,y,0),1)))
def witness : List WPoint := heavy ++ H.flatMap light

def mass : Nat := witness.foldl (fun s p => s+p.2) 0
def collision : Nat := witness.foldl (fun s p => s + p.2*(p.2-1)) 0

def support : List Point := witness.map Prod.fst

theorem mass204 : mass = 204 := by decide
theorem collision12 : collision = 12 := by decide
theorem support201 : support.length = 201 := by decide
theorem distinctSupport : support.Nodup := by decide

def normals : List Point :=
  (List.range 17).flatMap (fun b => (List.range 17).map (fun c => (1,b,c))) ++
  (List.range 17).map (fun c => (0,1,c)) ++ [(0,0,1)]

def dot (a p : Point) : Nat := (a.1*p.1 + a.2.1*p.2.1 + a.2.2*p.2.2)%17

def planeMass (a : Point) (v : Nat) : Nat :=
  witness.foldl (fun r p => if dot a p.1 == v then r+p.2 else r) 0

def planeMasses (a : Point) : List Nat := (List.range 17).map (planeMass a)

def planeOK (a : Point) : Bool :=
  let r := planeMasses a
  r.all (fun v => v%17 == (r.head!)%17)

theorem normalCount : normals.length = 307 := by decide

def reps : List Point := [(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,3,0),(1,0,1),(1,0,3),(0,1,1),(0,1,3),(1,1,1),(1,1,3),(1,3,1),(1,3,3)]

theorem planeCongruences : reps.all planeOK = true := by decide

def emptyPlanes : Nat := normals.foldl (fun s a => s + (planeMasses a).count 0) 0



-- Support coordinates lie in one of two nine-element boxes, according to z.
def pointOK (p : Point) : Bool :=
  if p.2.2 == 0 then (p.1 == 0 || N.contains p.1) && (p.2.1 == 0 || N.contains p.2.1)
  else H.contains p.2.2 && (p.1 == 0 || H.contains p.1) && (p.2.1 == 0 || H.contains p.2.1)

theorem boxCertificate : support.all pointOK = true := by decide

-- For every affine line with a nonzero direction, the indicated nonconstant
-- coordinate misses a nine-element allowed box.  Here c is the fixed z-value
-- if the line is horizontal.  It suffices to check 1D arithmetic.
def allowed (c x : Nat) : Bool := x == 0 || (if c == 0 then N else H).contains x

def coordTest (c : Nat) : Bool := (List.range 17).all fun p =>
  ((List.range 16).map (·+1)).all fun d =>
    ((List.range 17).filter (fun t => allowed c ((p+d*t)%17))).length == 9

theorem coordinateBoxCap : coordTest 0 = true ∧ coordTest 1 = true := by decide

#print axioms mass204
#print axioms collision12
#print axioms support201
#print axioms distinctSupport
#print axioms planeCongruences
#print axioms boxCertificate
#print axioms coordinateBoxCap

end Weighted204
