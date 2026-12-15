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


/--
Exact rowwise quadratic interpolation. For K=2*X*Y-c^2-d^2, the
commutator is W=2*deltaX*deltaY-deltaC^2-deltaD^2. The formula keeps both
incident clip terms, including the corner terms at a bent connector.
-/
theorem row_area_interpolation_scaled
    (x0 x1 y0 y1 c0 c1 d0 d1 p q k0 k1 : Int)
    (hk0 : k0 = 2 * x0 * y0 - c0^2 - d0^2)
    (hk1 : k1 = 2 * x1 * y1 - c1^2 - d1^2) :
    2 * (q * x0 + p * (x1 - x0)) * (q * y0 + p * (y1 - y0))
      - (q * c0 + p * (c1 - c0))^2
      - (q * d0 + p * (d1 - d0))^2
    = q * (q - p) * k0 + q * p * k1
      - p * (q - p) * (2 * (x1 - x0) * (y1 - y0)
        - (c1 - c0)^2 - (d1 - d0)^2) := by
  rw [hk0, hk1]
  grind
