import Lean

namespace TripleFrontier36

-- All three positive conductor weights can be ordered with minima 2,4,6.
theorem pair_cost (a b c : Int) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) :
    (a+2)*(b+4)+(a+2)*(c+6)+(b+4)*(c+6) <= (a+2)*(b+4)*(c+6) := by
  have hab := Int.mul_nonneg ha hb
  have hac := Int.mul_nonneg ha hc
  have hbc := Int.mul_nonneg hb hc
  have habc := Int.mul_nonneg hab hc
  grind

-- Simultaneous surplus payments when both outer levels collapse.
theorem both_low_246 (a b c : Int) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) :
    (a+2)*(b+4)-1+(c+6)*((a+2)+(b+4)-2) <= (c+6)*((a+2)*(b+4)-1) := by
  have hab := Int.mul_nonneg ha hb
  have hac := Int.mul_nonneg ha hc
  have hbc := Int.mul_nonneg hb hc
  have habc := Int.mul_nonneg hab hc
  grind

theorem both_low_264 (a b c : Int) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) :
    (a+2)*(b+6)-1+(c+4)*((a+2)+(b+6)-2) <= (c+4)*((a+2)*(b+6)-1) := by
  have hab := Int.mul_nonneg ha hb
  have hac := Int.mul_nonneg ha hc
  have hbc := Int.mul_nonneg hb hc
  have habc := Int.mul_nonneg hab hc
  grind

theorem both_low_462 (a b c : Int) (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c) :
    (a+4)*(b+6)-1+(c+2)*((a+4)+(b+6)-2) <= (c+2)*((a+4)*(b+6)-1) := by
  have hab := Int.mul_nonneg ha hb
  have hac := Int.mul_nonneg ha hc
  have hbc := Int.mul_nonneg hb hc
  have habc := Int.mul_nonneg hab hc
  grind

-- If exactly one outer level collapses, the two relevant pair payments fit.
theorem one_low (x y z : Int) (hx : 2 <= x) (hy : 1 <= y) (hz : 2 <= z) :
    x*(y-1)+z*(y-1) <= x*z*(y-1) := by
  have h1 := Int.mul_nonneg (show 0 <= x-2 by omega) (show 0 <= z-2 by omega)
  have h2 : 0 <= x*z-x-z := by grind
  have h3 := Int.mul_nonneg h2 (show 0 <= y-1 by omega)
  grind

-- A missing single conductor can share a block with the unrelated pair.
theorem single_and_pair (x y z : Int) (hx : 1 <= x) (hy : 1 <= y) (hz : 1 <= z) :
    x-1+z*(y-1) <= z*(x*y-1) := by
  have h1 := Int.mul_nonneg (show 0 <= y-1 by omega) (show 0 <= z-1 by omega)
  have h2 : 0 <= y*z-1 := by grind
  have h3 := Int.mul_nonneg (show 0 <= x-1 by omega) h2
  grind

theorem single_and_single (x y : Int) (hx : 1 <= x) (hy : 1 <= y) :
    x-1+y-1 <= x*y-1 := by
  have h := Int.mul_nonneg (show 0 <= x-1 by omega) (show 0 <= y-1 by omega)
  grind

-- Merging equivalent outer constraints can lose a highest slicing level.
-- Its saved weighted cost pays the maximum possible increase in mean cost.
theorem group_pay_ge5 (p u w : Int) (hp : 5 <= p) (hu : 0 <= u) (hw : 2 <= w) :
    p*u <= w*(p-2)*u := by
  have h1 := Int.mul_nonneg (show 0 <= w-2 by omega) (show 0 <= p-2 by omega)
  have h2 : 0 <= w*(p-2)-p := by grind
  have h3 := Int.mul_nonneg h2 hu
  grind

theorem group_pay_3 (u w : Int) (hu : 0 <= u) (hw : 4 <= w) :
    3*u <= w*u := by
  have h := Int.mul_nonneg (show 0 <= w-3 by omega) hu
  grind

end TripleFrontier36
#print axioms TripleFrontier36.pair_cost
#print axioms TripleFrontier36.both_low_246
#print axioms TripleFrontier36.both_low_264
#print axioms TripleFrontier36.both_low_462
#print axioms TripleFrontier36.one_low
#print axioms TripleFrontier36.single_and_pair
#print axioms TripleFrontier36.single_and_single
#print axioms TripleFrontier36.group_pay_ge5
#print axioms TripleFrontier36.group_pay_3
