import Lean

/-! Independent finite checks for the exact six-face panel and tetrahelix.
Geometry, topology of the prism model, and the real cosine identity are prose. -/
namespace DomeRelay70

abbrev V := Bool × Fin 3
abbrev Face := V × V × V

def a (i : Fin 3) : V := (false,i)
def b (i : Fin 3) : V := (true,i)
def nxt (i : Fin 3) : Fin 3 := i + 1

def authorFaces : List Face :=
  [(b 0,a 1,a 2), (a 0,b 1,a 2), (a 0,a 1,b 2),
   (a 0,b 1,b 2), (b 0,a 1,b 2), (b 0,b 1,a 2)]

-- Side quadrilaterals of a triangular prism. The upper port is cyclically shifted.
def prismFaces : List Face :=
  [(a 0,a 1,b 2), (a 0,b 2,b 1),
   (a 1,a 2,b 0), (a 1,b 0,b 2),
   (a 2,a 0,b 1), (a 2,b 1,b 0)]

def verts (f : Face) : List V := [f.1,f.2.1,f.2.2]
def supports (fs : List Face) (u v w : V) : Bool :=
  fs.any (fun f => (verts f).contains u && (verts f).contains v && (verts f).contains w)

theorem prism_matches_author : forall u v w : V,
    supports prismFaces u v w = supports authorFaces u v w := by
  intro u v w
  rcases u with ⟨p,i⟩
  rcases v with ⟨q,j⟩
  rcases w with ⟨r,k⟩
  cases p <;> cases q <;> cases r <;> revert k j i <;> decide

theorem all_prism_faces_distinct : forall f, f ∈ prismFaces ->
    (verts f).Nodup := by decide

def directedEdges (f : Face) : List (V × V) :=
  [(f.1,f.2.1),(f.2.1,f.2.2),(f.2.2,f.1)]
def countDirected (u v : V) : Nat :=
  (prismFaces.flatMap directedEdges).count (u,v)
def boundaryCoeff (u v : V) : Int := (countDirected u v : Int) - countDirected v u

def cyclicCoeff (i j : Fin 3) : Int :=
  if j = nxt i then 1 else if i = nxt j then -1 else 0

theorem panel_boundary_orientation : forall u v : V,
    boundaryCoeff u v =
      if u.1 = v.1 then (if u.1 then -(cyclicCoeff u.2 v.2) else cyclicCoeff u.2 v.2) else 0 := by
  intro u v
  rcases u with ⟨p,i⟩
  rcases v with ⟨q,j⟩
  cases p <;> cases q <;> revert j i <;> decide

theorem cross_edges_two_faces : forall u v : V,
    u.1 ≠ v.1 -> u.2 ≠ v.2 -> countDirected u v = 1 /\ countDirected v u = 1 := by
  intro u v
  rcases u with ⟨p,i⟩
  rcases v with ⟨q,j⟩
  cases p <;> cases q <;> revert j i <;> decide

-- Rational arithmetic for the actual Euclidean tetrahelix parameters.
-- cos(theta)=-2/3, radius^2=27/100, vertical step^2=1/10.
def cosMultiple : Nat -> Rat
  | 0 => 1
  | 1 => -2/3
  | n+2 => 2 * (-2/3) * cosMultiple (n+1) - cosMultiple n

def distanceSq (k : Nat) : Rat :=
  2 * (27/100) * (1 - cosMultiple k) + (k : Rat)^2 * (1/10)

theorem helix_unit_offsets : forall k : Fin 3, distanceSq (k.val + 1) = 1 := by decide +kernel

theorem cosine_offsets : cosMultiple 1 = -2/3 /\ cosMultiple 2 = -1/9 /\ cosMultiple 3 = 22/27 := by decide +kernel

#print axioms prism_matches_author
#print axioms all_prism_faces_distinct
#print axioms panel_boundary_orientation
#print axioms cross_edges_two_faces
#print axioms helix_unit_offsets
#print axioms cosine_offsets
end DomeRelay70
