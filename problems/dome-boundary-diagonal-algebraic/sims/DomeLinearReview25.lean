import Lean

/-! Independent algebraic core of Miranda linear-complexity Review B.
No analytic or topology theorem is encoded as an unproved axiom. -/
namespace DomeLinearReview25
open Lean.Grind
structure V (K : Type) where
  x : K
  y : K
  z : K
variable {K : Type} [CommRing K]

def add (u v : V K) : V K := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def neg (u : V K) : V K := ⟨-u.x,-u.y,-u.z⟩
def scale (s : K) (u : V K) : V K := ⟨s*u.x,s*u.y,s*u.z⟩
def dot (u v : V K) : K := u.x*v.x+u.y*v.y+u.z*v.z
def cross (u v : V K) : V K := ⟨u.y*v.z-u.z*v.y,u.z*v.x-u.x*v.z,u.x*v.y-u.y*v.x⟩
def det (u v w : V K) : K := dot (cross u v) w

theorem det_rotations (a b u : V K) :
    det (cross a u) (cross b u) u = dot u u * dot (cross a b) u := by
  unfold det dot cross
  grind

theorem det_rotation_tangent (a u v : V K) :
    det (cross a u) v u = dot u u * dot a v - dot a u * dot u v := by
  unfold det dot cross
  grind

theorem face_form_zero (a b u v w : V K)
    (hu : dot u u=1) (hv : dot v v=1) (hw : dot w w=1)
    (hx : u.x+v.x+w.x=0) (hy : u.y+v.y+w.y=0) (hz : u.z+v.z+w.z=0) :
    det (cross a u) (cross b u) u + det (cross a v) (cross b v) v +
      det (cross a w) (cross b w) w=0 := by
  rw [det_rotations,det_rotations,det_rotations,hu,hv,hw]
  unfold dot cross
  grind

theorem orientation_cancel (u v w : V K) :
    det u v w + det (neg u) (neg v) (neg w)=0 := by
  unfold det dot cross neg
  grind

theorem collinear_component (a b u : V K) :
    det a b u + det (neg a) (neg b) (neg u)=0 := orientation_cancel a b u

-- The rank inequality that makes Sard applicable, for all n,k,k'.
theorem lower_rank (n k k' r : Nat) (hn : 3≤n) (hk : k<n-3)
    (hk' : k'≤k) (hr : r≤n-3+k') : r<2*n-6 := by omega

-- Improved radius estimate for the Voronoi cell; stated algebraically over a
-- commutative ring via the identity, with the real inequalities in prose.
theorem coordinate_pair_square (x y : K) :
    (x+y)*(x+y)+(x-y)*(x-y)=2*(x*x+y*y) := by grind

-- Independent enumeration of the scaled FCC displacement set, up to signs.
theorem fcc_path_case (a b c : Int)
    (hc : 0≤c) (hb : c≤b) (ha : b≤a) (hab : a+b≤3)
    (hpar : (a+b+c)%2=0) :
    (a=0 ∧ b=0 ∧ c=0) ∨
    ∃ x y z X Y Z : Int,
      x*x+y*y+z*z=2 ∧ X*X+Y*Y+Z*Z=2 ∧
      x+X=a ∧ y+Y=b ∧ z+Z=c := by
  have h : (a=0 ∧ b=0 ∧ c=0) ∨ (a=1 ∧ b=1 ∧ c=0) ∨
      (a=2 ∧ b=0 ∧ c=0) ∨ (a=2 ∧ b=1 ∧ c=1) := by omega
  rcases h with h | h | h | h
  · exact Or.inl h
  · obtain ⟨rfl,rfl,rfl⟩ := h
    exact Or.inr ⟨1,0,1,0,1,-1,by decide,by decide,by decide,by decide,by decide⟩
  · obtain ⟨rfl,rfl,rfl⟩ := h
    exact Or.inr ⟨1,1,0,1,-1,0,by decide,by decide,by decide,by decide,by decide⟩
  · obtain ⟨rfl,rfl,rfl⟩ := h
    exact Or.inr ⟨1,1,0,1,0,1,by decide,by decide,by decide,by decide,by decide⟩

#print axioms det_rotations
#print axioms det_rotation_tangent
#print axioms face_form_zero
#print axioms orientation_cancel
#print axioms collinear_component
#print axioms lower_rank
#print axioms coordinate_pair_square
#print axioms fcc_path_case
end DomeLinearReview25
