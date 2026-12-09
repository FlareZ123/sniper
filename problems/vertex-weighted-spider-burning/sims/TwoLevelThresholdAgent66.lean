import Std

/-! Arithmetic core of the two-positive-radius spider threshold. The graph
    decomposition, tail-allocation and enumeration are analytic, not claimed
    to be formalized in this file. -/
namespace Agent66TwoLevel

-- A bounded remainder inequality forces hub failures to be exactly one ball.
theorem hub_failure_exact (D w A H t b F K : Int)
    (hD : 0 < D) (hw : 0 < w) (ht : 0 < t)
    (hflo : A - w + 1 < D * (H + 1))
    (hE : t * H <= b + 1) (hF : b + 1 <= F)
    (hFK : F <= t * K)
    (hcost : D * K + w * (F - b - 1) <= A) :
    F = b + 1 ∧ H <= K := by
  have hHK : H <= K := by
    by_cases hn : H <= K
    · exact hn
    · have hh : K < H := by omega
      have hh' := Int.mul_lt_mul_of_pos_left hh ht
      omega
  refine ⟨?_, hHK⟩
  by_cases hn : F = b + 1
  · exact hn
  · have hF2 : b + 2 <= F := by omega
    have hHlt : H < K := by
      by_cases hn2 : H < K
      · exact hn2
      · have hh : K <= H := by omega
        have hh' := Int.mul_le_mul_of_nonneg_left hh (show 0 <= t by omega)
        omega
    have hdk := Int.mul_le_mul_of_nonneg_left (show H + 1 <= K by omega)
        (show 0 <= D by omega)
    have hwf := Int.mul_le_mul_of_nonneg_left (show 1 <= F - b - 1 by omega)
        (show 0 <= w by omega)
    simp only [Int.mul_one] at hwf
    omega

-- If the residual tail count is strictly above the critical count, slack is
-- too small to prevent the minimum-residue head shift.
theorem extra_tail_slack (D w A H K : Int)
    (hD : 0 < D) (hflo : A - w + 1 < D * (H + 1))
    (hK : H < K) : A - D * K <= w - 2 := by
  have hh := Int.mul_le_mul_of_nonneg_left (show H + 1 <= K by omega)
      (show 0 <= D by omega)
  omega

-- Exact minimum defect objective in the balanced and unbalanced regimes.
theorem balanced_defect_min (a k r x y : Int)
    (hk : 0 <= k) (hka : k <= a) (hxy : x <= y)
    (hs : r + r <= x + y) :
    (k + a) * r <= k * x + a * y := by
  have hyr : r <= y := by omega
  have h1 := Int.mul_nonneg hk (show 0 <= x + y - (r + r) by omega)
  have h2 := Int.mul_nonneg (show 0 <= a - k by omega)
      (show 0 <= y - r by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul] at h1 h2 ⊢
  omega

theorem unbalanced_defect_min (a k r U x y : Int)
    (ha : 0 <= a) (hak : a <= k)
    (hs : r + r <= x + y) (hy : y <= U) :
    k * (r + r - U) + a * U <= k * x + a * y := by
  have hx : r + r - U <= x := by omega
  have h1 := Int.mul_nonneg ha (show 0 <= x + y - (r + r) by omega)
  have h2 := Int.mul_nonneg (show 0 <= k - a by omega)
      (show 0 <= x - (r + r - U) by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add] at h1 h2 ⊢
  omega

-- Feasibility of the minimizing pair of complementary residues.
theorem balanced_pair_feasible (r U : Int) (hr : 0 <= r) (hU : r <= U) :
    0 <= r ∧ r <= U ∧ r + r = r + r := by omega

theorem unbalanced_pair_feasible (r U : Int) (hU1 : r <= U)
    (hU2 : U <= r + r) :
    0 <= r + r - U ∧ r + r - U <= U ∧ (r + r - U) + U = r + r := by omega

-- Complementary residues cause the two opposite head shifts to cancel.
theorem complementary_indicator (w x y v : Nat) (hxy : x + y + 1 = w) :
    (if w <= y + v then 1 else 0) = (if x < v then 1 else 0) := by
  split <;> split <;> omega

theorem complementary_cost (t j : Nat) :
    t + j + (t - j) >= t + t := by omega

theorem big_head_witness_bound (K t c cOther cOwn : Nat)
    (hK : 2 <= K) (hc : t <= c) (hp : t + t <= cOther + cOwn) :
    t * K <= (K - 2) * c + cOther + cOwn := by
  have hmul := Nat.mul_le_mul_left (K - 2) hc
  have hK' : K = (K - 2) + 2 := by omega
  calc
    t * K = t * ((K - 2) + 2) := congrArg (fun z => t * z) hK'
    _ = (K - 2) * t + (t + t) := by
      rw [Nat.mul_add, Nat.mul_comm t (K - 2)]
      omega
    _ <= (K - 2) * c + cOther + cOwn := by omega

-- Small-head witness: at most one small-only tail is the head's own tail.
theorem small_head_witness_bound (K t : Int) (hK : 3 <= K) (ht : 2 <= t) :
    K * t <= 1 + (K - 2) * (t + t - 1) + (t + t - 2) := by
  have h := Int.mul_nonneg (show 0 <= K - 3 by omega) (show 0 <= t - 1 by omega)
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.mul_one] at h ⊢
  omega

end Agent66TwoLevel

#print axioms Agent66TwoLevel.hub_failure_exact
#print axioms Agent66TwoLevel.extra_tail_slack
#print axioms Agent66TwoLevel.balanced_defect_min
#print axioms Agent66TwoLevel.unbalanced_defect_min
#print axioms Agent66TwoLevel.balanced_pair_feasible
#print axioms Agent66TwoLevel.unbalanced_pair_feasible
#print axioms Agent66TwoLevel.complementary_indicator
#print axioms Agent66TwoLevel.complementary_cost
#print axioms Agent66TwoLevel.big_head_witness_bound
#print axioms Agent66TwoLevel.small_head_witness_bound
