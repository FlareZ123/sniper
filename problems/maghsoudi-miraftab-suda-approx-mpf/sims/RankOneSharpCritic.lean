import Std

namespace RankOneSharpCritic

-- All premises are the cleared scalar inequalities from the analytic graph proof.
-- These theorems do not claim to formalize the graph-to-inequality bridge.

theorem odd_degree (p r : Int) (hp : p % 2 = 1) (hr : r % 2 = 0)
    (hlo : p <= r) (hhi : r <= p + 1) : r = p + 1 := by
  omega

theorem even_degree (p r : Int) (hp : p % 2 = 0) (hr : r % 2 = 0)
    (hlo : p <= r) (hhi : r <= p + 1) : r = p := by
  omega

theorem degree_upper (p q n r : Int) (hp : 2 <= p) (hq : p <= q)
    (hn : p*q < n) (hcross : r*(n-q) <= p*(n-2)) : r <= p+1 := by
  by_cases h : r <= p+1
  · exact h
  have hr : p+2 <= r := by omega
  have hq0 : 0 <= q := by omega
  have h2q := Int.mul_le_mul_of_nonneg_right (show 2 <= p by omega) hq0
  have hpos : 0 <= n-q := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right hr hpos
  simp only [Int.mul_sub, Int.add_mul] at hcross hmul
  omega

theorem odd_excess (p q n : Int)
    (hcross : (p+1)*(n-q) <= p*(n-2)) : n-p*q <= q-2*p := by
  grind

theorem nonnegative_L (p q d w D h : Int) (hp : 3 <= p)
    (hq : 2*p <= q) (hd : 2 <= d) (hwp : w <= p)
    (hD : D <= p*(p-1))
    (hbound : (p+1)*h <= (p+1)*(2-d)*q+d*((p+1)*w+D)) : h < 4*p := by
  have hwprod := Int.mul_le_mul_of_nonneg_left hwp (show 0 <= p+1 by omega)
  have hcap : (p+1)*w+D < 2*p*(p+1) := by
    simp only [Int.mul_sub, Int.add_mul, Int.mul_add, Int.mul_assoc] at hD hwprod ⊢
    omega
  have hmul := Int.mul_lt_mul_of_pos_left hcap (show 0 < d by omega)
  have hqmul := Int.mul_le_mul_of_nonneg_left hq (show 0 <= (p+1)*(d-2) by exact Int.mul_nonneg (by omega) (by omega))
  have htarget : (p+1)*h < (p+1)*(4*p) := by grind
  by_cases hc : h < 4*p
  · exact hc
  have hc' : 4*p <= h := by omega
  have := Int.mul_le_mul_of_nonneg_left hc' (show 0 <= p+1 by omega)
  omega

theorem negative_L (p q h : Int) (hp : 3 <= p)
    (h1 : h <= q-2*p)
    (h2 : 2*h <= -(p-1)*q+4*p*p+2*p) : h <= 2*p+1 := by
  have hq : h+2*p <= q := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hq (show 0 <= p-1 by omega)
  have htarget : (p+1)*h <= 2*p*(p+2) := by grind
  by_cases hc : h <= 2*p+1
  · exact hc
  have hc' : 2*p+2 <= h := by omega
  have hmul2 := Int.mul_le_mul_of_nonneg_left hc' (show 0 <= p+1 by omega)
  grind

end RankOneSharpCritic

#print axioms RankOneSharpCritic.odd_degree
#print axioms RankOneSharpCritic.even_degree
#print axioms RankOneSharpCritic.degree_upper
#print axioms RankOneSharpCritic.odd_excess
#print axioms RankOneSharpCritic.nonnegative_L
#print axioms RankOneSharpCritic.negative_L
