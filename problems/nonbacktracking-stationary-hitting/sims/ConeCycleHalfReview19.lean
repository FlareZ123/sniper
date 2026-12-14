import Std.Tactic

-- Integer polynomial after clearing d,e,s denominators, with cap parameter c.
def qpoly19 (c h m K : Int) : Int :=
  (2*K*K-202500*c*m)*h^4 +
  (-3*K*K-360*K*m+1316250*c*m)*h^3 +
  (-6*K*K+450*K*m+16200*m*m-2835000*c*m)*h^2 +
  (5*K*K-495*K*m-16200*m*m+1721250*c*m)*h +
  6*K*K+945*K*m+68850*m*m+1012500*c*m

theorem cap_quartic_identity19 (c h m K : Int) :
  let den := 450*m
  let nd := (h-2)*(K*(h+1)-90*m)
  let dN := (2*h-3)*nd
  let eN := (h+1)*nd
  let sN := 2*dN-2*(h-2)*den
  let P := (h-2)*(h+1)*(h*h-4*h+5)*(2*h*h-5*h-2)
  m*(sN*eN-sN*den-eN*den)-c*P*den^2 =
    2*m*(h-2)*(h+1)*qpoly19 c h m K := by
  simp [qpoly19]
  grind

-- Quotient bounds: P < 2h^6 and J > (4/225)h^6 imply m < 225.
-- The analytic derivation supplies mJ=2P; this lemma checks the final inference.
theorem cap_quotient_lt225 (m J P H : Int)
    (hm : 0 < m) (hH : 0 < H) (hJ : 0 < J)
    (he : m*J = 2*P) (hp : P < 2*H) (hj : 4*H < 225*J) :
    m < 225 := by
  by_cases hn : m < 225
  · exact hn
  · have h225 : 225 ≤ m := by omega
    have hh : 225*J ≤ m*J := Int.mul_le_mul_of_nonneg_right h225 (by omega)
    omega

-- The congruence bridge to the bounded quartic parameter.
theorem divisor_bridge19 (h g m n r : Int)
    (hr : 3*m*n = (h-2)*r) :
    3*m*(2*(2*h-3)*n - 2*g*(h-2)) =
      2*(h-2)*((2*h-3)*r-3*g*m) := by
  grind

-- Scaled version used for checking the exact residue at h+1.
theorem congruence_bridge19 (h m g r : Int) :
    2*(h-2)*((2*h-3)*r-3*m*g) - (30*r+18*m*g) =
      (h+1)*(4*h*r-18*r-6*m*g) := by
  grind

-- Polynomial difference identity used in the odd and exceptional 2-adic
-- resultant argument.
theorem raw_denominator_difference19 (s d e : Int) :
    (s*e-s-e)-(d*e-d-e) = (s-d)*(e-1) := by grind

#print axioms cap_quartic_identity19
#print axioms cap_quotient_lt225
#print axioms divisor_bridge19
#print axioms congruence_bridge19
#print axioms raw_denominator_difference19
