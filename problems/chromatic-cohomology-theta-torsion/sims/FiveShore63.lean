import Std
namespace FiveShore63
open Lean.Grind
variable {R : Type} [CommRing R]

def d (x y : R) := x*y*(y-x)
def p (s x : R) := x*(x-s)
def v3 (x y z : R) := (y-x)*(z-x)*(z-y)
def v4 (a b c d : R) := (b-a)*(c-a)*(d-a)*(c-b)*(d-b)*(d-c)
def v0 (a b c : R) := a*b*c*v3 a b c

theorem root_three (a b c : R) : v3 a b c=d a b-d a c+d b c := by unfold v3 d; grind

theorem root_four (a b c e : R) :
    v4 a b c e=v0 b c e-v0 a c e+v0 a b e-v0 a b c := by
  unfold v4 v0 v3; grind

theorem hinge (s x y : R) : d s x-d s y=s*(p s x-p s y) := by unfold d p; grind

theorem hinge_flip (s x y : R) : d x s+d s y=s*(p s y-p s x) := by unfold d p; grind

theorem hinge_diff (s x y : R) : p s y-p s x=(y-x)*(x+y-s) := by unfold p; grind

theorem binary_constraint (s w x : R) (h : p s w=0) : d x w= -w*p s x := by
  unfold d p at *; grind

theorem split_pair (s x y : R) (h : x+y=s) (h' : x*y=0) :
    p s x=0 ∧ p s y=0 ∧ ∀ z:R, (z-x)*(z-y)=p s z := by
  unfold p; grind

theorem binary_triangle (s x y z : R) (h1 : p s x=0) (h2 : p s y=0) (h3 : p s z=0) :
    v3 x y z=0 := by unfold p at *; unfold v3; grind

theorem anchor_g (a : R) :
    a^3+(-3*a)*a^2+(-3*a)^2*a+(-3*a)^3 = -20*a^3 := by grind

theorem anchor_g1 (a : R) : 3*a^2+2*(-3*a)*a+(-3*a)^2=6*a^2 := by grind

theorem anchor_g2 (a : R) : 3*a+(-3*a)=0 := by grind

theorem anchor_ideal (a : R) (h : 6*a^2=0) (h' : 20*a^3=0) (h'' : 81*a^4=0) :
    2*a^3=0 ∧ a^4=0 := by
  have h3 : 6*a^3=0 := by grind
  have h4 : 2*a^3=0 := calc
    2*a^3 = 7*(6*a^3)-2*(20*a^3) := by grind
    _ = 0 := by rw [h3,h']; grind
  refine ⟨h4, ?_⟩
  calc
    a^4 = 81*a^4-40*a*(2*a^3) := by grind
    _ = 0 := by rw [h'',h4]; grind

-- The relative degree-three detector kills squarefree terminal triples and
-- pure cubes.  The 31-entry table is in StarVandermonde63.lean.
-- The following checks the five missing triple values when d13=d23=d24=1.
def dv (i j : Nat) : Int := if (i,j) ∈ [(1,3),(2,3),(2,4)] then 1 else 0
def tripleVal (i j k : Nat) := dv i j-dv i k+dv j k

theorem missing_values : ∀ i j k : Fin 5, i.val<j.val → j.val<k.val →
    tripleVal i.val j.val k.val = if (i.val,j.val,k.val) ∈ [(0,1,2),(0,1,4),(0,3,4),(1,2,3),(2,3,4)] then 0 else 1 := by decide

#print axioms root_three
#print axioms root_four
#print axioms hinge
#print axioms hinge_flip
#print axioms hinge_diff
#print axioms binary_constraint
#print axioms split_pair
#print axioms binary_triangle
#print axioms anchor_g
#print axioms anchor_g1
#print axioms anchor_g2
#print axioms anchor_ideal
#print axioms missing_values
end FiveShore63
