import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RankTwoCompleteUniform41
variable {R : Type} [CommRing R]

def det3 (a b c d e f g h i : R) : R := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

-- Four vectors normalized to (1,0),(0,1),(a,b),(c,d).
-- Columns are the three pair-product sums or differences, in Sym^2.
def pairDet (a b c d s : R) : R :=
  det3 (s*a*c) a c (1+s*(a*d+b*c)) (b+s*c) (d+s*a) (s*b*d) (s*d) (s*b)

theorem pairDetPlus (a b c d : R) :
  pairDet a b c d 1 = a*b*(c*c+d*d-1)-c*d*(a*a+b*b-1) := by
  unfold pairDet det3; grind

theorem pairDetMinus (a b c d : R) : pairDet a b c d (-1)= -(pairDet a b c d 1) := by
  unfold pairDet det3; grind

-- The rank-two conic case x_i*y_i=constant: both complementary
-- cubic sum and difference have proportional pure coefficients.
theorem conicPlus (t u a v w : R) (h1 : t*u=a) (h2 : t*v=1) (h3 : u*w=1) :
  a*(v+w)=t+u := by
  calc
    a*(v+w)=(t*u)*(v+w) := by rw [h1]
    _=u*(t*v)+t*(u*w) := by grind
    _=t+u := by rw [h2,h3]; grind

theorem conicMinus (t u a v w : R) (h1 : t*u=a) (h2 : t*v=1) (h3 : u*w=1) :
  a*(v-w)= -(t-u) := by
  calc
    a*(v-w)=(t*u)*(v-w) := by rw [h1]
    _=u*(t*v)-t*(u*w) := by grind
    _= -(t-u) := by rw [h2,h3]; grind

-- Squarefree triangle ratios U,V,W with U*V*W=1.
theorem mixedRatio (u v w winv : R) (h : u*v*w=1) (hi : w*winv=1) :
  1-u*u*v=(w-u)*winv := by
  have hz : (u*v*w)*winv=u*v*(w*winv) := by grind
  rw [h,hi] at hz
  grind

-- Central difference of a diagonal quartic plus a polynomial invariant
-- along (1,1). The coefficient g is the mixed quadratic term.
theorem centralDiagonal (a b c d e x y : R) :
  a*((x+1)^4-(x-1)^4)+b*((y+1)^4-(y-1)^4)
   +c*((x+1)^2-(x-1)^2)+d*((x+1)*(y+1)-(x-1)*(y-1))
   +e*((y+1)^2-(y-1)^2)
   =8*a*(x^3+x)+8*b*(y^3+y)+4*c*x+2*d*(x+y)+4*e*y := by grind

theorem centeredCubeReduction (a b c d e x y : R) (hx : x^3=4*x) (hy : y^3=4*y) :
  8*a*(x^3+x)+8*b*(y^3+y)+4*c*x+2*d*(x+y)+4*e*y
   =(40*a+4*c+2*d)*x+(40*b+4*e+2*d)*y := by rw [hx,hy]; grind

-- A pure shifted factor vanishes at x=+/-1 and +/-3.
theorem shiftedFactor (x : R) (h : x=1 ∨ x= -1 ∨ x=3 ∨ x= -3) :
  (x*x-1)*(x*x-9)=0 := by rcases h with h|h|h|h <;> rw [h] <;> grind

-- Final root-form witness after the elementary coefficient eliminations.
theorem rootQuarticWitness (b : R) : b*(4:R)*((3:R)^2-1)*(2*(3:R)-3*(4:R))= -192*b := by grind

#print axioms pairDetPlus
#print axioms pairDetMinus
#print axioms conicPlus
#print axioms conicMinus
#print axioms mixedRatio
#print axioms centralDiagonal
#print axioms centeredCubeReduction
#print axioms shiftedFactor
#print axioms rootQuarticWitness
end RankTwoCompleteUniform41
