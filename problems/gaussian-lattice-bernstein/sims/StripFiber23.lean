import Std

namespace StripFiber23

theorem denominator_comparison (u h r v : Int)
    (hh : h*h <= r*r) (hr : r*r <= v*v) :
    (u+h)*(u+h) + r*r <= 3*(u*u+v*v) := by
  have hs : 0 <= (u-h)^2 := Int.sq_nonneg _
  have he : 2*(u*u+h*h) - (u+h)*(u+h) = (u-h)^2 := by grind
  have hu : 0 <= u*u := by simpa [Int.pow_succ] using Int.sq_nonneg u
  omega

theorem transverse_interval_budget (m r l w : Nat)
    (hm : 1 <= m) (hr : r*r <= m) :
    w + 2*r + 2*l + 2 <= m*(w+2*l+4) := by
  have hrm : r <= m := by
    by_cases hz : r = 0
    · omega
    · have hpos : 1 <= r := by omega
      have hh := Nat.mul_le_mul_left r hpos
      simp at hh
      omega
  have hw := Nat.mul_le_mul_right w hm
  have hl := Nat.mul_le_mul_right (2*l) hm
  have h2 := Nat.mul_le_mul_right 2 hm
  grind

theorem transverse_area_budget (m r l : Int)
    (hr : r*r <= m*l*l) (hl : l*l <= m*l*l) :
    (r+l)*(r+l) <= 4*m*l*l := by
  have hs : 0 <= (r-l)^2 := Int.sq_nonneg _
  have he : 2*(r*r+l*l) - (r+l)*(r+l) = (r-l)^2 := by grind
  have hf : 4*m*l*l = 4*(m*l*l) := by grind
  omega

#print axioms denominator_comparison
#print axioms transverse_interval_budget
#print axioms transverse_area_budget

end StripFiber23
