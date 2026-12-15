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

/-- The greedy rank-one requirement is monotone in the residual demand. -/
theorem rank_one_use_mono (r1 r2 v : Nat) (hr : r1 ≤ r2) :
    rankOneUse r1 v ≤ rankOneUse r2 v := by
  by_cases h2 : r2 ≤ v
  · have h1 : r1 ≤ v := by omega
    simp [rankOneUse, h1, h2]
  · by_cases h1 : r1 ≤ v
    · simp [rankOneUse, h1, h2]
    · simp [rankOneUse, h1, h2]
      apply (Nat.div_le_iff_le_mul_add_pred (by omega)).2
      omega

/-- For V>0, greedy maximizes both retained low-rank stock coordinates
among all exact payments; total doubled mass is invariant. -/
theorem regular_transition_dominates (H V W c x1 x2 y : Nat)
    (hV : 0 < V) (hpay : 2*x1 + x2 + y = c)
    (hx1 : x1 ≤ H) (hx2 : x2 ≤ V) (hy : y ≤ W/2) :
    let yg := min c (W/2)
    let rg := c - yg
    let xg := rankOneUse rg V
    let zg := rankTwoUse rg V
    H - xg ≥ H - x1 ∧
    2*(H-xg)+(V-zg) ≥ 2*(H-x1)+(V-x2) ∧
    2*(2*(H-xg)+(V-zg)) + (W-2*yg) =
      2*(2*(H-x1)+(V-x2)) + (W-2*y) := by
  dsimp
  have hyc : y ≤ c := by omega
  have hyg : y ≤ min c (W/2) := (Nat.le_min).2 ⟨hyc, hy⟩
  have hrcomp : 2*x1+x2 = c-y := by omega
  have hrgreedy : c-min c (W/2) ≤ 2*x1+x2 := by omega
  have hcomp : 2*x1+x2 ≤ 2*H+V := by omega
  have hgreedy : c-min c (W/2) ≤ 2*H+V := by omega
  have hpayG := regular_payment_exact H V (c-min c (W/2)) hV hgreedy
  rcases hpayG with ⟨hsumG, hxg, hzg⟩
  have hxgcomp : rankOneUse (c-min c (W/2)) V ≤ x1 := by
    exact Nat.le_trans (rank_one_use_mono _ _ _ hrgreedy)
      (rank_one_use_minimal V (2*x1+x2) x1 x2 (by omega) hx2)
  constructor
  · omega
  constructor
  · omega
  · omega

/-- Feasibility criterion for the exceptional V=0 case. H is the sole
possible rank-one coin and therefore is either absent or a single coin. -/
def axisFeasible (H q c : Nat) : Prop :=
  c ≤ q ∨ (H = 1 ∧ 2 ≤ c ∧ c ≤ q + 2)

def axisGreedyY (q c : Nat) : Nat := if c ≤ q then c else c - 2
def axisGreedyX (q c : Nat) : Nat := if c ≤ q then 0 else 1

theorem axis_greedy_exact (H q c : Nat)
    (hfeas : axisFeasible H q c) :
    2 * axisGreedyX q c + axisGreedyY q c = c ∧
    axisGreedyX q c ≤ H ∧ axisGreedyY q c ≤ q := by
  unfold axisFeasible at hfeas
  unfold axisGreedyX axisGreedyY
  by_cases hc : c ≤ q
  · simp [hc]
  · simp [hc]
    rcases hfeas with h | ⟨hEq, hTwo, hUpper⟩
    · omega
    · omega

theorem axis_greedy_dominates (H W c x y : Nat) (hH : H ≤ 1)
    (hpay : 2*x + y = c) (hx : x ≤ H) (hy : y ≤ W/2)
    (hfeas : axisFeasible H (W/2) c) :
    H - axisGreedyX (W/2) c ≥ H - x ∧
    2*(H-axisGreedyX (W/2) c) ≥ 2*(H-x) ∧
    2*(2*(H-axisGreedyX (W/2) c)) + (W-2*axisGreedyY (W/2) c) =
      2*(2*(H-x)) + (W-2*y) := by
  have hexact := axis_greedy_exact H (W/2) c hfeas
  rcases hexact with ⟨hrepG, hxG, hyG⟩
  have hYG : y ≤ axisGreedyY (W/2) c := by
    unfold axisFeasible at hfeas
    unfold axisGreedyY
    by_cases hc : c ≤ W/2
    · simp [hc]
      omega
    · simp [hc]
      have hxone : x = 1 := by omega
      omega
  constructor
  · omega
  constructor
  · omega
  · omega

#print axioms regular_payment_exact
#print axioms rankThree_pair_capacity
#print axioms rankThree_pair_remainder
#print axioms greedy_rank_three_feasible
#print axioms rank_one_use_minimal
#print axioms low_aggregate_update
#print axioms rank_one_use_mono
#print axioms regular_transition_dominates
#print axioms axis_greedy_exact
#print axioms axis_greedy_dominates
end Rank3GreedyAgent132
