import Std
namespace FiniteRenewal33

-- Isolate the total renewal weight from a coefficient after the finite
-- boundary polynomial is gone. E and cross are the likelihood errors.
theorem coefficient_isolate (F psum tail rhs E cross : Rat)
    (hf : F = psum + tail)
    (hc : 1 + E - psum - cross = rhs) :
    1-F = rhs-E+cross-tail := by grind

-- Hellinger decomposition of a difference of probability masses.
theorem hellinger_split (a b : Rat) :
    a*a-b*b = (a-b)*(a-b)+2*b*(a-b) := by grind

-- Sum-of-two-square bound in the polynomial derivative certificate.
theorem square_certificate_identity (x y : Rat) :
    2*(x*x+y*y)-(x+y)*(x+y) = (x-y)*(x-y) := by grind

-- Products of two polynomials supported through K vanish at N > 2K.
theorem beyond_support (i j K N : Nat) (hi : i <= K) (hj : j <= K)
    (hN : 2*K < N) : i+j ≠ N := by omega

-- Finite-degree coefficient comparison, with the direct sum isolated.
theorem exact_after_boundary (Z cross F E : Rat)
    (hZ : Z=1+E) (h : Z=F+cross) : 1-F=cross-E := by grind

#print axioms coefficient_isolate
#print axioms hellinger_split
#print axioms square_certificate_identity
#print axioms beyond_support
#print axioms exact_after_boundary
end FiniteRenewal33
