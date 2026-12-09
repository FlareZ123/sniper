import Std

namespace DirectionExcess5

set_option maxHeartbeats 500000

-- All variables here are natural-number cardinalities. Incidence and
-- finite-field arguments in the accompanying manuscript are separate.
theorem heavy_bounds (E P U r : Nat)
    (hr : 1 <= r) (hP : P = 23 + r) (hU : U <= 17)
    (hPU : U <= P) (hE : P - U <= E) :
    7 <= E /\ r + 6 <= E := by omega

theorem heavy_plane_counts (r n0 n1 n2 : Nat)
    (hr : 1 <= r) (hN : n0 + n1 + n2 = 17)
    (hW : 2 * n0 + n1 + r = 11) :
    n2 = 6 + r + n0 /\ 7 <= n2 := by omega

theorem multi_heavy_bound (h E : Nat) (hh : 0 < h)
    (hp : 14 * h <= h * E) : 14 <= E := by
  by_cases hn : 14 <= E
  · exact hn
  · have h13 : E <= 13 := by omega
    have hc : h * E <= h * 13 := Nat.mul_le_mul_left h h13
    rw [Nat.mul_comm h 13] at hc
    omega

theorem low_residue_excluded (E r : Nat)
    (hE : E <= 11) (hr : r + 6 = E) : r <= 5 := by omega

theorem single_heavy_profiles (E r n0 n1 : Nat)
    (hE : E <= 14) (hr : 1 <= r) (hr' : r <= 11)
    (hN : n0 + n1 + E = 17) (hW : 2 * n0 + n1 + r = 11)
    (hNoMix : n0 = 0 \/ n1 = 0)
    (hUnit : n1 = 0 \/ 6 <= r)
    (hSingleton : r = 1 -> E <= 11) :
    (E = 12 /\ r = 6 /\ n0 = 0 /\ n1 = 5) \/
    (E = 13 /\ r = 7 /\ n0 = 0 /\ n1 = 4) \/
    (E = 13 /\ r = 3 /\ n0 = 4 /\ n1 = 0) \/
    (E = 14 /\ r = 8 /\ n0 = 0 /\ n1 = 3) \/
    (E = 14 /\ r = 5 /\ n0 = 3 /\ n1 = 0) := by
  have hcase : E = 12 \/ E = 13 \/ E = 14 := by
    rcases hNoMix with h0 | h1
    · rcases hUnit with h1 | h6 <;> omega
    · have hnot : r ≠ 1 := by
        intro hr1
        have := hSingleton hr1
        omega
      omega
  rcases hcase with h12 | h13 | h14
  · left
    rcases hNoMix with h0 | h1
    · omega
    · have : r = 1 := by omega
      have := hSingleton this
      omega
  · right
    rcases hNoMix with h0 | h1
    · left; omega
    · right; left; omega
  · right; right; right
    rcases hNoMix with h0 | h1
    · left; omega
    · right; omega

theorem equality_excess_contradiction (h z e : Nat)
    (hh : h = 15) (hz : z <= 2) (he : e <= 12)
    (hrelation : e + z = 1 + h) : False := by omega

#print axioms heavy_bounds
#print axioms heavy_plane_counts
#print axioms multi_heavy_bound
#print axioms low_residue_excluded
#print axioms single_heavy_profiles
#print axioms equality_excess_contradiction
end DirectionExcess5
