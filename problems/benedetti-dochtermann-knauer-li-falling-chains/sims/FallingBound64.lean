import Std
namespace FallingBound64

-- h_n/h_(n-1) induction constants.  After grouping the alternating tail,
-- the first four terms yield this lower bound, and first three the upper.
theorem lower_ratio_constant : (2 : Rat)/3 < 1-3/8+4/81-3/512 := by grind
theorem upper_ratio_constant : (1 : Rat)-1/3+1/16 < 3/4 := by grind
theorem base_two : (3 : Rat)/4 >= 2/3 := by grind
theorem base_three : (2 : Rat)/3 <= (19/36)/(3/4) ∧ (19/36)/(3/4) <= 3/4 := by grind

-- If h_{j+1} >= (2/3)h_j, consecutive negative-positive terms
-- in the reciprocal series can be paired after the indicated truncation.
theorem tail_pair (x y : Rat) (k : Nat) (hk : k >= 2)
    (hx : x >= 0) (hr : 2*y <= 3*x) :
    0 <= (k:Rat)^2 * x - y := by
  have hkq : (k : Rat) >= 2 := by exact_mod_cast hk
  have h1 : (k:Rat)^2 >= 4 := by
    have h := Rat.mul_nonneg (show (0:Rat) <= (k:Rat)-2 by grind) (show (0:Rat) <= (k:Rat)+2 by grind)
    grind
  have h2 := Rat.mul_nonneg (show (0:Rat) <= (k:Rat)^2 - 4 by grind) hx
  grind

-- Recursive outer half and central-block size conditions.
theorem half_step (n : Nat) : n - n/2 <= n/2 + 1 := by omega
theorem central_block (n : Nat) (hn : n >= 3) :
    let m := (n+1)/3
    2*m < n ∧ n-2*m <= m+1 ∧ m >= 1 := by omega

theorem block_cap (p q b A B d : Int)
    (hp : b-1 <= p) (hq : b-1 <= q)
    (hA : p <= A) (hB : q <= B) (hd : d <= b-1) :
    d <= min A B := by omega

theorem denominator_improvement : (81 : Rat)*3/2 < 122 := by grind

#print axioms lower_ratio_constant
#print axioms upper_ratio_constant
#print axioms base_two
#print axioms base_three
#print axioms tail_pair
#print axioms half_step
#print axioms central_block
#print axioms block_cap
#print axioms denominator_improvement
end FallingBound64
