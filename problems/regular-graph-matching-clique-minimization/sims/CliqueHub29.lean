import Std
namespace CliqueHub29

theorem threshold_identity (d z A B C D : Rat)
    (hC : C = B + (d-1)*z*A) (hD : D = C + d*z*B) :
    (D-z*B)*B-C*C = (d-1)*z*(B*B-C*A) := by
  grind

theorem ratio_cross (A B C : Rat) (hB : 0 < B) (hC : 0 < C) :
    A*C >= B*B → A*C-B*B >= 0 := by grind

theorem extend_product (x y r s : Rat) (hx : 0 <= x) (hy : 0 <= y)
    (hr : 0 <= r) (hs : 0 <= s) (h1 : r <= x) (h2 : s <= y) :
    r*s <= x*y := by
  have h3 : 0 <= (x-r)*y := Rat.mul_nonneg (by grind) hy
  have h4 : 0 <= r*(y-s) := Rat.mul_nonneg hr (by grind)
  grind

theorem strict_product (x y r s : Rat) (hr : 0 < r) (hs : 0 < s)
    (h1 : r < x) (h2 : s <= y) : r*s < x*y := by
  have h3 : 0 < (x-r)*s := Rat.mul_pos (by grind) hs
  have h4 : 0 <= x*(y-s) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem hub_sum (d z B C D : Rat) (h : D = C+d*z*B) (hC : C ≠ 0) :
    C*(1+d*z*(B/C)) = D := by grind

theorem minimum_split (d a : Nat) (hd : d=2*a+1) (ha : 1 <= a) :
    a+a=d-1 ∧ a+1<=d := by omega

theorem cubic_ratio (z : Rat) :
    (1+z)^2-(1+3*z) = z*(z-1) := by grind

theorem cubic_hub_example :
    (4*4 + 2*3*2*4 + (1*2+2*1)*1*4 + (1*1+2*2)*2*2 : Nat) = 100 := by decide

#print axioms threshold_identity
#print axioms ratio_cross
#print axioms extend_product
#print axioms strict_product
#print axioms hub_sum
#print axioms minimum_split
#print axioms cubic_ratio
#print axioms cubic_hub_example
end CliqueHub29
