import Lean

/-- Cross-multiplied log-concavity of the three ranks at a weak hyperstar. -/
def lcGap (k r q u v w : Int) : Int :=
  (k+1)*(r+1)*(r*q+k*u+v)^2 -
  r*(k*(r+1)*q+k*(k-1)*u+2*(k-1)*v+w)*((r-1)*q+(k+1)*u)

/-- Positive-coefficient identity after replacing W by its upper bound kQ. -/
theorem weakStarGapIdentity (k r q u v w : Int) :
  lcGap k r q u v w =
  q^2*(r^3+r^2+2*r*k) + q*u*(2*r^2*k+r*k*(k-1)) +
  q*v*(4*r^2+4*r*k) + u^2*(r*k^2+r*k+k^3+k^2) +
  u*v*(2*r*k+2*r+2*k^2+2*k) + v^2*(r+1)*(k+1) +
  r*(k*q-w)*((r-1)*q+(k+1)*u) := by
  unfold lcGap
  grind

/-- The gap is strictly positive, without needing bounds on U,V other than nonnegativity. -/
theorem weakStarGapPositive (k r q u v w : Int)
  (hk : 1 <= k) (hr : 1 <= r) (hq : 0 < q)
  (hu : 0 <= u) (hv : 0 <= v) (hw : w <= k*q) :
  0 < lcGap k r q u v w := by
  have hk0 : 0 <= k := by omega
  have hr0 : 0 <= r := by omega
  have hk1 : 0 <= k-1 := by omega
  have hr1 : 0 <= r-1 := by omega
  have hq0 : 0 <= q := by omega
  have hp : 0 < q^2*(r^3+r^2+2*r*k) := by
    have h1 : 0 < r^3 := Int.pow_pos (by omega)
    have h2 : 0 <= r^2 := Int.pow_nonneg hr0
    have h3 : 0 <= 2*r*k := Int.mul_nonneg (Int.mul_nonneg (by decide) hr0) hk0
    exact Int.mul_pos (Int.pow_pos hq) (by omega)
  have hqu : 0 <= q*u*(2*r^2*k+r*k*(k-1)) := by
    have h1 : 0 <= 2*r^2*k := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hr0)) hk0
    have h2 : 0 <= r*k*(k-1) := Int.mul_nonneg (Int.mul_nonneg hr0 hk0) hk1
    exact Int.mul_nonneg (Int.mul_nonneg hq0 hu) (by omega)
  have hqv : 0 <= q*v*(4*r^2+4*r*k) := by
    have h1 : 0 <= 4*r^2 := Int.mul_nonneg (Int.mul_nonneg (by decide) (Int.pow_nonneg hr0)) hk0
    have h2 : 0 <= 4*r*k := Int.mul_nonneg (Int.mul_nonneg (by decide) hr0) hk0
    exact Int.mul_nonneg (Int.mul_nonneg hq0 hv) (by omega)
  have huu : 0 <= u^2*(r*k^2+r*k+k^3+k^2) := by
    have h1 : 0 <= r*k^2 := Int.mul_nonneg hr0 (Int.pow_nonneg hk0)
    have h2 : 0 <= r*k := Int.mul_nonneg hr0 hk0
    have h3 : 0 <= k^3 := Int.pow_nonneg hk0
    have h4 : 0 <= k^2 := Int.pow_nonneg hk0
    exact Int.mul_nonneg (Int.pow_nonneg hu) (by omega)
  have huv : 0 <= u*v*(2*r*k+2*r+2*k^2+2*k) := by
    have h1 : 0 <= 2*r*k := Int.mul_nonneg (Int.mul_nonneg (by decide) hr0) hk0
    have h2 : 0 <= 2*r := Int.mul_nonneg (by decide) hr0
    have h3 : 0 <= 2*k^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hk0)
    have h4 : 0 <= 2*k := Int.mul_nonneg (by decide) hk0
    exact Int.mul_nonneg (Int.mul_nonneg hu hv) (by omega)
  have hvv : 0 <= v^2*(r+1)*(k+1) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.pow_nonneg hv) (by omega)) (by omega)
  have ht : 0 <= r*(k*q-w)*((r-1)*q+(k+1)*u) := by
    have h1 : 0 <= (r-1)*q := Int.mul_nonneg hr1 hq0
    have h2 : 0 <= (k+1)*u := Int.mul_nonneg (by omega) hu
    exact Int.mul_nonneg (Int.mul_nonneg hr0 (by omega)) (by omega)
  rw [weakStarGapIdentity]
  omega

/-- Exact conversion of scaled rank formulas to the cross-multiplied gap. -/
theorem weakStarRankGap (k r q u v w a b c : Int)
  (ha : r*a = r*q+k*u+v)
  (hb : r*(r+1)*b = k*(r+1)*q+k*(k-1)*u+2*(k-1)*v+w)
  (hc : (k+1)*c = (r-1)*q+(k+1)*u) :
  lcGap k r q u v w = r^2*(r+1)*(k+1)*(a^2-b*c) := by
  unfold lcGap
  rw [<- ha, <- hb, <- hc]
  grind

/-- If the moment bound holds, the original coefficients are strictly log-concave. -/
theorem weakStarLogConcave (k r q u v w a b c : Int)
  (hk : 1 <= k) (hr : 1 <= r) (hq : 0 < q)
  (hu : 0 <= u) (hv : 0 <= v) (hw : w <= k*q)
  (ha : r*a = r*q+k*u+v)
  (hb : r*(r+1)*b = k*(r+1)*q+k*(k-1)*u+2*(k-1)*v+w)
  (hc : (k+1)*c = (r-1)*q+(k+1)*u) : b*c < a^2 := by
  have h := weakStarGapPositive k r q u v w hk hr hq hu hv hw
  rw [weakStarRankGap k r q u v w a b c ha hb hc] at h
  have hcoef : 0 < r^2*(r+1)*(k+1) :=
    Int.mul_pos (Int.mul_pos (Int.pow_pos (by omega)) (by omega)) (by omega)
  by_cases hneg : b*c < a^2
  · exact hneg
  · exfalso
    have hnon : a^2-b*c <= 0 := by omega
    have := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hcoef) hnon
    omega

#print axioms weakStarGapIdentity
#print axioms weakStarGapPositive
#print axioms weakStarRankGap
#print axioms weakStarLogConcave
