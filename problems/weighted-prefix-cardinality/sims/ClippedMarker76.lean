import Std

/-! Supporting arithmetic for exact clipped-marker carry DP.
The manuscript proves the combinatorial inventory and greedy identities.
These declarations formalize the saturation, residue bounds and scan identity.
No external axioms or sorry. -/
namespace ClippedMarker76

-- A clipped incoming carry retains exact sign and clipped sum after a shift.
theorem clip_add_shift (M N x y k : Int)
    (hM : 0 ≤ M) (hN : M ≤ N) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hk : M ≤ N+k) :
    (0 ≤ x+y+k ↔ 0 ≤ min N x + min N y + k) ∧
    min M (x+y+k) = min M (min N x + min N y + k) := by
  omega

-- Rescaling by two and adding a nonnegative residue bit also commutes with clipping.
theorem clip_twice_bit (M x b : Int) (hM : 0 ≤ M) (_hx : 0 ≤ x)
    (hb : 0 ≤ b) : min M (2*x+b) = min M (2*min M x+b) := by
  omega

-- Clipping distributes over the downward suffix minimum.
theorem clip_min (M x y : Int) : min M (min x y) = min (min M x) (min M y) := by
  omega

-- One complete local carry update, including exact infeasibility detection.
theorem carry_update (M N x y t k b : Int)
    (hM : 0 ≤ M) (hN : M ≤ N) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (ht : 0 ≤ t) (hk : M ≤ N+k) (hb : 0 ≤ b) :
    (0 ≤ x+y+k ↔ 0 ≤ min N x+min N y+k) ∧
    min M (min (x+y+k) (2*t+b)) =
      min M (min (min N x+min N y+k) (2*min M t+b)) := by
  obtain ⟨hs, hc⟩ := clip_add_shift M N x y k hM hN hx hy hk
  refine ⟨hs, ?_⟩
  have htclip := clip_twice_bit M t b hM ht hb
  omega

-- The exact residue shift is -1, 0, or 1. The hypotheses express the
-- two previous residues, the lower one doubled, the demand residue, and
-- the new residual residue, all in [0,P). The numerator is a multiple of P.
theorem residue_shift_bounds (P u v e rho k : Int)
    (hP : 0 < P) (hu0 : 0 ≤ u) (hu : u < P)
    (hv0 : 0 ≤ v) (hv : v < P) (he0 : 0 ≤ e) (he : e < P)
    (hr0 : 0 ≤ rho) (hr : rho < P)
    (h : k*P = u+v-e-rho) : -1 ≤ k ∧ k ≤ 1 := by
  constructor
  · by_cases hn : -1 ≤ k
    · exact hn
    · have h2 : k ≤ -2 := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h2 (Int.le_of_lt hP)
      have hmul : (-2:Int)*P = -(2*P) := by omega
      rw [h, hmul] at hh
      omega
  · by_cases hn : k ≤ 1
    · exact hn
    · have h2 : 2 ≤ k := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h2 (Int.le_of_lt hP)
      rw [h] at hh
      omega

-- A zero demand never incurs the negative shift.
theorem zero_demand_shift (P u v rho k : Int)
    (hP : 0 < P) (hu : 0 ≤ u) (hv : 0 ≤ v) (hr : rho < P)
    (h : k*P = u+v-rho) : 0 ≤ k := by
  by_cases hn : 0 ≤ k
  · exact hn
  · have h2 : k ≤ -1 := by omega
    have hh := Int.mul_le_mul_of_nonneg_right h2 (Int.le_of_lt hP)
    have hmul : (-1:Int)*P = -P := by omega
    rw [h, hmul] at hh
    omega

-- Therefore the backward cap equal to the number of remaining positive
-- demands is valid (and needs no decrement at a zero demand).
theorem occupied_cap (M k : Int) (_hM : 0 ≤ M) (hk : -1 ≤ k) :
    M ≤ (M+1)+k := by omega

theorem empty_cap (M k : Int) (hk : 0 ≤ k) : M ≤ M+k := by omega

-- The update is monotone: a larger clipped low state cannot lose a feasible
-- continuation with an identical high-vector transition.
theorem carry_update_monotone (M x y t x' y' t' k b : Int)
    (hx : x ≤ x') (hy : y ≤ y') (ht : t ≤ t') :
    (0 ≤ x+y+k → 0 ≤ x'+y'+k) ∧
    min M (min (x+y+k) (2*t+b)) ≤
      min M (min (x'+y'+k) (2*t'+b)) := by omega

end ClippedMarker76

#print axioms ClippedMarker76.clip_add_shift
#print axioms ClippedMarker76.clip_twice_bit
#print axioms ClippedMarker76.clip_min
#print axioms ClippedMarker76.carry_update
#print axioms ClippedMarker76.residue_shift_bounds
#print axioms ClippedMarker76.zero_demand_shift
#print axioms ClippedMarker76.occupied_cap
#print axioms ClippedMarker76.empty_cap
#print axioms ClippedMarker76.carry_update_monotone
