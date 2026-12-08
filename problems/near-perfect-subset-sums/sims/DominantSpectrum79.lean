import Std

namespace DominantSpectrum79
open Lean.Grind

-- Algebraic identities used in characteristic different from 2.
-- The cancellation and finite-field Frobenius arguments are separate analytic steps.
theorem inverse_sum_identity {R : Type} [CommRing R] (x y : R) :
    (x+y) - 2*x*y = x*(1-2*y)+y := by grind

theorem reciprocal_elimination {R : Type} [CommRing R] (x y u v : R)
    (hxy : x+y=2) (hxu : x*u=1) (hyv : y*v=1) (huv : u+v=2) :
    2*x*y=2 := by grind

theorem reciprocal_square {R : Type} [CommRing R] (x y : R)
    (hxy : x+y=2) (hprod : x*y=1) : (x-1)*(x-1)=0 := by grind

theorem negated_odd {R : Type} [CommRing R] (x y : R)
    (h : x+y=2) (h' : -x-y=2) : (4:R)=0 := by grind

theorem negated_even {R : Type} [CommRing R] (x y : R)
    (h : x+y=2) (h' : -x+y=2) : 2*x=0 := by grind

theorem negative_inverse_even {R : Type} [CommRing R] (x y u v : R)
    (h : x+y=2) (hxu : x*u=1) (hyv : y*v=1) (h' : -u+v=2) :
    2*(x*x-x-1)=0 := by grind

theorem negative_inverse_odd {R : Type} [CommRing R] (x y u v : R)
    (h : x+y=2) (hxu : x*u=1) (hyv : y*v=1) (h' : -u-v=2) :
    2*(x*y+1)=0 := by grind

#print axioms reciprocal_elimination
#print axioms reciprocal_square
#print axioms negated_odd
#print axioms negated_even
#print axioms negative_inverse_even
#print axioms negative_inverse_odd

end DominantSpectrum79
