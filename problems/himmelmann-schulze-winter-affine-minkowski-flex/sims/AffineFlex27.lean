import Std

namespace AffineFlex27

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

def pts : Array V4 := #[
  ⟨0,0,0,0⟩, ⟨0,0,2,0⟩, ⟨0,0,0,2⟩,
  ⟨0,1,-1,0⟩, ⟨0,1,1,0⟩,
  ⟨1,0,-1,0⟩, ⟨1,0,-1,2⟩, ⟨1,0,1,-2⟩, ⟨1,0,1,0⟩,
  ⟨1,1,0,0⟩, ⟨1,1,-2,0⟩, ⟨1,1,0,-2⟩]

def indices : List Nat := List.range 12

def pt (i : Nat) : V4 := pts[i]!

def pairs (l : List Nat) : List (Nat × Nat) :=
  l.flatMap fun i => (l.filter fun j => i<j).map fun j => (i,j)

def nullEdge (e : Nat × Nat) : Bool :=
  let d := sub (pt e.2) (pt e.1)
  d.x*d.y == 0

def oppositePair (e : Nat × Nat) : Bool :=
  (pairs indices).any fun f =>
    let a := pt e.1; let b := pt e.2
    let c := pt f.1; let d := pt f.2
    let differentCorners := ((c.x != a.x) || (c.y != a.y)) &&
      ((c.x != b.x) || (c.y != b.y)) &&
      ((d.x != a.x) || (d.y != a.y)) &&
      ((d.x != b.x) || (d.y != b.y))
    differentCorners && (add a b == add c d)

-- If a pair changes both first coordinates, its sum is also a sum of
-- vertices in the other two corner fibers. Thus it cannot be an edge.
theorem diagonal_midpoints : (pairs indices).all (fun e => nullEdge e || oppositePair e) = true := by decide

structure Facet where
  n : V4
  h : Int
  vertices : List Nat
  deriving Inhabited

def facets : List Facet := [
  ⟨⟨-1,0,0,0⟩,0,[0,1,2,3,4]⟩,
  ⟨⟨0,-1,0,0⟩,0,[0,1,2,5,6,7,8]⟩,
  ⟨⟨-2,0,0,-1⟩,0,[0,1,3,4,7,11]⟩,
  ⟨⟨-1,-1,-1,0⟩,0,[0,2,3,5,6,10]⟩,
  ⟨⟨-1,-1,-1,-1⟩,0,[0,3,5,7,10,11]⟩,
  ⟨⟨1,1,1,1⟩,2,[1,2,4,6,8,9]⟩,
  ⟨⟨1,1,1,0⟩,2,[1,4,7,8,9,11]⟩,
  ⟨⟨0,2,0,1⟩,2,[2,3,4,6,9,10]⟩,
  ⟨⟨0,1,0,0⟩,1,[3,4,9,10,11]⟩,
  ⟨⟨1,0,0,0⟩,1,[5,6,7,8,9,10,11]⟩]

def validSupport (f : Facet) : Bool :=
  indices.all (fun i => dot f.n (pt i) <= f.h) &&
  ((indices.filter fun i => dot f.n (pt i) == f.h) == f.vertices)

theorem supporting_inequalities : facets.all validSupport = true := by decide

def commonFace (e : Nat × Nat) : List Nat :=
  let fs := facets.filter fun f => f.vertices.contains e.1 && f.vertices.contains e.2
  indices.filter fun i => fs.all fun f => f.vertices.contains i

def edges : List (Nat × Nat) := (pairs indices).filter fun e => commonFace e == [e.1,e.2]

theorem certified_edges : edges.length = 29 := by decide

theorem certified_edges_null : edges.all nullEdge = true := by decide

def facePairs : List (Nat × Nat) := pairs (List.range facets.length)

def faceInter (p : Nat × Nat) : List Nat :=
  let f := facets[p.1]!; let g := facets[p.2]!
  f.vertices.filter fun i => g.vertices.contains i

def inFace (vs : List Nat) (e : Nat × Nat) : Bool := vs.contains e.1 && vs.contains e.2

def edir (e : Nat × Nat) : V4 := sub (pt e.2) (pt e.1)

def isParallelogram (vs : List Nat) : Bool :=
  match vs with
  | [a,b,c,d] =>
    add (pt a) (pt b) == add (pt c) (pt d) ||
    add (pt a) (pt c) == add (pt b) (pt d) ||
    add (pt a) (pt d) == add (pt b) (pt c)
  | _ => false

def faceRel (vs : List Nat) (e f : Nat × Nat) : Bool :=
  inFace vs e && inFace vs f &&
    (vs.length == 3 || (isParallelogram vs && (edir e == edir f || edir e == neg (edir f))))

def related (e f : Nat × Nat) : Bool :=
  facePairs.any fun p => faceRel (faceInter p) e f

def closeStep (seen : List (Nat × Nat)) : List (Nat × Nat) :=
  edges.filter fun e => seen.contains e || seen.any (related e)

def closeN (n : Nat) (seen : List (Nat × Nat)) : List (Nat × Nat) :=
  match n with
  | 0 => seen
  | n+1 => closeN n (closeStep seen)

-- Connectivity of the edge-scaling equalities induced by exposed triangles
-- and actual parallelograms. Together with connectedness of this subgraph,
-- this is a finite certificate for Minkowski indecomposability.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem one_scaling_class : (closeN 29 [(0,1)]).length = 29 := by decide

def vertexStep (seen : List Nat) : List Nat := indices.filter fun i =>
  seen.contains i || edges.any fun e =>
    (e.1 == i && seen.contains e.2) || (e.2 == i && seen.contains e.1)

def vertexClose (n : Nat) (seen : List Nat) : List Nat :=
  match n with
  | 0 => seen
  | n+1 => vertexClose n (vertexStep seen)

theorem connected_spanning : (vertexClose 12 [0]).length = 12 := by decide

-- A rational affine deformation at t=3/5, evaluated at scale 5.
def scaledA (v : V4) : V4 := ⟨5*v.x+3*v.y,4*v.y,5*v.z,5*v.w⟩

theorem scaled_length_delta (v : V4) :
  dot (scaledA v) (scaledA v) - 25*dot v v = 30*v.x*v.y := by
  cases v
  simp [scaledA, dot]
  grind

#print axioms diagonal_midpoints
#print axioms supporting_inequalities
#print axioms certified_edges
#print axioms certified_edges_null
#print axioms one_scaling_class
#print axioms connected_spanning
#print axioms scaled_length_delta
end AffineFlex27
