import Lean
open Lean

theorem ten_set_aggregate_lift (a k : Int) (hk : 0 <= k)
    (h : 3*a = 40 + 10*k) : 20 <= a := by omega

theorem ten_set_multiple_of_30 (s : Int) (k q : Int)
    (hk : 0 <= k) (hs : s = 40 + 10*k) (hq : s = 3*q) :
    60 <= s := by omega

theorem ten_set_average_identity : 20 * 6 = 120 := by omega

theorem ten_point_bound_constant : 6 * 3290 = 19740 := by omega

theorem ten_point_asymptotic_constant :
    3 * 13274 * 19740 = 8 * 6637 * 14805 := by omega

theorem ten_point_increment_numerator :
    13274 * 8883 - 7964 * 14805 = 5922 := by omega

theorem ten_point_increment_denominator :
    5922 * 44415 = 2 * 14805 * 8883 := by omega

#print axioms ten_set_aggregate_lift
#print axioms ten_set_multiple_of_30
#print axioms ten_set_average_identity
#print axioms ten_point_bound_constant
#print axioms ten_point_asymptotic_constant
#print axioms ten_point_increment_numerator
#print axioms ten_point_increment_denominator
