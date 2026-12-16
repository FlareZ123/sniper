import Std

namespace PuncturedStaircase51

-- All linear factors are doubled, so the endpoint checks use integers.
theorem singleton_interior (m i : Int) (hm : 6 ≤ m)
    (hi : 2 ≤ i) (hi' : i ≤ m - 4) (j : Int) :
    (0 ≤ j → j < i → 1 ≤ m - 2 + j ∧ m - 2 + j ≤ 2*(m-3)-1) ∧
    (i < j → j ≤ m-2 → 1 ≤ j-2 ∧ j-2 ≤ 2*(m-3)-1) := by
  omega

theorem first_pair_midpoint (m : Int) :
    (m-2) + (-1) = m-3 := by omega

theorem last_pair_midpoint (m : Int) :
    (2*m-5) + (m-4) = 3*(m-3) := by omega

theorem pair_difference (t a b c : Int) :
    (t+a+c)*(t+b+c)-(t+a)*(t+b) = c*(2*t+a+b+c) := by
  grind

theorem growth_lower_factor (m i N : Int)
    (hm : 4 ≤ m) (_hi : 1 ≤ i) (hi' : i ≤ m)
    (hN : 2*N = m*(m-1)) : 4*(N+i) ≥ (m+1)*(m+i) := by
  have h : 0 ≤ (m-3)*(m-i) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem radix_identity (t K : Int) :
    K*(t+1) = (K-1)*t + (t+K) := by grind

end PuncturedStaircase51
