import Lean

namespace IRDCS.H93

/-- A low-band row has exactly nine terms, so its tenth term is beyond 2000. -/
theorem low_successor_gt_223 (a d : Nat)
    (hd : d ≤ 222)
    (nine_hit_upper : 2000 < a + 9 * d) :
    223 < a + d := by
  omega

/-- Every row whose modulus is at least 223 has its second term above 223. -/
theorem middle_successor_gt_223 (a d : Nat)
    (ha : 1 ≤ a)
    (hd : 223 ≤ d) :
    223 < a + d := by
  omega

/-- In the H93/H94 modulus bands, every noninitial term exceeds 223. -/
theorem all_h93_successors_gt_223 (a d : Nat)
    (ha : 1 ≤ a)
    (hdlo : 201 ≤ d)
    (hdhi : d ≤ 629)
    (low_nine_hit : d ≤ 222 → 2000 < a + 9 * d) :
    223 < a + d := by
  by_cases h : d ≤ 222
  · exact low_successor_gt_223 a d h (low_nine_hit h)
  · have hd : 223 ≤ d := by omega
    exact middle_successor_gt_223 a d ha hd

/-- All starts are at most 500 when high-band rows have four terms. -/
theorem all_h93_starts_le_500 (a d : Nat)
    (ha : 1 ≤ a)
    (had : a ≤ d)
    (hdlo : 201 ≤ d)
    (hdhi : d ≤ 629)
    (high_four_hit : 501 ≤ d → a + 3 * d ≤ 2000) :
    a ≤ 500 := by
  by_cases h : d ≤ 500
  · omega
  · have hh : 501 ≤ d := by omega
    have hh4 := high_four_hit hh
    omega

end IRDCS.H93
