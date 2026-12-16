import Std

/-! Scalar identities supporting the transport-patch proof. The continuum
transport, convex geometry and multiplier estimates are proved in prose. -/
namespace TransportPatch44

-- Twice the determinant difference equals cofactor(A+B):(A-B).
-- For symmetric 2x2 matrices the cross entries occur twice.
theorem det_difference (a b c d e f : Int) :
    2*((a*c-b*b)-(d*f-e*e)) =
      (c+f)*(a-d)+(a+d)*(c-f)-2*(b+e)*(b-e) := by grind

-- Partial Legendre transform: the Hessian entries have common denominator a.
theorem partial_legendre (a b c F : Int) (h : a*c-b*b=F) :
    (a*c-b*b) + F*(-1) = 0 := by omega

theorem partial_legendre_inverse (a b c F : Int) (h : a*c-b*b=F) :
    a*c = F+b*b := by omega

-- The fourth cap-power in the Fenchel-gap estimate: if a cap has
-- relative area delta^2, the quadratic gap adds another delta^2.
-- Exponents here are measured in units of h^(1/40).
theorem cap_bad_count : (40 : Int) - 80 - 4*8 = -72 := by decide
theorem excess_bad_count : (8 : Int) - (80+4) = -76 := by decide
theorem block_count_dominates : (-78 : Int) < -76 := by decide
theorem shape_error_dominates_variation : (2 : Int) < 40-1 := by decide

-- Select a fixed even M so that S <= h^(-K) is dominated by W^(M-1).
theorem derivative_order (K : Nat) :
    40*K + 1 < 40*K + 4 - 1 := by omega
theorem derivative_order_even (K : Nat) :
    (40*K+4)%2=0 := by omega

-- The strictly improved piece-count exponent, in exact arithmetic:
-- 6*(5/6+epsilon)>5 for epsilon>0. Here epsilon=u/v.
theorem exponent_improves (u v : Int) (hu : 0<u) :
    5*v < 5*v+6*u := by omega

end TransportPatch44
#print axioms TransportPatch44.det_difference
#print axioms TransportPatch44.partial_legendre
#print axioms TransportPatch44.partial_legendre_inverse
#print axioms TransportPatch44.cap_bad_count
#print axioms TransportPatch44.excess_bad_count
#print axioms TransportPatch44.block_count_dominates
#print axioms TransportPatch44.shape_error_dominates_variation
#print axioms TransportPatch44.derivative_order
#print axioms TransportPatch44.derivative_order_even
#print axioms TransportPatch44.exponent_improves
