import Lean

/-
Angles are measured in degrees. This file formalizes only the integer-linear
consequences of the pentagon angle sum and the strict >108 degree peak bound;
it does not formalize the geometric identification of the external intersections.
-/

theorem pentagon_complementary_apex_sum
    (a0 a w b b0 : Int)
    (hsum : a0 + a + w + b + b0 = 540) :
    (a0 + a - 180) + (b0 + b - 180) = 180 - w := by
  omega

theorem pentagon_far_corner_sum_lt_144
    (a0 a w b b0 : Int)
    (hsum : a0 + a + w + b + b0 = 540)
    (hpeak : a0 + b0 - 180 > 108)
    (hw : w > 108) :
    a + b < 144 := by
  omega

theorem left_complementary_apex_acute
    (a0 a : Int)
    (ha0 : a0 < 180)
    (ha : a < 90) :
    a0 + a - 180 < 90 := by
  omega

theorem right_complementary_apex_acute
    (b0 b : Int)
    (hb0 : b0 < 180)
    (hb : b < 90) :
    b0 + b - 180 < 90 := by
  omega

theorem at_least_one_complementary_intersection_positive
    (a0 a w b b0 : Int)
    (hsum : a0 + a + w + b + b0 = 540)
    (hw : w < 180) :
    0 < a0 + a - 180 ∨ 0 < b0 + b - 180 := by
  omega

theorem both_complementary_apices_below_72
    (a0 a w b b0 : Int)
    (hsum : a0 + a + w + b + b0 = 540)
    (hw : w > 108)
    (hright : b0 + b - 180 > 0) :
    a0 + a - 180 < 72 := by
  omega

theorem both_complementary_apices_below_72_right
    (a0 a w b b0 : Int)
    (hsum : a0 + a + w + b + b0 = 540)
    (hw : w > 108)
    (hleft : a0 + a - 180 > 0) :
    b0 + b - 180 < 72 := by
  omega
