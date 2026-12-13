import Std
import Lean

namespace AffineRigidity27
set_option maxRecDepth 10000
set_option maxHeartbeats 0

structure V4 where
  x : Int
  y : Int
  z : Int
  h : Int
  deriving DecidableEq, Repr, Inhabited

def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def det4 (a b c d : V4) : Int :=
  a.x * det3 b.y b.z b.h c.y c.z c.h d.y d.z d.h -
  a.y * det3 b.x b.z b.h c.x c.z c.h d.x d.z d.h +
  a.z * det3 b.x b.y b.h c.x c.y c.h d.x d.y d.h -
  a.h * det3 b.x b.y b.z c.x c.y c.z d.x d.y d.z

def gs : Array V4 := #[
  ⟨-1,-2,3,1⟩, ⟨-1,2,3,2⟩, ⟨1,-2,3,4⟩, ⟨1,2,3,8⟩,
  ⟨-2,-3,7,16⟩, ⟨-2,3,7,32⟩, ⟨2,-3,7,64⟩, ⟨2,3,7,128⟩,
  ⟨0,0,0,1⟩]

def indices := List.range 9
def quads := indices.flatMap (fun i => (indices.filter (fun j => i<j)).flatMap (fun j => (indices.filter (fun k => j<k)).flatMap (fun k => (indices.filter (fun l => k<l)).map (fun l => (i,j,k,l)))))
theorem quadruple_count : quads.length = 126 := by decide
theorem general_position : quads.all (fun (i,j,k,l) => det4 gs[i]! gs[j]! gs[k]! gs[l]! != 0) = true := by decide

-- The two row gradients of the norm constraints are independent;
-- the y,z minor is nonzero.
theorem norm_gradient_minor : (4 : Int)*(-49)-9*(-9) = -115 := by decide

def form (d1 d2 d3 p q r x y z : Rat) : Rat := d1*x*x+d2*y*y+d3*z*z+2*p*x*y+2*q*x*z+2*r*y*z

-- Four sign variants force a symmetric difference metric diagonal.
theorem rectangle_A (d1 d2 d3 p q r : Rat)
    (h1 : form d1 d2 d3 p q r (-1) (-2) 3 = 0)
    (h2 : form d1 d2 d3 p q r (-1) 2 3 = 0)
    (h3 : form d1 d2 d3 p q r 1 (-2) 3 = 0)
    (h4 : form d1 d2 d3 p q r 1 2 3 = 0) :
    p = 0 ∧ q = 0 ∧ r = 0 ∧ d1+4*d2+9*d3 = 0 := by
  simp [form] at h1 h2 h3 h4
  grind

theorem rectangle_B (d1 d2 d3 p q r : Rat)
    (h1 : form d1 d2 d3 p q r (-2) (-3) 7 = 0)
    (h2 : form d1 d2 d3 p q r (-2) 3 7 = 0)
    (h3 : form d1 d2 d3 p q r 2 (-3) 7 = 0)
    (h4 : form d1 d2 d3 p q r 2 3 7 = 0) :
    p = 0 ∧ q = 0 ∧ r = 0 ∧ 4*d1+9*d2+49*d3 = 0 := by
  simp [form] at h1 h2 h3 h4
  grind

-- M=(I+J)^2=I+5J, inverse I-5J/16 in dimension three.
def M (i j : Nat) : Int := if i=j then 6 else 5
def N (i j : Nat) : Int := if i=j then 11 else -5
def entries := (List.range 3).flatMap (fun i => (List.range 3).map (fun j => (i,j)))
theorem metric_inverse : entries.all (fun (i,j) => M i 0*N 0 j + M i 1*N 1 j + M i 2*N 2 j == if i=j then 16 else 0) = true := by decide

theorem diag_obstruction (x y z u v w : Rat) (h : x+4*y+9*z=0) (hu : u≠0) (hv : v≠0) (hw : w≠0)
  (h1 : x*y*u=0) (h2 : x*z*v=0) (h3 : y*z*w=0) : x=0 ∧ y=0 ∧ z=0 := by
  grind

#print axioms quadruple_count
#print axioms general_position
#print axioms norm_gradient_minor
#print axioms rectangle_A
#print axioms rectangle_B
#print axioms metric_inverse
#print axioms diag_obstruction
end AffineRigidity27
