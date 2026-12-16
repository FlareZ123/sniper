import Std
namespace AngularSource22

theorem normDenominator (r u h : Rat) :
    let B := 4*r-1
    let C := 4*u-1
    let D := B*(u+r+2*h)-2*(r-u)
    let N2 := B^2*u+2*B*C*h+C^2*r
    N2-C*D = 2*(r-u)*(2*(r+u)-1) := by
  dsimp
  grind

theorem radialDifference (r u h : Rat) :
    let B := 4*r-1
    let C := 4*u-1
    let D := B*(u+r+2*h)-2*(r-u)
    D-2*(B*h+C*r) = B*(r-u) := by
  dsimp
  grind

theorem pairElimination (r u v g : Rat) :
    let B := 4*r-1
    let C := 4*u-1
    B^2*((r-u)^2*v+(v-r)^2*u-2*(r-u)*(v-r)*g)
      -r*((v-r)*C-B*(r-u))^2 =
      (r-u)*(r-v)*(2*B^2*g+u+v-16*r*u*v-4*r*(2*r-1)^2) := by
  dsimp
  grind

theorem anchorDenominator (r u v : Rat) :
    (v-r)*(4*u-1)-(4*r-1)*(r-u) = 4*u*v-u-v+2*r-4*r^2 := by grind

theorem anchorExceptional (r u b : Rat) (h : b*u=r)
    (h2 : b*(4*u-1)=4*r-1) : b=1 ∧ u=r := by grind

theorem sphereRadius (r u : Rat) :
    (4*r-1)^4*u-(4*r*(2*r-1)^2-u)*(16*r*u-1) =
      4*r*(2*(r+u)-1)^2 := by grind

theorem liftedDeterminant (r : Rat) :
    64*r^2*(2*r-1)^2-1 = (4*r-1)^2*((4*r-1)^2-2) := by grind

theorem radialTwoToOne (r u a : Rat) :
    16*r*u*a^2-1-a*(16*r*u-1) = (a-1)*(16*r*u*a+1) := by grind

theorem specialConstants (g : Rat) (h : g^2+2*g=1) :
    let r := (g+2)/4
    let k := g/4
    16*r*k=1 ∧ r-k=1/2 ∧ (4*r-1)^2=2 ∧
      (4*r-1+2)*k=(4*r-1)/4 ∧
      (4*r-1-2)*r=-(4*r-1)/4 := by
  dsimp
  grind

theorem wNorm (g t c : Rat) (hg : g^2+2*g=1) :
    g^2*(1-t^2)+(g-t)^2+2*g*(g-t)*c =
      2*g*((g-t)*(1+c)+t^2) := by grind

theorem specialSpatial (g t c : Rat) :
    (g-t)*(1+c)+t^2+(t-c)*(g-t)=g+(g-1)*t := by grind

theorem specialTime (g t c : Rat) :
    (g-t)*(1+c)+t^2+(t-c)*(1-(g+1)*t) =
      g+(g-1)*c+g*t*c-g*t^2 := by grind

theorem specialOrthogonal (g t c : Rat) :
    g*(t-c)*(1-t^2)+(g+(g-1)*t)*c -
      t*(g+(g-1)*c+g*t*c-g*t^2)=0 := by grind

theorem nullChord (A d u v u2 v2 p : Rat) :
    (v^2+A*(u^2-d^2))+(v2^2+A*(u2^2-d^2))-2*p
      -A*(u-u2)^2-(v-v2)^2 =
      2*(v*v2+A*(u*u2-d^2)-p) := by grind

theorem pencilDet (A d e h l : Rat)
    (h1 : e^2+A*d^2=d^2) (h2 : e^2+h^2=1/4) :
    (1+l)*(-e^2-l*A*d^2)-h^2 = -(1/4+l*d^2+l^2*A*d^2) := by grind

#print axioms normDenominator
#print axioms radialDifference
#print axioms pairElimination
#print axioms anchorDenominator
#print axioms anchorExceptional
#print axioms sphereRadius
#print axioms liftedDeterminant
#print axioms radialTwoToOne
#print axioms specialConstants
#print axioms wNorm
#print axioms specialSpatial
#print axioms specialTime
#print axioms specialOrthogonal
#print axioms nullChord
#print axioms pencilDet
end AngularSource22
