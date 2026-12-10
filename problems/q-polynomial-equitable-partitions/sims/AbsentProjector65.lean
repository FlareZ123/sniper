import Std

set_option warningAsError true

namespace AbsentProjector65

-- Algebraic heart: a trace-one idempotent has trace-one square.
theorem projector_trace (a b c d : Int)
    (htr : a + d = 1)
    (h11 : a*a + b*c = a)
    (h22 : c*b + d*d = d) :
    (a*a + b*c) + (c*b + d*d) = 1 := by
  omega

-- Summing the two row equations tests the all-ones vector.
theorem row_sum (r t e x y : Int)
    (h1 : r*x + t*y = e*x)
    (h2 : t*x + r*y = e*y) :
    (r+t-e)*(x+y) = 0 := by
  grind

-- Congruence variant valid over any modulus: no field cancellation needed
-- once the sum of the coordinates is 1 modulo the modulus.
theorem unit_sum_divides (p k e x y z u : Int)
    (hunit : x+y = 1+p*z)
    (hrow : (k-e)*(x+y) = p*u) :
    p ∣ k-e := by
  refine ⟨u - (k-e)*z, ?_⟩
  grind

-- Integer contrast and denominator gate.
theorem axis_contrast (n p C Q a c : Int)
    (_hp : 1 < p) (hC : 0 < C) (hQ : 0 < Q)
    (hn : n = C*Q)
    (hd : a-c = C)
    (hbound : (p-1)*(a-c) <= n-p) : p <= Q := by
  by_cases hnq : p <= Q
  · exact hnq
  · have h : Q <= p-1 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left h (show 0 <= C by omega)
    rw [hd, hn, Int.mul_comm (p-1) C] at hbound
    omega

-- An eigenvector with nonzero reduced coordinate sum selects the principal
-- eigenvalue rather than the contrast, even at p=3.
theorem two_axis_eigenvalue (r t e x y z u v p : Int)
    (hs : x+y = 1+p*z)
    (hr1 : r*x+t*y-e*x=p*u)
    (hr2 : t*x+r*y-e*y=p*v) : p ∣ r+t-e := by
  apply unit_sum_divides p (r+t) e x y z (u+v) hs
  grind

#print axioms projector_trace
#print axioms row_sum
#print axioms unit_sum_divides
#print axioms axis_contrast
#print axioms two_axis_eigenvalue

end AbsentProjector65
