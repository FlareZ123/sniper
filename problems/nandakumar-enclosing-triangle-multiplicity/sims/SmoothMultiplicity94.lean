import Std.Tactic

/-! Algebraic checks for the smooth support-function multiplicity construction.
The real analytic ODE, support realization, uniform convexity, and compactness
arguments are proved in the accompanying manuscript, not formalized here. -/
namespace SmoothMultiplicity94
open Lean.Grind
variable {F : Type} [Field F]

-- Cubic signature of the three transformed equilateral side directions,
-- after clearing the factors of 2. Here z is sqrt(3) times y.
theorem cubicSignature (x y z : F) (hz : z*z = 3*y*y) :
    (2*x)^3+(-x+z)^3+(-x-z)^3=6*(x^3-3*x*y*y) := by grind

-- The three ODE equations imply that the chain-rule perimeter derivative
-- vanishes, with no restriction on the chosen angular velocities.
theorem stationaryChain (w0 w1 w2 d0 d1 d2 H0 H1 H2
    v0 v1 v2 J0 J1 J2 : F)
    (h0 : w0*J0=v0*(d0*(H0+H1)-d2*(H2+H0)))
    (h1 : w1*J1=v1*(d1*(H1+H2)-d0*(H0+H1)))
    (h2 : w2*J2=v2*(d2*(H2+H0)-d1*(H1+H2))) :
    w0*J0+w1*J1+w2*J2+d0*(H0+H1)*(v1-v0)+
      d1*(H1+H2)*(v2-v1)+d2*(H2+H0)*(v0-v2)=0 := by grind

-- Fixed first angle: the quadratic form for the disk is a positive
-- weighted sum of three gap-difference squares.
theorem hessianIdentity (a b c x y : F) :
    (a+b)*x*x-2*b*x*y+(b+c)*y*y = a*x*x+b*(y-x)*(y-x)+c*y*y := by grind

theorem hessianLower (a b c ell x y : Rat)
    (ha : ell<=a) (hb : 0<=b) (hc : ell<=c) :
    ell*(x*x+y*y) <= a*x*x+b*(y-x)*(y-x)+c*y*y := by
  have hx : 0<=x*x := by
    by_cases h : 0<=x
    · exact Rat.mul_nonneg h h
    · have h' : 0<= -x := by grind
      have hp := Rat.mul_nonneg h' h'
      grind
  have hy : 0<=y*y := by
    by_cases h : 0<=y
    · exact Rat.mul_nonneg h h
    · have h' : 0<= -y := by grind
      have hp := Rat.mul_nonneg h' h'
      grind
  have hz : 0<=(y-x)*(y-x) := by
    by_cases h : 0<=y-x
    · exact Rat.mul_nonneg h h
    · have h' : 0<= -(y-x) := by grind
      have hp := Rat.mul_nonneg h' h'
      grind
  have h1 := Rat.mul_nonneg (show 0<=a-ell by grind) hx
  have h2 := Rat.mul_nonneg hb hz
  have h3 := Rat.mul_nonneg (show 0<=c-ell by grind) hy
  grind

-- Linear convex interpolation raises the local support strictly away
-- from the prescribed zero set.
theorem liftSupport (H C q : F) : (1-q)*H+q*C-H=q*(C-H) := by grind
theorem liftStrict (H C q : Rat) (hH : H<C) (hq : 0<q) :
    H < (1-q)*H+q*C := by
  have h := Rat.mul_pos hq (show 0<C-H by grind)
  grind

-- The angular perturbation has three gaps with fixed sum, and its
-- second gap is strictly smaller than both the others.
theorem gaps (b e a t : Rat) (he : 0<e) (ht : 0<2*a+t) :
    (b+e*(2*a+t))+(b-e*(2*a+t))+b=3*b ∧
    b-e*(2*a+t)<b ∧ b<b+e*(2*a+t) := by
  have h := Rat.mul_pos he ht
  grind

#print axioms cubicSignature
#print axioms stationaryChain
#print axioms hessianIdentity
#print axioms hessianLower
#print axioms liftSupport
#print axioms liftStrict
#print axioms gaps
end SmoothMultiplicity94
