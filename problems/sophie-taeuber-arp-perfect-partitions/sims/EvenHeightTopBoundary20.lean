-- Replayed by the default-branch-registered push workflow.
import Init
import Lean.Elab.Tactic.Omega

/--
The top-cell area in a wedge corridor is `K = X * Y2 - c^2`, where
`X = z(i-1)-z(i)` and `Y2 = z(i-1)+z(i)-2*q_top(i)` is twice the
effective top height. This is the exact polarization identity for two
actual charts; no hybrid chart is introduced.
-/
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

/--
Once the adjacent top-slope difference is zero, a strict unit bound on the
remaining effective-height difference identifies the top slope with the
internal top-row cut. The hypotheses are integer statements: `ePrev,e` are
odd-part differences in `z`, and `f` is the difference in `q_top`.
-/
theorem top_slope_matches_internal (ePrev e f : Int)
    (h_same : ePrev = e)
    (hlo : -2 < ePrev + e - 2 * f)
    (hhi : ePrev + e - 2 * f < 2) :
    e = f := by
  omega


/--
The exact quadratic interpolation identity. If the endpoint values are
a,b and the midpoint Jensen deficit is w/4, then the value at p/q
(obtained from a + (b-a+w)t - w*t^2) has the numerator below.
This is the algebraic form of the one-sided midpoint commutator.
-/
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


/-- The quadratic weight t(1-t) is at least 3/16 on [1/4,3/4]. -/
theorem near_midpoint_weight_lower_bound (p q : Int)
    (hq : 0 < q) (hlo : q <= 4 * p) (hhi : 4 * p <= 3 * q) :
    3 * q^2 <= 16 * p * (q - p) := by
  have h1 : 0 <= 4 * p - q := by omega
  have h2 : 0 <= 3 * q - 4 * p := by omega
  have hprod : 0 <= (4 * p - q) * (3 * q - 4 * p) := mul_nonneg h1 h2
  nlinarith

/--
A cap-matched interpolation in [1/4,3/4] cannot keep the bottom row in
[A,A+D] once its midpoint commutator is at least 4A/H^2 and A/H^2>4D/3.
All denominators are cleared; Q0,Q1,Q are integer-scaled area numerators.
-/
theorem near_midpoint_interpolation_below_band
    (A D H p q Q0 Q1 w Q : Int)
    (hq : 0 < q)
    (hlo : q <= 4 * p)
    (hhi : 4 * p <= 3 * q)
    (hA : 0 < A)
    (hD : 0 <= D)
    (hH : 0 < H)
    (hW : 4 * A <= H^2 * w)
    (hQ0 : Q0 <= A + D)
    (hQ1 : Q1 <= A + D)
    (hinterp : q^2 * Q = q * (q - p) * Q0 + q * p * Q1 - p * (q - p) * w)
    (hlarge : 4 * D * H^2 < 3 * A) :
    H^2 * q^2 * Q < H^2 * q^2 * A := by
  have hwgt := near_midpoint_weight_lower_bound p q hq hlo hhi
  have hp0 : 0 <= p := by omega
  have hqp0 : 0 <= q - p := by omega
  have hchord : q * (q - p) * Q0 + q * p * Q1 <= q^2 * (A + D) := by
    nlinarith
  have hpen : 4 * H^2 * (p * (q - p) * w) >= 3 * q^2 * A := by
    nlinarith [hwgt, hW]
  nlinarith [hinterp, hchord, hpen, hlarge]


/--
If a quadratic row interpolant stays within defect D and has positive
commutator w, its rational parameter must lie close to one endpoint.
The two disjuncts correspond to t near 0 or t near 1.
-/
theorem rowwise_parameter_near_endpoint (p q w D : Int)
    (hq : 0 < q) (hp0 : 0 <= p) (hpq : p <= q)
    (hw : 0 < w)
    (hdefect : p * (q - p) * w <= q^2 * D) :
    p * w <= 2 * q * D \/ (q - p) * w <= 2 * q * D := by
  by_cases hmid : 2 * p <= q
  · left
    nlinarith
  · right
    have hmid' : q <= 2 * p := by omega
    nlinarith


/-- The adjacent pair-sums recover the second difference and the center. -/
theorem second_difference_from_adjacent_sums (ePrev e eNext : Int) :
    eNext - 2 * e + ePrev
      = (ePrev + e) + (e + eNext) - 4 * e := by
  omega
