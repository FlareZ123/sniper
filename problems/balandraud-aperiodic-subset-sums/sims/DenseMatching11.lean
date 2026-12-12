import Std

set_option maxHeartbeats 0

namespace DenseMatching11

theorem density_cardinality (m M : Int) (hm : 5 <= m)
    (hM : 2*M < (m+2)^2) : M < m^2 := by
  have h : 0 <= (m-5)*(m+1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem occupancy_ratio (m a : Int) (hm : 0 <= m) (ha : 0 <= a)
    (h : 5*m <= 7*a) : (m+1)^2+4 < 2*(a^2+2*a+4) := by
  have h1 : 0 <= (7*a-5*m)*(7*a+5*m) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 <= m*m := Int.mul_nonneg hm hm
  grind

theorem extraction_arithmetic (c d h : Int) (hc : 0 <= c)
    (hd : 0 <= d) (hh : 1 <= h) (h1 : 3*d <= h) (h2 : d <= 4*c) :
    0 <= 2*c*(h-d-1)+4*h-d^2-2*d-4 := by
  by_cases hz : d = 0
  · have hp : 0 <= c*(h-1) := Int.mul_nonneg hc (by omega)
    grind
  · have hp : 0 <= (4*c-d)*(2*d-1) := Int.mul_nonneg (by omega) (by omega)
    have hq : 0 <= c*(h-3*d) := Int.mul_nonneg hc (by omega)
    grind

theorem random_constants : 7^8 * 4 < (2:Nat)^23 * 3 ∧
    81*3^16 < (4:Nat)^16 ∧ 100*9 < 81*16 := by decide

theorem sample_cost (x : Int) (hx : 256 <= x) :
    4*(32*x+2) <= x^2 := by
  have h : 0 <= x*(x-256) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem sample_cost_global (m x B : Int) (hx : 256 <= x)
    (hm : 512*x < m) (hB : B <= 32*x+2) : 15*B < m := by omega

theorem mixed_rank_cutoff_constant : 3*2^19*56 < (2:Nat)^28 := by decide

theorem mixed_high_cell_constant : 128*56*2^15 < (2:Nat)^28 := by decide

theorem mixed_last_bin (x : Int) (hx : 1024 <= x) :
    315*(2*x+1) < x^2 := by
  have h : 0 <= x*(x-1024) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem mixed_greedy_arithmetic (m p W : Int) (hm : p <= m) (hp : 0 < p)
    (hW : 65*m <= 4*W) : p-1 < W := by omega

theorem mixed_cost (p B x : Int) (_hx : 0 <= x)
    (h1 : 315*(2*x+1) < p) (h2 : 63*B <= 4*(p-1)+63*(2*x+1)) :
    15*B < p := by omega

#print axioms density_cardinality
#print axioms occupancy_ratio
#print axioms extraction_arithmetic
#print axioms random_constants
#print axioms sample_cost
#print axioms sample_cost_global
#print axioms mixed_rank_cutoff_constant
#print axioms mixed_high_cell_constant
#print axioms mixed_last_bin
#print axioms mixed_greedy_arithmetic
#print axioms mixed_cost

end DenseMatching11
