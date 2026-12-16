import Std

namespace ForestBalancedSeparator20

-- All quantities integral; P = r*d*M, A = (M-S)/2, K = P-A.
theorem half_order_band (M A P K : Nat)
    (ha : 0 < A) (ha2 : 2*A < M) (hp : 2*M <= P)
    (hk : K+A = P) :
    M < K ∧ P-M < K ∧ K < P ∧ 2*P < 3*K := by
  omega

theorem left_half_unique (A internalMass retainedMass actualMass : Nat)
    (hleft : internalMass <= A) (hret : retainedMass = 0)
    (hactual : actualMass = internalMass + retainedMass)
    (hsing : actualMass = A) : internalMass = A := by
  omega

theorem right_half_impossible (A R w internalMass retainedMass : Nat)
    (hgap : R+w < A) (hR : internalMass <= R) (hw : retainedMass <= w) :
    internalMass+retainedMass < A := by
  omega

theorem first_profile_gap (w R : Nat) (hw : w < 121)
    (hR : 2*R = 363+w) : R+w < 363 := by omega

theorem first_profile_balance (w R C : Nat)
    (hR : 2*R = 363+w) (hC : 2*C = 363-w) (hw : w < 121) :
    R+C = 363 ∧ R+w < 363 := by omega

theorem odd_ratio_not_six (v t : Nat)
    (hv : 3 <= v) (ho : v % 2 = 1) (hband : 3*v < 2*t)
    (hnot : t ≠ 2*v) : t ≠ 6 := by omega

theorem two_direct_leaves_each_force_four (a b : Nat)
    (ha : 2 <= a) (hb : 2 <= b) : 3 < a+b := by omega

-- The actual first-profile half order, lower order and witness exponent.
theorem first_profile_orders :
    1815+363 = 2*1089 ∧ 2*1815 = 3*1089+363 ∧
    Nat.gcd 1089 1815 = 363 ∧ 1815/363 = 5 ∧
    1089/363 = 3 ∧ 31 % 2 = 1 ∧ 1815 % 31 ≠ 0 ∧
    2^5 % 31 = 1 ∧ 2 % 31 ≠ 1 ∧ 31*1815 > 4*1089 := by decide

end ForestBalancedSeparator20

#print axioms ForestBalancedSeparator20.half_order_band
#print axioms ForestBalancedSeparator20.left_half_unique
#print axioms ForestBalancedSeparator20.right_half_impossible
#print axioms ForestBalancedSeparator20.first_profile_gap
#print axioms ForestBalancedSeparator20.first_profile_balance
#print axioms ForestBalancedSeparator20.odd_ratio_not_six
#print axioms ForestBalancedSeparator20.two_direct_leaves_each_force_four
#print axioms ForestBalancedSeparator20.first_profile_orders
