import Std
namespace Fisk84AllShift

-- The literal complex numerator, written as real and imaginary parts,
-- after conjugating all three factors of x/((x+iu)(x+i)(vx+i)).
theorem realNumerator (x u v : Rat) :
  x*((x*x-u)*(v*x)-(u+1)*x) =
  x^2*(v*x^2-(1+u+u*v)) := by grind

theorem imagNumerator (x u v : Rat) :
  x*(-(x*x-u)-(u+1)*v*x*x) =
  x*(u-(1+v+u*v)*x^2) := by grind

-- Numerator of derivative in w=x^2 of w(vw-A)/D(w).
theorem variationDerivative (w u v A : Rat) :
  (2*v*w-A)*((w+u^2)*(w+1)*(v^2*w+1)) -
  w*(v*w-A)*((w+1)*(v^2*w+1)+(w+u^2)*(v^2*w+1)+v^2*(w+u^2)*(w+1)) =
  -A*u^2+2*u^2*v*w+
    (A*u^2*v^2+A*v^2+A+u^2*v^3+u^2*v+v)*w^2+
    2*A*v^2*w^3-v^3*w^4 := by grind

-- Cleared arithmetic in the relative continuum lower bound.
theorem continuumMixIdentity (I Iw M0 w : Rat) :
  I*(Iw+w*(M0-I))-Iw*M0 = (I-M0)*(Iw-w*I) := by
  grind

-- Positive tail majorants after clearing denominators.
theorem tailSquare (v x : Rat) :
  1+v^2*x^2-2*v*x=(v*x-1)^2 := by grind

theorem exactMargins :
  (2 : Nat)*11*22*7 < 8*7*64 ∧
  (10 : Nat) < 4*3 ∧
  (100 : Nat)*50*2 < 8*157*27 := by decide

#print axioms realNumerator
#print axioms imagNumerator
#print axioms variationDerivative
#print axioms continuumMixIdentity
#print axioms tailSquare
#print axioms exactMargins
end Fisk84AllShift
