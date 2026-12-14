import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexPhaseMarkers63

structure Pt where
  x : Int
  y : Int
  deriving DecidableEq

def dot (a b : Pt) : Int := a.x*b.x+a.y*b.y
def sub (a b : Pt) : Pt := ⟨a.x-b.x,a.y-b.y⟩
def add (a b : Pt) : Pt := ⟨a.x+b.x,a.y+b.y⟩
def det (a b : Pt) : Int := a.x*b.y-a.y*b.x

-- Support increments of an oriented triangle at one physical vertex.
theorem support_triangle (e f g z : Pt) (h : add (add e f) g=⟨0,0⟩) :
    dot e z+dot f z+dot g z=0 := by
  cases e; cases f; cases g; cases z
  simp [add] at h
  simp [dot]
  grind

-- Shared supporting slopes at two developed sites lie on one line.
theorem common_slope_line (p q z : Pt) (u v : Int)
    (hp : u+dot (sub q p) z≤v)
    (hq : v+dot (sub p q) z≤u) :
    dot (sub q p) z=v-u := by
  cases p; cases q; cases z
  simp [sub,dot] at *
  grind

-- Three noncollinear points of the same physical tile cannot be
-- supporting slopes at two distinct developed sites.
theorem common_tile_injective (p q z0 z1 z2 : Pt) (u v : Int)
    (hdet : det (sub z1 z0) (sub z2 z0)≠0)
    (h0 : dot (sub q p) z0=v-u)
    (h1 : dot (sub q p) z1=v-u)
    (h2 : dot (sub q p) z2=v-u) : p=q := by
  cases p with | mk px py =>
  cases q with | mk qx qy =>
  cases z0 with | mk x0 y0 =>
  cases z1 with | mk x1 y1 =>
  cases z2 with | mk x2 y2 =>
  simp [det,sub,dot] at *
  have hA : (qx-px)*(x1-x0)+(qy-py)*(y1-y0)=0 := by grind
  have hB : (qx-px)*(x2-x0)+(qy-py)*(y2-y0)=0 := by grind
  have hx : (qx-px)*((x1-x0)*(y2-y0)-(y1-y0)*(x2-x0))=0 := by grind
  have hy : (qy-py)*((x1-x0)*(y2-y0)-(y1-y0)*(x2-x0))=0 := by grind
  have hx0 : qx-px=0 := (Int.mul_eq_zero.mp hx).resolve_right hdet
  have hy0 : qy-py=0 := (Int.mul_eq_zero.mp hy).resolve_right hdet
  omega

-- On an affine seven-point hole star, all four mass stencils vanish.
theorem affine_hole (o a b : Int) :
    (o+a)+(o-a)-2*o=0 ∧
    (o+b)+(o-b)-2*o=0 ∧
    (o+a)+(o+b)-(o+a+b)-o=0 ∧
    (o-a)+(o-b)-(o-a-b)-o=0 := by omega

-- Pure closed, double, triple hole labels. A recipient with two clips
-- cannot be reached by a closed or triple hole, unless that hole is mixed.
inductive Phase where
  | closed | double | triple | mixed
  deriving DecidableEq

def accepts (p : Phase) (n : Nat) : Prop :=
  match p with
  | .closed => False
  | .double => n=2
  | .triple => n=3
  | .mixed => True

theorem double_recipient_pure (p : Phase) (h : accepts p 2)
    (hn : p≠.mixed) : p=.double := by
  cases p <;> simp [accepts] at *

theorem triple_recipient_pure (p : Phase) (h : accepts p 3)
    (hn : p≠.mixed) : p=.triple := by
  cases p <;> simp [accepts] at *

-- A second distinct hole at a scaled zero-neighbor site would contribute
-- a third clip to its adjacent two-recipient site.
theorem third_clip_contradiction (k : Nat) (h : k=2) (ha : 3≤k) : False := by omega

-- Every off-parity original site is the midpoint of an edge of the
-- even sublattice. This is a parity statement for the six primitive
-- directions in the (e1,e2,e1+e2) convention.
def evenPt (p : Pt) : Prop := p.x%2=0 ∧ p.y%2=0

theorem off_parity_midpoint (p : Pt) (h : ¬evenPt p) :
    ∃ e : Pt, (e=⟨1,0⟩ ∨ e=⟨0,1⟩ ∨ e=⟨1,1⟩) ∧
      evenPt (sub p e) ∧ evenPt (add p e) := by
  cases p with | mk x y =>
  simp [evenPt] at h
  by_cases hx : x%2=0
  · refine ⟨⟨0,1⟩,Or.inr (Or.inl rfl),?_ ,?_⟩ <;> simp [evenPt,sub,add,hx] <;> omega
  · by_cases hy : y%2=0
    · refine ⟨⟨1,0⟩,Or.inl rfl,?_ ,?_⟩ <;> simp [evenPt,sub,add,hy] <;> omega
    · refine ⟨⟨1,1⟩,Or.inr (Or.inr rfl),?_ ,?_⟩ <;> simp [evenPt,sub,add] <;> omega

-- Path-length budget from midpoint -> scaled recipient -> hole.
theorem midpoint_distance (d1 d2 : Nat) (h1 : d1≤1) (h2 : d2≤2) : d1+d2≤3 := by omega

-- Logarithmic exponent arithmetic for r <= const*b*A^(3/8) and
-- A*r <= const*n^2. The variables represent scaled logarithms.
theorem marker_population_exponent (r b a n l : Int)
    (h1 : 8*r≤8*b+3*a+3*l) (h2 : a+r≤2*n) :
    11*r≤8*b+6*n+3*l := by omega

theorem critical_marker_exponent (r b a n l : Int)
    (h1 : 8*r≤8*b+3*a+3*l) (hr : 3*r=2*n) (ha : 3*a=4*n) :
    4*n≤24*b+9*l := by omega

#print axioms support_triangle
#print axioms common_slope_line
#print axioms common_tile_injective
#print axioms affine_hole
#print axioms double_recipient_pure
#print axioms triple_recipient_pure
#print axioms third_clip_contradiction
#print axioms off_parity_midpoint
#print axioms midpoint_distance
#print axioms marker_population_exponent
#print axioms critical_marker_exponent
end HexPhaseMarkers63
