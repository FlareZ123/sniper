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

-- A zero pencil has total multiplicity eleven; with weights at most
-- two it must contain a unit. The geometric dependency then forces all units.
theorem odd_pencil_unit (n1 n2 : Nat) (hs : n1 + 2 * n2 = 11) :
    0 < n1 := by omega

theorem single_heavy_profile (E r n0 n1 : Nat)
    (hr : 1 <= r) (hr' : r <= 11)
    (hN : n0 + n1 + E = 17) (hW : 2 * n0 + n1 + r = 11)
    (hNoEmpty : n0 = 0) (hUnit : n1 = 0 \/ 6 <= r) :
    12 <= E /\ E <= 17 /\ r = E - 6 /\ n1 = 17 - E := by omega

-- The profile cap in any white chart of a maximal partial spread.
theorem white_chart_cap (P w : Nat) (hp : P + w = 17) (hw : w <= 5) :
    18 - P <= 6 := by omega

theorem exclusive_split_cap (c nA nB : Nat)
    (hc : c <= 5) (ha : 6 <= nA) (hb : 6 <= nB)
    (hca : nA <= 6) (hcb : nB <= 6) (hcover : 17 - c <= nA + nB) :
    c = 5 /\ nA = 6 /\ nB = 6 := by omega

theorem equality_excess_contradiction (h z e : Nat)
    (hh : h = 15) (hz : z <= 2) (he : e <= 12)
    (hrelation : e + z = 1 + h) : False := by omega

#print axioms heavy_bounds
#print axioms heavy_plane_counts
#print axioms multi_heavy_bound
#print axioms low_residue_excluded
#print axioms odd_pencil_unit
#print axioms single_heavy_profile
#print axioms white_chart_cap
#print axioms exclusive_split_cap
#print axioms equality_excess_contradiction
end DirectionExcess5
