import Std.Tactic

/-! Arithmetic in the pairwise-coprime additive Jacobian lemma.
    Geometry, polynomial divisibility, and summing prime degrees are separate
    analytic steps in additive-jacobian-agent76.md. -/
namespace DaoAdditiveJacobian76

theorem cancelled_A (a k sigma extra : Int)
    (ha : 1 <= a) (hk : 3*a <= k) (hs : sigma <= 2)
    (he : 0 <= extra) :
    k <= 2*extra - 4*a + 3*k - sigma := by omega

theorem one_positive_A (a ell k j : Int)
    (ha : 1 <= a) (hl : 0 <= ell) (_hk : 0 <= k)
    (hj : 3*a+ell-k-1 <= j) :
    k <= 2*j-4*a+3*k := by omega

theorem one_positive_A_slack (a ell k j : Int)
    (hj : 3*a+ell-k-1 <= j) :
    k+2*(a+ell-1) <= 2*j-4*a+3*k := by omega

theorem two_positive_A (a ell k sigma extra : Int)
    (ha : 1 <= a) (hl : 0 <= ell) (_hk : 0 <= k)
    (hs : sigma <= 1) (he : 3*a+ell-k <= extra) :
    k+1 <= 2*extra-4*a+3*k-sigma := by omega

theorem one_coefficient (ell j : Int)
    (hl : 1 <= ell) (hj : ell-1 <= j) :
    0 <= 2*j := by omega

theorem two_coefficients (u v sigma extra : Int)
    (hu : 1 <= u) (_hv : 1 <= v) (hs : sigma <= 1)
    (heu : u <= extra) (_hev : v <= extra) :
    1 <= 2*extra-sigma := by omega

theorem two_coefficient_radical_defect (u v sigma extra : Int)
    (hs : sigma <= 1) (heu : u <= extra) (hev : v <= extra) :
    u+v-1 <= 2*extra-sigma := by omega

theorem global_bound (n d g N j D sigmaExt sigmaNon H lambda : Int)
    (hN : N = n-g) (hj : j = 3*(N-1))
    (hD : 2*D = 3*N-sigmaExt-sigmaNon+H)
    (hLocal : 2*j >= 2*D+4*d-2*g+sigmaNon+lambda) :
    sigmaExt >= 4*d-3*n+6+g+H+lambda := by omega

theorem septic_bound (g H lambda sigmaExt : Int)
    (h : sigmaExt >= 4*28-3*25+6+g+H+lambda) :
    sigmaExt >= 43+g+H+lambda := by omega

theorem pair_min_bound (b c d : Int) (hbd : b <= d) :
    2*b+c <= b+c+d := by omega

theorem contracted_impossible (c common total : Int)
    (hc : 0 < c) (hcommon : 3*common >= 6*17*c)
    (htotal : total = 28*c) (hle : common <= total) : False := by omega

theorem strict_derivative (n E c v : Int)
    (hc : 0 < c) (hstrict : n+3 > 2*E)
    (hlo : 3*v >= 2*(2*n-E)*c) (hhi : v <= (n-1)*c) : False := by
  have h1 : (n+3-2*E)*c > 0 := Int.mul_pos (by omega) hc
  simp only [Int.add_mul, Int.sub_mul, Int.mul_sub, Int.mul_assoc] at h1 hlo hhi
  omega

#print axioms cancelled_A
#print axioms one_positive_A
#print axioms one_positive_A_slack
#print axioms two_positive_A
#print axioms one_coefficient
#print axioms two_coefficients
#print axioms two_coefficient_radical_defect
#print axioms global_bound
#print axioms septic_bound
#print axioms pair_min_bound
#print axioms contracted_impossible
#print axioms strict_derivative
end DaoAdditiveJacobian76
