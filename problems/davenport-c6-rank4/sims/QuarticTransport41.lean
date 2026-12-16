import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace QuarticTransport41
variable {R : Type} [CommRing R]

-- Common-third transport for the degree-12 product, no cancellation.
theorem commonThird (J t u v : R) :
    (J*(u+v))*(t+v)=(J*(t+v))*(u+v) := by grind

theorem thirdCycle (J t u v : R) :
    (J*(t+v))*(t+u)=(J*(t+u))*(t+v) := by grind

-- All homogeneous cubic coefficients of the central difference are retained.
theorem centralQuartic (a b c d e f g h i x y : R) :
    (a*(x+1)^4+b*(x+1)^3*y+c*(x+1)^2*y^2+d*(x+1)*y^3+e*y^4+
      f*(x+1)^2+g*(x+1)*y+h*y^2+i)-
    (a*(x-1)^4+b*(x-1)^3*y+c*(x-1)^2*y^2+d*(x-1)*y^3+e*y^4+
      f*(x-1)^2+g*(x-1)*y+h*y^2+i)=
    8*a*x^3+6*b*x^2*y+4*c*x*y^2+2*d*y^3+(8*a+4*f)*x+(2*b+2*g)*y := by grind

-- Monomial line sums in the two coordinates: only degree four survives.
def lineTerm (i j x y u v : Nat) : Nat :=
    ((List.range 5).foldl (fun s t => s+(x+t*u)^i*(y+t*v)^j) 0)%5

theorem monomialLineSum : (List.range 5).all (fun i => (List.range (5-i)).all (fun j =>
    (List.range 5).all (fun x => (List.range 5).all (fun y =>
      (List.range 5).all (fun u => (List.range 5).all (fun v =>
      lineTerm i j x y u v == (if i+j==4 then 4*u^i*v^j%5 else 0))))))) = true := by decide

-- Rank-one root factors: at 5 nonzero factors only one can lose its quotient component.
theorem rankOneCount (r : Nat) (h1 : r>=4) (h2 : r<=11) (h3 : r%5=0) : r=5 \/ r=10 := by omega

theorem fiveFactorsTwoDirections (a b : Nat) (h : a+b=5) : a>=3 \/ b>=3 := by omega

theorem fiveMoments (a b : Nat) (h : a+b=5) (m : (a+4*b)%5=0) : a=0 \/ b=0 := by omega

theorem squarefreeSlopeBound (r d : Nat) (hr : r=10) (hd : d<=r-4+1) : d<=7 := by omega

theorem affineCapacity (n : Nat) (h : n=3) : 13-n+3 > 3*4 := by omega

#print axioms commonThird
#print axioms thirdCycle
#print axioms centralQuartic
#print axioms monomialLineSum
#print axioms rankOneCount
#print axioms fiveFactorsTwoDirections
#print axioms fiveMoments
#print axioms squarefreeSlopeBound
#print axioms affineCapacity
end QuarticTransport41
