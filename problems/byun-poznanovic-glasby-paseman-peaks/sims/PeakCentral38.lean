import Lean

/- Exact endpoint constants in the central upper-comparison estimate.
   For 0 <= t <= 8/13, g_l(t) = 2 t^l / (1 - t^l)^2 is bounded
   by g_3(8/13) when l=3, and by g_4(8/13) when l>=4. -/

theorem peak_g3_endpoint : 6 * 2249728 < 5 * 2839225 := by decide

theorem peak_g4_endpoint : 4 * 233971712 < 3 * 598536225 := by decide

/- The geometric threshold t=(r+1)/(2r-3) is at most 8/13
   from r=13 onward. -/
theorem peak_threshold_numerator {r : Nat} (hr : 13 <= r) :
    13 * (r + 1) <= 8 * (2 * r - 3) := by omega

/- The central row range k=r for a=1 is exactly 3r-3 <= m <= 3r-1. -/
theorem peak_central_row_lower {m r : Nat}
    (h : (m + 3) / 3 = r) : 3 * r <= m + 3 := by omega

theorem peak_central_row_upper {m r : Nat}
    (h : (m + 3) / 3 = r) : m + 3 < 3 * r + 3 := by omega
