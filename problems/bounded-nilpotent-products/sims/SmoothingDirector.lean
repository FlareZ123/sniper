import Std

namespace SmoothingDirector

-- Pair moment recurrence, over an arbitrary commutative ring.
theorem pair_moments {R : Type} [Lean.Grind.CommRing R]
    (a b c d : R) (h : c*a*a+d*b*b=0) :
    (a+b)*(c*a+d*b) = a*b*(c+d) ∧
    c*a*a*a+d*b*b*b = -(a*b)*(c*a+d*b) := by
  constructor <;> grind

-- Numerators for c and d with common denominator a*b*(b-a).
theorem pair_weight_numerators {R : Type} [Lean.Grind.CommRing R]
    (a b l : R) :
    let C := l*b*b
    let D := -(l*a*a)
    let E := a*b*(b-a)
    C*a+D*b = l*E ∧ C*a*a+D*b*b=0 ∧
    (C+D)*a*b = l*(a+b)*E ∧
    C*a*a*a+D*b*b*b = -(a*b)*l*E := by
  dsimp
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

-- The squarefree Jacobian block after eliminating the 16 repeated monomials.
theorem jacobian_block {R : Type} [Lean.Grind.CommRing R]
    (w x y z : R)
    (h1 : w+y+z=0) (h2 : w+x+z=0)
    (h3 : w+x+y=0) (h4 : w+x+y+z=0) :
    w=0 ∧ x=0 ∧ y=0 ∧ z=0 := by
  grind

-- Numerator of the idempotent splitting off the extra ray point.
theorem ray_idempotent {R : Type} [Lean.Grind.CommRing R]
    (t z s l : R) (hz : z*z=t*z+l*s) (hs : z*s=0) (hss : s*s=0) :
    (t*z+l*s)*(t*z+l*s)=t*t*(t*z+l*s) := by
  grind

#print axioms pair_moments
#print axioms pair_weight_numerators
#print axioms jacobian_block
#print axioms ray_idempotent
end SmoothingDirector
