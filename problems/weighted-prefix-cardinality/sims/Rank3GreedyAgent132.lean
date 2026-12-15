import Std
namespace Rank3GreedyAgent132

def rankOneUse (r v : Nat) : Nat :=
  if r ≤ v then 0 else (r - v + 1) / 2
def rankTwoUse (r v : Nat) : Nat := r - 2 * rankOneUse r v
def rankThreeUnits (w : Nat) : Nat := w / 2

/-- With at least one rank-two leaf, the greedy payment is exact and
uses the fewest rank-one leaves: rank-two leaves are spent first. -/
theorem regular_payment_exact (h v r : Nat) (hv : 0 < v)
    (hfeas : r ≤ 2*h + v) :
    2 * rankOneUse r v + rankTwoUse r v = r ∧
    rankOneUse r v ≤ h ∧ rankTwoUse r v ≤ v := by
  by_cases hr : r ≤ v
  · simp [rankOneUse, rankTwoUse, hr]
  · simp [rankOneUse, rankTwoUse, hr]
    let q := (r - v + 1) / 2
    change 2*q + (r - 2*q) = r ∧ q ≤ h ∧ r ≤ v + 2*q
    have hmod : (r - v + 1) % 2 + 2*q = r - v + 1 := by
      simpa [q, Nat.mul_comm] using Nat.mod_add_div (r - v + 1) 2
    have hrem : (r - v + 1) % 2 < 2 := Nat.mod_lt _ (by omega)
    have hqlo : r - v ≤ 2*q := by omega
    have hqhi : 2*q ≤ r-v+1 := by omega
    have hqle : q ≤ h := by
      apply (Nat.div_le_iff_le_mul_add_pred (by omega)).2
      omega
    have hqleR : 2*q ≤ r := by omega
    constructor
    · exact Nat.add_sub_of_le hqleR
    constructor
    · exact hqle
    · omega

/-- A rank-three leaf has half a rank-two unit; only pairs can pay
an integer target. -/
theorem rankThree_pair_capacity (w : Nat) : 2 * rankThreeUnits w ≤ w := by
  unfold rankThreeUnits
  omega

theorem rankThree_pair_remainder (w : Nat) :
    w - 2 * rankThreeUnits w ≤ 1 := by
  unfold rankThreeUnits
  omega

/-- Greedy rank-three pairing leaves a feasible residual demand for
rank-one/rank-two stock whenever total stock suffices. -/
theorem greedy_rank_three_feasible (h v w c : Nat)
    (hfeas : c ≤ 2*h + v + rankThreeUnits w) :
    let y := min c (rankThreeUnits w)
    let r := c - y
    r ≤ 2*h + v ∧ 2*y ≤ w := by
  dsimp
  have hp := rankThree_pair_capacity w
  by_cases hc : c ≤ rankThreeUnits w
  · simp [hc]
    omega
  · have huc : rankThreeUnits w ≤ c := by omega
    rw [Nat.min_eq_right huc]
    constructor <;> omega

/-- No other representation of the same residual demand can use fewer
rank-one leaves than the greedy rank-two-first rule. -/
theorem rank_one_use_minimal (v r x y : Nat)
    (hrep : 2*x + y = r) (hy : y ≤ v) :
    rankOneUse r v ≤ x := by
  by_cases hr : r ≤ v
  · simp [rankOneUse, hr]
  · simp [rankOneUse, hr]
    apply (Nat.div_le_iff_le_mul_add_pred (by omega)).2
    omega

/-- The aggregate low-rank stock after greedy rank-three payment is exactly
min(prepayment low stock, floor(total remaining stock)). -/
theorem low_aggregate_update (p w c : Nat)
    (hfeas : c ≤ p + w / 2) :
    let y := min c (w / 2)
    let r := c - y
    p - r = min p ((2*p + w - 2*c) / 2) := by
  dsimp
  by_cases hc : c ≤ w / 2
  · simp [hc]
    have hp : 2*c ≤ w := by omega
    omega
  · have hq : w / 2 ≤ c := by omega
    rw [Nat.min_eq_right hq]
    let q := w / 2
    have hmod : w % 2 + 2*q = w := by
      simpa [q, Nat.mul_comm] using Nat.mod_add_div w 2
    have hrem : w % 2 < 2 := Nat.mod_lt _ (by omega)
    have hr : c - q ≤ p := by omega
    have htwice : 2*(p - (c-q)) + w%2 = 2*p+w-2*c := by omega
    have hdiv : (2*p+w-2*c)/2 = p-(c-q) := by
      apply Nat.div_eq_of_lt_le
      · omega
      · omega
    omega

#print axioms regular_payment_exact
#print axioms rankThree_pair_capacity
#print axioms rankThree_pair_remainder
#print axioms greedy_rank_three_feasible
#print axioms rank_one_use_minimal
#print axioms low_aggregate_update
end Rank3GreedyAgent132
