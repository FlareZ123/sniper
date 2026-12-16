import Std

namespace IrreducibleFlex27
set_option maxRecDepth 10000
set_option maxHeartbeats 0

structure V4 where
  x : Int
  y : Int
  z : Int
  w : Int
  deriving DecidableEq, Repr, Inhabited

def add (a b : V4) : V4 := ⟨a.x+b.x,a.y+b.y,a.z+b.z,a.w+b.w⟩
def sub (a b : V4) : V4 := ⟨a.x-b.x,a.y-b.y,a.z-b.z,a.w-b.w⟩
def neg (a : V4) : V4 := ⟨-a.x,-a.y,-a.z,-a.w⟩
def dot (a b : V4) : Int := a.x*b.x+a.y*b.y+a.z*b.z+a.w*b.w

def Q (v : V4) : Int := (v.x-v.y)^2+(v.z-v.w)^2-(v.x+v.y-v.z-v.w)^2

def pts : Array V4 := #[
  ⟨4,0,0,0⟩, ⟨0,4,0,0⟩, ⟨4,4,0,0⟩, ⟨0,0,4,0⟩, ⟨4,0,4,0⟩,
  ⟨0,4,4,0⟩, ⟨4,4,4,0⟩, ⟨0,0,0,4⟩, ⟨4,0,0,4⟩, ⟨0,4,0,4⟩,
  ⟨4,4,0,4⟩, ⟨0,0,4,4⟩, ⟨4,0,4,4⟩, ⟨0,4,4,4⟩, ⟨4,4,4,4⟩,
  ⟨3,3,-1,-1⟩, ⟨3,-1,3,-1⟩, ⟨-1,3,3,-1⟩, ⟨2,2,2,-2⟩, ⟨3,-1,-1,3⟩,
  ⟨-1,3,-1,3⟩, ⟨2,2,-2,2⟩, ⟨-1,-1,3,3⟩, ⟨2,-2,2,2⟩, ⟨-2,2,2,2⟩]

def idx : List Nat := List.range 25
def pt (i : Nat) : V4 := pts[i]!
def pairs (l : List Nat) : List (Nat × Nat) := l.flatMap fun i => (l.filter fun j => i<j).map fun j => (i,j)

structure Support where
  n : V4
  h : Int
  deriving Inhabited

def supports : Array Support := #[
  ⟨⟨1,0,0,0⟩,4⟩,
  ⟨⟨0,1,0,0⟩,4⟩,
  ⟨⟨0,0,1,0⟩,4⟩,
  ⟨⟨0,0,0,1⟩,4⟩,
  ⟨⟨1,-1,0,0⟩,4⟩,
  ⟨⟨1,0,-1,0⟩,4⟩,
  ⟨⟨1,0,0,-1⟩,4⟩,
  ⟨⟨-1,1,0,0⟩,4⟩,
  ⟨⟨0,1,-1,0⟩,4⟩,
  ⟨⟨0,1,0,-1⟩,4⟩,
  ⟨⟨-1,0,1,0⟩,4⟩,
  ⟨⟨0,-1,1,0⟩,4⟩,
  ⟨⟨0,0,1,-1⟩,4⟩,
  ⟨⟨-1,0,0,1⟩,4⟩,
  ⟨⟨0,-1,0,1⟩,4⟩,
  ⟨⟨0,0,-1,1⟩,4⟩,
  ⟨⟨-1,-1,-1,-1⟩,-4⟩]

def eqset (s : Support) : List Nat := idx.filter fun i => dot s.n (pt i) == s.h

def facets : Array (List Nat) := #[
  [0,2,4,6,8,10,12,14],
  [1,2,5,6,9,10,13,14],
  [3,4,5,6,11,12,13,14],
  [7,8,9,10,11,12,13,14],
  [0,4,8,12,16,19,23],
  [0,2,8,10,15,19,21],
  [0,2,4,6,15,16,18],
  [1,5,9,13,17,20,24],
  [1,2,9,10,15,20,21],
  [1,2,5,6,15,17,18],
  [3,5,11,13,17,22,24],
  [3,4,11,12,16,22,23],
  [3,4,5,6,16,17,18],
  [7,9,11,13,20,22,24],
  [7,8,11,12,19,22,23],
  [7,8,9,10,19,20,21],
  [0,1,3,7,15,16,17,18,19,20,21,22,23,24]]

theorem facet_equalities : (supports.toList.map eqset == facets.toList) = true := by decide

theorem vertices_distinct : pts.toList.eraseDups.length = 25 := by decide

theorem inequalities_hold : supports.toList.all (fun s => idx.all (fun i => dot s.n (pt i) <= s.h)) = true := by decide

def commonFace (e : Nat × Nat) : List Nat :=
  let fs := facets.toList.filter fun f => f.contains e.1 && f.contains e.2
  idx.filter fun i => fs.all fun f => f.contains i

def isEdge (e : Nat × Nat) : Bool := commonFace e == [e.1,e.2]

