import Std
namespace Distinct87
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- A genuine ring identity, with C=2 cos(2 pi/5) and C^2+C=1.
-- The three rows of the augmented determinant are each multiplied by 2.
def det3 {R : Type} [CommRing R] (a b c d e f g h i : R) : R :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem pentagon_det {R : Type} [CommRing R] (C S T D E : R)
    (hc : C*C+C-1=0) :
  det3 (C*S) (2*D) (4-2*C) (-(1+C)*T) (2*C*E) (6+2*C)
    (-(1+C)*E-C*C*D) (2*C*(T-S)) 0 =
  4*(C-2)*(D*D+4*D*E-E*E-S*S+T*T) := by
  dsimp [det3]
  grind

theorem quad_expansion {R : Type} [CommRing R] (x y z w : R) :
  (x-w)^2+4*(x-w)*(y-z)-(y-z)^2-(x+w)^2+(y+z)^2 =
    4*(y*z-x*w+(x-w)*(y-z)) := by grind

-- Cramer's rule, expressed without division assumptions on a ring.
theorem cramer_cross {R : Type} [CommRing R] (a b c d e f g h i : R)
    (hd : det3 a b c d e f g h i=0) :
    a*(c*e-b*f)+b*(a*f-c*d)=c*(a*e-b*d) ∧
    d*(c*e-b*f)+e*(a*f-c*d)=f*(a*e-b*d) ∧
    g*(c*e-b*f)+h*(a*f-c*d)=i*(a*e-b*d) := by
  dsimp [det3] at hd
  grind

-- The first-two-row determinant after multiplying both rows by 2.
theorem first_two_det {R : Type} [CommRing R] (C S T D E : R)
    (hc : C*C+C-1=0) :
  (C*S)*(2*C*E)-(2*D)*(-(1+C)*T) =
    2*(S*E+T*D+C*(T*D-S*E)) := by grind

-- Exact pentagon witness (0,1,7,3,5), scaled parameters
-- X19=19 Re(b), Y19=19 sin(theta) Im(b), Z19=19 sin(theta) Im(u).
theorem witness5 {R : Type} [CommRing R] (C : R) (hc : C*C+C-1=0) :
  let X := -11-2*C
  let Y := X
  let Z := -31+3*C
  6*C*X-8*Y=19*(4-2*C) ∧
  -10*(1+C)*X+8*C*Y=19*(6+2*C) ∧
  -4*C*X+12*Y=4*Z ∧
  -4*(1+C)*X+20*C*Y=4*C*Z := by
  dsimp
  grind

-- Distinct integer contacts of diameter <= 6 cannot satisfy the criterion.
def quadruples (n : Nat) : List (Nat × Nat × Nat × Nat) :=
  (List.range n).flatMap (fun x => (List.range n).flatMap (fun y =>
    (List.range n).flatMap (fun z => (List.range n).map (fun w => (x+1,y+1,z+1,w+1)))))
def distinct4 (x y z w : Nat) : Bool :=
  !(x==y || x==z || x==w || y==z || y==w || z==w)
def quad (x y z w : Int) : Int := y*z-x*w+(x-w)*(y-z)
def passes (x y z w : Nat) : Bool := distinct4 x y z w && quad x y z w == 0

theorem diameter6 : (quadruples 6).all (fun (x,y,z,w) =>
  !(passes x y z w)) = true := by decide
theorem diameter7_witness : distinct4 1 7 3 5 = true ∧ quad 1 7 3 5 = 0 := by decide
theorem diameter7_patterns : (quadruples 7).filter (fun (x,y,z,w) => passes x y z w) =
  [(1,7,3,5),(2,6,4,7),(3,1,5,7),(4,2,7,6),(5,3,7,1),(6,7,2,4),(7,4,6,2),(7,5,1,3)] := by decide

-- Exact octagon contact products in the Gaussian field, with s=sqrt(2).
-- For j=0,2 the product is scaled by 4, for j=1,3 by 8.
theorem gaussian_octagon {R : Type} [CommRing R] (s : R) :
  (1+s)*0-2*(-2)=4 ∧
  (2+3*s)*1-(s-2)*3=8 ∧
  2*2-(-1-s)*0=4 ∧
  (s-2)*(-3)-(-2-3*s)*1=8 := by grind

-- Exact dodecagon contact products in Q(sqrt(-3)), with s=sqrt(3).
-- The contacts are scaled by 4, the four mixed normals by 2.
theorem eisenstein_dodecagon {R : Type} [CommRing R] (s : R) (hs : s*s=3) :
  1*4-2*s*0=4 ∧
  (s+2)*1-(2*s-1)*s*(-1)=8 ∧
  (1+2*s)*2-(2-s)*s*2=8 ∧
  2*2-(-1)*s*0=4 ∧
  (-1+2*s)*(-2)-(-2-s)*s*2=8 ∧
  (2-s)*1-(-2*s-1)*s*1=8 := by grind

def opposite (p : Int × Int) := (-p.1,-p.2)
def oppositeList (ps : List (Int × Int)) := ps ++ ps.map opposite

theorem gaussian_octagon_distinct :
    (oppositeList [(0,-2),(1,3),(2,0),(-3,1)]).Nodup := by decide

theorem eisenstein_dodecagon_distinct :
    (oppositeList [(4,0),(1,-1),(2,2),(2,0),(-2,2),(1,1)]).Nodup := by decide

#print axioms pentagon_det
#print axioms quad_expansion
#print axioms cramer_cross
#print axioms first_two_det
#print axioms witness5
#print axioms diameter6
#print axioms diameter7_witness
#print axioms diameter7_patterns
#print axioms gaussian_octagon
#print axioms eisenstein_dodecagon
#print axioms gaussian_octagon_distinct
#print axioms eisenstein_dodecagon_distinct
end Distinct87
