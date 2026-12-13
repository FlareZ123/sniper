import Std
import Lean

namespace Kovner27

theorem cap_identity (a b : Rat) (h : a+b ≠ 0) :
  (a+b)/2 - 2*a*b/(a+b) = (a-b)^2/(2*(a+b)) := by
  grind

theorem support_identity (a b : Rat) (h : (1+3*a)*b=1-a) :
    (1+3*a)*(1-a-b) = 3*a*(1-a) := by grind

theorem support_deficit_low (a b : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1/2)
    (hb : (1+3*a)*b=1-a) : 3*a/8 ≤ 1-a-b := by
  have h1 := support_identity a b hb
  have hp : 0 < 1+3*a := by grind
  have h2 : (1+3*a)*(3*a/8) ≤ 3*a*(1-a) := by
    have hs : 0 ≤ 7-11*a := by grind
    have h3 := Rat.mul_nonneg (show 0 ≤ 3*a/8 by grind) hs
    grind
  apply Rat.le_of_mul_le_mul_left (c := 1+3*a) _ hp
  grind

theorem support_deficit_high (a b : Rat) (ha : 1/2 ≤ a) (ha' : a ≤ 1)
    (hb : (1+3*a)*b=1-a) : 3*(1-a)/8 ≤ 1-a-b := by
  have h1 := support_identity a b hb
  have hp : 0 < 1+3*a := by grind
  have h2 : (1+3*a)*(3*(1-a)/8) ≤ 3*a*(1-a) := by
    have hs : 0 ≤ 5*a-1 := by grind
    have h3 := Rat.mul_nonneg (show 0 ≤ 3*(1-a)/8 by grind) hs
    grind
  apply Rat.le_of_mul_le_mul_left (c := 1+3*a) _ hp
  grind

theorem det_bound (t : Rat) (ht : 0 ≤ t) (ht' : t ≤ 1/10) :
    (1+t)^2*(1-3*t+3*t^2) ≤ 1-3*t^2 := by
  have h2 : t^2 ≤ 1/100 := by
    have h := Rat.mul_le_mul_of_nonneg_right ht' ht
    grind
  have h3 : 0 ≤ t^2 := by
    have h := Rat.mul_nonneg ht ht
    grind
  have h4 : t^3 ≤ 1/1000 := by
    have h := Rat.mul_le_mul_of_nonneg_left ht' h3
    grind
  have h5 : 0 ≤ 1-t-3*t^2-3*t^3 := by grind
  have h6 := Rat.mul_nonneg ht h5
  grind

theorem truncation_det_dominates (t : Rat) (ht : 0 ≤ t) (ht' : t ≤ 1/10) :
    2*t ≤ 1-3*t+3*t^2 := by
  have hs := Rat.mul_nonneg ht ht
  grind

theorem alternation (d x : Rat) (hd : 0 ≤ d) (hd' : d ≤ 1/100)
    (hx : 1-(38/3)*d ≤ x) (hcost : x^2 ≤ 4*d) : False := by
  have hx' : 4/5 ≤ x := by grind
  have hxn : 0 ≤ x := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hx' hxn
  grind

end Kovner27
#print axioms Kovner27.cap_identity
#print axioms Kovner27.support_identity
#print axioms Kovner27.support_deficit_low
#print axioms Kovner27.support_deficit_high
#print axioms Kovner27.det_bound
#print axioms Kovner27.truncation_det_dominates
#print axioms Kovner27.alternation
