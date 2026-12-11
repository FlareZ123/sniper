import Lean
namespace CriticalSquareRoot18

-- Twice the pair-count transfer and four times the pair-product transfer.
theorem pair_transfer (s u : Int) :
  s*(s-1)+u*(u-1)-(s-1)*(s-2)-(u+1)*u = 2*(s-u-1) := by grind

theorem pair_product_transfer (s u : Int) :
  s*(s-1)*u*(u-1)-(s-1)*(s-2)*(u+1)*u = -2*(s-u-1)*(s-1)*u := by grind

theorem nested_overlap_transfer (s u v : Int) (h : u+2 <= s) :
  min (s-1) v + min (u+1) v >= min s v + min u v := by
  omega

theorem concavity_margin (x y : Int) (h : 2*x*y=1+y*y) :
  2*(x*y-2*(1+y*y)) = -3*(1+y*y) := by grind

theorem balanced_deficit_margin (t a : Int) (ht : 2 <= t) (ha : a <= t) :
  1 <= t*(t-1)-(a-1) := by
  have p := Int.mul_nonneg (show 0 <= t-2 by omega) (show 0 <= t-1 by omega)
  grind

theorem square_root_safe_margin (q x y : Int) (_hq : 2 <= q) (hy : 0 < y)
    (h : q*y < x) : 0 < x-(q-1)*y := by grind

#print axioms pair_transfer
#print axioms pair_product_transfer
#print axioms nested_overlap_transfer
#print axioms concavity_margin
#print axioms balanced_deficit_margin
#print axioms square_root_safe_margin
end CriticalSquareRoot18
