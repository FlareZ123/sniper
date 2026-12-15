import Init
import Lean.Elab.Tactic.Omega

/-- Exact polarization of the top-cell area K = X*Y2-c^2. -/
theorem top_area_polarization (x xt y2 yt2 c ct k kt : Int)
    (hk : k = x * y2 - c^2)
    (hkt : kt = xt * yt2 - ct^2) :
    (x + xt) * (y2 - yt2) + (y2 + yt2) * (x - xt)
      = 2 * ((k - kt) + (c + ct) * (c - ct)) := by
  rw [hk, hkt]
  grind

/-- A difference of integer top slopes smaller than one must vanish. -/
theorem top_slope_difference_rounds (ePrev e : Int)
    (hlo : -1 < ePrev - e) (hhi : ePrev - e < 1) :
    ePrev = e := by
  omega

/-- Adjacent-slope equality plus a strict unit bound identifies the cut. -/
theorem top_slope_matches_internal (ePrev e f : Int)
    (h_same : ePrev = e)
    (hlo : -2 < ePrev + e - 2 * f)
    (hhi : ePrev + e - 2 * f < 2) :
    e = f := by
  omega

/-- Exact integer-scaled quadratic interpolation / midpoint commutator. -/
theorem quadratic_interpolation_scaled (a b w p q : Int) :
    q^2 * a + p * q * (b - a + w) - p^2 * w
      = q * (q - p) * a + q * p * b - p * (q - p) * w := by
  grind