def edges : Array (Nat × Nat) := #[
  (0,2),(0,4),(0,8),(0,15),(0,16),(0,19),(1,2),(1,5),
  (1,9),(1,15),(1,17),(1,20),(2,6),(2,10),(2,15),(3,4),
  (3,5),(3,11),(3,16),(3,17),(3,22),(4,6),(4,12),(4,16),
  (5,6),(5,13),(5,17),(6,14),(6,18),(7,8),(7,9),(7,11),
  (7,19),(7,20),(7,22),(8,10),(8,12),(8,19),(9,10),(9,13),
  (9,20),(10,14),(10,21),(11,12),(11,13),(11,22),(12,14),(12,23),
  (13,14),(13,24),(15,18),(15,21),(16,18),(16,23),(17,18),(17,24),
  (19,21),(19,23),(20,21),(20,24),(22,23),(22,24)]

def edir (e : Nat × Nat) : V4 := sub (pt e.2) (pt e.1)
theorem edges_complete : ((pairs idx).filter isEdge == edges.toList) = true := by decide

theorem edges_null : edges.toList.all (fun e => Q (edir e) == 0) = true := by decide

def faceInter (i j : Nat) : List Nat := (facets[i]!).filter fun v => (facets[j]!).contains v

def inFace (vs : List Nat) (e : Nat × Nat) : Bool := vs.contains e.1 && vs.contains e.2

def isParallelogram (vs : List Nat) : Bool :=
  match vs with
  | [a,b,c,d] =>
    add (pt a) (pt b) == add (pt c) (pt d) ||
    add (pt a) (pt c) == add (pt b) (pt d) ||
    add (pt a) (pt d) == add (pt b) (pt c)
  | _ => false

structure Link where
  e : Nat
  f : Nat
  s : Nat
  t : Nat
  deriving Inhabited

def links : List Link := [
  ⟨0,21,0,6⟩,⟨0,35,0,5⟩,⟨0,3,5,6⟩,⟨0,14,5,6⟩,⟨21,16,2,12⟩,
  ⟨21,46,0,2⟩,⟨35,30,3,15⟩,⟨3,52,6,16⟩,⟨3,56,5,16⟩,⟨14,6,8,9⟩,
  ⟨14,9,8,9⟩,⟨16,44,2,10⟩,⟨16,19,10,12⟩,⟨16,26,10,12⟩,⟨30,33,13,15⟩,
  ⟨30,40,13,15⟩,⟨6,24,1,9⟩,⟨6,38,1,8⟩,⟨9,54,9,16⟩,⟨9,58,8,16⟩,
  ⟨19,61,10,16⟩,⟨26,7,7,9⟩,⟨26,10,7,9⟩,⟨40,8,7,8⟩,⟨40,11,7,8⟩,
  ⟨24,15,2,12⟩,⟨24,48,1,2⟩,⟨38,29,3,15⟩,⟨54,18,12,16⟩,⟨58,32,15,16⟩,
  ⟨7,12,1,9⟩,⟨7,39,1,7⟩,⟨10,50,9,16⟩,⟨10,59,7,16⟩,⟨8,13,1,8⟩,
  ⟨8,25,1,7⟩,⟨11,51,8,16⟩,⟨11,55,7,16⟩,⟨15,43,2,11⟩,⟨15,23,11,12⟩,
  ⟨29,37,14,15⟩,⟨18,60,11,16⟩,⟨12,1,0,6⟩,⟨12,41,0,1⟩,⟨39,31,3,13⟩,
  ⟨50,4,6,16⟩,⟨59,34,13,16⟩,⟨13,2,0,5⟩,⟨13,27,0,1⟩,⟨25,17,2,10⟩,
  ⟨51,5,5,16⟩,⟨55,20,10,16⟩,⟨1,36,0,4⟩,⟨31,45,13,14⟩,⟨4,57,4,16⟩,
  ⟨2,22,0,4⟩,⟨5,53,4,16⟩]

def validLink (l : Link) : Bool :=
  let vs := faceInter l.s l.t
  let e := edges[l.e]!
  let f := edges[l.f]!
  l.e < 62 && l.f < 62 && l.s < l.t && l.t < 17 &&
  inFace vs e && inFace vs f &&
  (vs.length == 3 || (isParallelogram vs && (edir e == edir f || edir e == neg (edir f))))

def step (s : List Nat) (l : Link) : List Nat := if s.contains l.e then l.f :: s else s

def seen : List Nat := links.foldl step [0]

theorem certified_links : links.all validLink = true := by decide

theorem one_scaling_class : seen.eraseDups.length = 58 := by decide

def vertexStep (vs : List Nat) : List Nat := idx.filter fun v => vs.contains v || seen.any fun k =>
  let e := edges[k]!
  (e.1 == v && vs.contains e.2) || (e.2 == v && vs.contains e.1)

def closeN (n : Nat) (vs : List Nat) : List Nat := match n with
  | 0 => vs
  | n+1 => closeN n (vertexStep vs)

-- All 25 vertices are joined by the certified equal-scale class.
theorem connected_spanning : (closeN 25 [0]).length = 25 := by decide

-- The radical direction is (1,1,1,1).
theorem radical_translate (v : V4) (s : Int) : Q (add v ⟨s,s,s,s⟩) = Q v := by
  cases v
  simp [Q, add]
  grind

#print axioms vertices_distinct
#print axioms inequalities_hold
#print axioms facet_equalities
#print axioms edges_complete
#print axioms edges_null
#print axioms certified_links
#print axioms one_scaling_class
#print axioms connected_spanning
#print axioms radical_translate
end IrreducibleFlex27
