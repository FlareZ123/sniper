import Std

namespace WidthEightEven138

-- All variables may be multiplied by a common denominator; this is the
-- cleared identity underlying the exact rational square-cofactor ratios.
theorem ratio_expansion (x z mu lam B sm dx dz : Int)
    (hx : dx = mu*x^2 - lam*x^3 + B - 2*sm*x)
    (hz : dz = mu*z^2 - lam*z^3 + B - 2*sm*z) :
    z^2*dx = 2*sm*x*z*(x-z) + lam*x^2*z^2*(z-x) + dz*x^2 + B*(z^2-x^2) := by
  grind

theorem generalized_resultant (r d z m U B D s t w : Int) (hs : s*s = 1) :
    d*d*(r+d)*(U*B*(s-m*z)^2-w*U*D) -
      (r+z)*B*(U*(s-m*d)-t)*z*(2*s*d-(s+m*d)*z) =
    U*B*(d-z)*(d*d*z*z*m*m-2*s*d*d*z*m+d*d+d*z-z*z+r*(d-z)) +
      t*B*(r+z)*z*(2*s*d-(s+m*d)*z)-w*U*D*d*d*(r+d) := by
  grind

theorem gap_h_no_short (L E M a b c : Int)
    (ha : -E <= a) (hc : -E <= c) (hb : b <= M)
    (hM : M+2*E < 2*L) : a-b+c ≠ -2*L := by omega

theorem double_gap_short_plus (h L K C A B S : Int)
    (ha : h+2*L-4*K-C <= A) (hb : B <= 2*h+4*K)
    (bal : B = A+2*h-S) : h+2*L-8*K-C <= S := by omega

theorem twice_le_pow (v : Nat) : 2*v <= 2^v := by
  induction v with
  | zero => decide
  | succ v ih =>
    rw [Nat.pow_succ]
    cases v with
    | zero => decide
    | succ w => omega

theorem valuation_descent (k v vz : Nat) (hv : 2^v <= k) (hz : 2 <= vz) :
    2*(1+v) ≠ k+2*vz := by
  have h := twice_le_pow v
  omega

theorem double_gap_short_minus (h L K C A B S : Int)
    (ha : h+2*L-4*K-C <= A) (hb : 6*L-12*K <= B)
    (bal : A+B = 2*h+S) : 8*L-16*K-C <= h+S := by omega

theorem single_gap_short_plus (h W L K C A B S : Int)
    (ha : h+2*L-4*K-C <= A) (hb : B <= W)
    (bal : B = A+S-h) : S <= W-2*L+4*K+C := by omega

#print axioms ratio_expansion
#print axioms generalized_resultant
#print axioms gap_h_no_short
#print axioms double_gap_short_plus
#print axioms twice_le_pow
#print axioms valuation_descent
#print axioms double_gap_short_minus
#print axioms single_gap_short_plus

end WidthEightEven138
