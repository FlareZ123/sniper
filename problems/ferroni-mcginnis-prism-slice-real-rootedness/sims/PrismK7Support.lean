import Lean

namespace PrismK7

/-- Inclusion-exclusion support for the k=7 case: the weighted sum is at most 6. -/
def Support7 (m1 m2 m3 m4 m5 m6 : Nat) : Prop :=
  m1 + 2*m2 + 3*m3 + 4*m4 + 5*m5 + 6*m6 <= 6

theorem support7_m3_le_two {m1 m2 m3 m4 m5 m6 : Nat}
    (h : Support7 m1 m2 m3 m4 m5 m6) : m3 <= 2 := by
  dsimp [Support7] at h
  omega

theorem support7_high_count_le_one {m1 m2 m3 m4 m5 m6 : Nat}
    (h : Support7 m1 m2 m3 m4 m5 m6) : m4 + m5 + m6 <= 1 := by
  dsimp [Support7] at h
  omega

theorem support7_no_mixed_three_high {m1 m2 m3 m4 m5 m6 : Nat}
    (h : Support7 m1 m2 m3 m4 m5 m6) :
    m3 = 0 \/ m4 + m5 + m6 = 0 := by
  dsimp [Support7] at h
  omega

theorem support7_two_threes_force_rest_zero {m1 m2 m3 m4 m5 m6 : Nat}
    (h : Support7 m1 m2 m3 m4 m5 m6) (h3 : m3 = 2) :
    m1 = 0 /\ m2 = 0 /\ m4 = 0 /\ m5 = 0 /\ m6 = 0 := by
  dsimp [Support7] at h
  omega

end PrismK7


namespace PrismK7

/-- The three possible support strata used in the k=7 decomposition. -/
theorem support7_cases {m1 m2 m3 m4 m5 m6 : Nat}
    (h : Support7 m1 m2 m3 m4 m5 m6) :
    (m3 = 0 /\ m4 + m5 + m6 <= 1) \/
    (m3 = 1 /\ m4 + m5 + m6 = 0) \/
    (m3 = 2 /\ m1 = 0 /\ m2 = 0 /\ m4 = 0 /\ m5 = 0 /\ m6 = 0) := by
  dsimp [Support7] at h
  omega

end PrismK7
