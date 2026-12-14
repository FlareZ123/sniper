import Std

namespace NonKESpectrumCritic

-- Arithmetic consequences of the graph partition and degree inequalities.
-- Graph semantics and witnesses are in the accompanying manuscript.
theorem positive_core_min (c h eC eF eX eR z : Nat)
    (hc : 2*(c+1) <= eC+z) (hx : 2*z <= eX)
    (hf : 4*h <= 2*eF+eX) :
    2*c+2*h+2 <= eC+eF+eX+eR := by omega

theorem one_flexible_pair (c eC eX eR z : Nat)
    (_hc : 2*c <= eC) (hz : 2*(c+1) <= eC+z)
    (hx : 2*z <= eX) (hx2 : 2 <= eX) (hr : 1 <= eR) :
    2*c+5 <= eC+1+eX+eR := by omega

theorem small_pair (eC eX eR z : Nat)
    (hc : eC <= 2) (hz : 4 <= eC+z)
    (hx : 2*z <= eX) (hr : 1 <= eR) :
    8 <= eC+1+eX+eR := by omega

theorem no_flexible (c eC eR : Nat)
    (hc : 2*(c+1) <= eC) (hr : 2 <= eR) :
    2*c+4 <= eC+eR := by omega

theorem small_no_flexible (eC eR : Nat)
    (hc : 6 <= eC) (hr : 3 <= eR) :
    9 <= eC+eR := by omega

-- The degree-sum lower bound is monotone in the corona order.
theorem complement_degree_bound (t c u : Int)
    (ht : 1 <= t) (hc : 0 <= c) (hu : 2*t-c <= u) :
    2*t*(t-1)-c*(c-1) <= c*(u-1)+(u-c)*(t-1) := by
  have h := Int.mul_nonneg (show 0 <= u-(2*t-c) by omega)
    (show 0 <= c+t-1 by omega)
  grind

-- Equality at t >= 2 forces the smallest corona allowed by Hajnal.
theorem complement_equality (t c u : Int)
    (ht : 2 <= t) (hc : 0 <= c) (hu : 2*t-c <= u)
    (he : c*(u-1)+(u-c)*(t-1) = 2*t*(t-1)-c*(c-1)) :
    u = 2*t-c := by
  by_cases hn : u = 2*t-c
  · exact hn
  · have hp := Int.mul_pos (show 0 < u-(2*t-c) by omega)
      (show 0 < c+t-1 by omega)
    grind

#print axioms positive_core_min
#print axioms one_flexible_pair
#print axioms small_pair
#print axioms no_flexible
#print axioms small_no_flexible
#print axioms complement_degree_bound
#print axioms complement_equality
end NonKESpectrumCritic
