import Std

namespace ExceptionReciprocal88

theorem upper_bound (e k q : Int) (hq : 2*q = 4*e-3*k-1)
    (h : e ≤ 3*q+1) : 9*k ≤ 10*e-1 := by omega

theorem q_nonneg (e k q : Int) (hq : 2*q = 4*e-3*k-1)
    (h : 3*k ≤ 4*e-1) : 0 ≤ q := by omega

theorem q_bound (e k q : Int) (hq : 2*q = 4*e-3*k-1)
    (h : 9*k ≤ 10*e-1) : e ≤ 3*q+1 := by omega

theorem reciprocal_multiplier (e q p : Int) (he : 0 < e)
    (hq : 0 ≤ q) (hqe : q < e) (hp : p=9*e+5) :
    0 < 5*(e+1)-4*q ∧ 5*(e+1)-4*q < p := by omega

theorem all_reciprocal_multipliers (e n p : Int) (he : 0 < e)
    (hen : e % 2 = 0) (hn : 0 ≤ n) (hn2 : n ≤ 2*e)
    (hp : p=9*e+5) :
    -p < 5*(e+1)-4*n ∧ 5*(e+1)-4*n < p ∧ 5*(e+1)-4*n ≠ 0 := by omega

theorem gap_length (e k q s : Int) (hq : 2*q=4*e-3*k-1)
    (hs : 2*s=6*e+3-3*k) : s-e-1=q+1 := by omega

theorem at_most_two (e a b c : Int)
    (ha : e+2 ≤ 3*a) (hb : e+2 ≤ 3*b) (hc : e+2 ≤ 3*c) :
    e < a+b+c := by omega

theorem leading_step (n : Int) : 18*(n-2)+18*(n+1)=18*(2*n-1) := by omega

#print axioms upper_bound
#print axioms q_nonneg
#print axioms q_bound
#print axioms reciprocal_multiplier
#print axioms all_reciprocal_multipliers
#print axioms gap_length
#print axioms at_most_two
#print axioms leading_step
end ExceptionReciprocal88
