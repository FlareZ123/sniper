import Std

namespace LineCapacity80

-- The denominator enlargement used when |x-y| <= v.
theorem shifted_denominator (x y v : Int) (h : (x-y)^2 <= v^2) :
    x^2 + v^2 <= 3 * (y^2 + v^2) := by
  have hsq : 0 <= (x - 2*y)^2 := Int.sq_nonneg _
  have hy : 0 <= y^2 := Int.sq_nonneg _
  have heq : 2*y^2 + 2*(x-y)^2 - x^2 = (x-2*y)^2 := by grind
  omega

-- Area bookkeeping: image area asymptotically agrees with the half-disk.
theorem capacity_identity (hull cross energy cap : Int)
    (hcross : cross = 2*hull-cap)
    (harea : hull = cross+energy) : hull+energy=cap := by omega

theorem capacity_bound (hull cross energy cap : Int)
    (hcross : cross = 2*hull-cap)
    (harea : hull = cross+energy) (he : 0 <= energy) : hull <= cap := by omega

-- For the transverse partition, a local cost L^(d-1) per line cell.
theorem count_budget (m n l k : Nat) (hm : m <= n) (hl : k <= l) :
    m*k <= n*l := Nat.mul_le_mul hm hl

#print axioms shifted_denominator
#print axioms capacity_identity
#print axioms capacity_bound
#print axioms count_budget
end LineCapacity80
