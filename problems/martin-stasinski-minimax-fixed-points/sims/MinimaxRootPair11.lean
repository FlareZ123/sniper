import Std

/-! Exact algebraic cores for the paired exponential-rate construction.
The analytic inverse, coefficient estimates and asymptotic probability
arguments are separate prose obligations. -/
namespace MinimaxRootPair11

/-- The actual map `H ∘ K ∘ D ∘ Hinv ∘ D`, where `D` is the
complement on the unit interval. The domain can be the interval subtype. -/
def smoothed {X : Type} (D H Hinv K : X → X) (x : X) : X :=
  H (K (D (Hinv (D x))))

/-- Literal two-fold complemented composition, not a surrogate equation. -/
theorem smoothed_involutive {X : Type} (D H Hinv K : X → X)
    (hD : ∀ x, D (D x) = x)
    (hH : ∀ x, Hinv (H x) = x)
    (hHi : ∀ x, H (Hinv x) = x)
    (hK : ∀ x, D (K (D (K x))) = x) (x : X) :
    D (smoothed D H Hinv K (D (smoothed D H Hinv K x))) = x := by
  have hK' (y : X) : K (D (K y)) = D y := by
    have e := congrArg D (hK y)
    simpa only [hD] using e
  simp only [smoothed,hD,hH,hK',hHi]

/-- Baseline geometric map parametrized by its pole rather than its mass. -/
def poleMap (t v : Rat) : Rat := (t-1)*v/(t-v)

def K (q v : Rat) : Rat := q*v/(1-(1-q)*v)

theorem pole_param (t v : Rat) (ht : 1<t) (hv : v<t) :
    K (1-1/t) v = poleMap t v := by
  have ht0 : t ≠ 0 := by grind
  have htv : t-v ≠ 0 := by grind
  have e1 : 1-1/t=(t-1)/t := by grind
  have e2 : 1-(1-(1-1/t))*v=(t-v)/t := by grind
  unfold K poleMap
  rw [e2,e1]
  grind

/-- Strict analytic-radius room for the direct single-geometric smoothing.
The exact limiting outer radius is poleMap tau rho. -/
theorem radius_window (r t : Rat) (hr : 1<r) (hrt : r<t) :
    t+1 < poleMap t r ↔ t < 2*r-1 := by
  unfold poleMap
  rw [Rat.lt_div_iff (by grind : 0<t-r)]
  have ht : 0<t := by grind
  have e : (t-1)*r = (t+1)*(t-r)+t*(2*r-1-t) := by grind
  rw [e]
  constructor
  · intro h
    have hh : 0 < t*(2*r-1-t) := by grind
    have hm : t*0 < t*(2*r-1-t) := by simpa using hh
    have hh' := (Rat.mul_lt_mul_left ht).mp hm
    grind
  · intro h
    have hh : 0 < 2*r-1-t := by grind
    have hm := Rat.mul_pos ht hh
    grind

theorem poleMap_gt_one (t v : Rat) (hv : 1<v) (hvt : v<t) :
    1 < poleMap t v := by
  unfold poleMap
  rw [Rat.lt_div_iff (by grind : 0<t-v)]
  have ht : 0<t := by grind
  have h := Rat.mul_pos ht (by grind : 0<v-1)
  grind

/-- At a down-crossing of a normalized nondecreasing cumulative cost,
its overshoot is less than c/n. This is the scalar core of the
cluster-interval result for monotone survival tails. -/
theorem crossing_bound (n a b c : Rat) (hn : 0<n) (_hc : 0≤c)
    (hab : a≤b) (hup : c*n≤a) (hdown : b<c*(n+1)) :
    c≤a/n ∧ a/n<c+c/n := by
  have hn0 : n≠0 := by grind
  constructor
  · by_cases ha : a/n<c
    · have h' := (Rat.div_lt_iff hn).mp ha
      grind
    · grind
  · rw [Rat.div_lt_iff hn]
    have he : (c+c/n)*n=c*(n+1) := by grind
    rw [he]
    grind

/-- A bounded increment of the cumulative negative-log mass forces a
small normalized upward crossing. Used for the mass-root cluster set. -/
theorem upcrossing_bound (n a b c C : Rat) (hn : 0<n) (hc : 0≤c)
    (hstep : b≤a+C) (hlo : a≤c*n) (hhi : c*(n+1)≤b) :
    c≤b/(n+1) ∧ b/(n+1)≤c+C/(n+1) := by
  have hn1 : 0<n+1 := by grind
  have hn0 : n+1≠0 := by grind
  constructor
  · by_cases h : b/(n+1)<c
    · have h' := (Rat.div_lt_iff hn1).mp h
      grind
    · grind
  · by_cases h : c+C/(n+1)<b/(n+1)
    · have h' := (Rat.lt_div_iff hn1).mp h
      have he : (c+C/(n+1))*(n+1)=c*(n+1)+C := by grind
      rw [he] at h'
      grind
    · grind

#print axioms smoothed_involutive
#print axioms pole_param
#print axioms radius_window
#print axioms poleMap_gt_one
#print axioms crossing_bound
#print axioms upcrossing_bound
end MinimaxRootPair11
