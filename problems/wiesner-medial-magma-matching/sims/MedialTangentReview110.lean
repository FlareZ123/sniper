import Std

/-! Independent algebraic core of A110's Review A.
    No analytic limit, spectral or measure-theory assertion is encoded here.
    All statements are exact universally quantified rational inequalities. -/
namespace MedialTangentReview110

-- The bootstrap's polynomial is nonincreasing on [1/2,1].
theorem bootstrap_mono (g s : Rat) (hg : 1/2 ≤ g) (hgs : g ≤ s)
    (hs : s ≤ 1) : s*(1-s)*(1-s) ≤ g*(1-g)*(1-g) := by
  have ha : 0 ≤ 1-g := by grind
  have hb : 0 ≤ 1-s := by grind
  have h₁ := Rat.mul_nonneg (show 0 ≤ 1/2-(1-g) by grind) ha
  have h₂ := Rat.mul_nonneg (show 0 ≤ 1/2-(1-s) by grind) hb
  have h₃ := Rat.mul_nonneg (show 0 ≤ 1/2-(1-g) by grind) hb
  have h₄ : 0 ≤ (1-g)+(1-s)-(1-g)*(1-g)-(1-g)*(1-s)-(1-s)*(1-s) := by grind
  have h₅ := Rat.mul_nonneg (show 0 ≤ s-g by grind) h₄
  have hid : g*(1-g)*(1-g)-s*(1-s)*(1-s) =
      (s-g)*((1-g)+(1-s)-(1-g)*(1-g)-(1-g)*(1-s)-(1-s)*(1-s)) := by grind
  grind

-- A division-free form of the fixed positive increment in the iteration.
theorem bootstrap_increment (g s k e : Rat) (hg : 1/2 ≤ g) (hgs : g ≤ s)
    (hs : s ≤ 1) (he : 0 ≤ e) (hk : g*(1-g)*(1-g)+e ≤ k) :
    (s+e)*(1-s)*(1-s) ≤ k := by
  have hm := bootstrap_mono g s hg hgs hs
  have hn : 0 ≤ 1-s := by grind
  have h₁ := Rat.mul_nonneg hn (show 0 ≤ s by grind)
  have h₂ : (1-s)*(1-s) ≤ 1 := by grind
  have h₃ := Rat.mul_nonneg he (show 0 ≤ 1-(1-s)*(1-s) by grind)
  have hid : (s+e)*(1-s)*(1-s) = s*(1-s)*(1-s)+e*(1-s)*(1-s) := by grind
  grind

-- This strengthens A50's slope >= 1: the expansion in q is exact.
-- q=(1-t)/(1-H(v)) and s=v*q^2 on the uncapped branch.
theorem reverse_threshold_factor (v q : Rat) (hv : 1/2 ≤ v) (hq : 1 ≤ q) :
    q*(1-v*q*q) + (3*v-1)*(q-1) ≤ 1-v := by
  have hv0 : 0 ≤ v := by grind
  have hq0 : 0 ≤ q-1 := by grind
  have hq2 := Rat.mul_nonneg hq0 hq0
  have hp : 0 ≤ q+2 := by grind
  have hprod := Rat.mul_nonneg (Rat.mul_nonneg hv0 hq2) hp
  have hid : (1-v) - (q*(1-v*q*q)+(3*v-1)*(q-1)) = v*(q-1)*(q-1)*(q+2) := by grind
  have hid2 : v*(q-1)*(q-1)*(q+2) = (v*((q-1)*(q-1)))*(q+2) := by grind
  grind

theorem reverse_threshold_slope_one (v q : Rat) (hv : 1/2 ≤ v) (hq : 1 ≤ q) :
    q*(1-v*q*q) ≤ (2-q)*(1-v) := by
  have h := reverse_threshold_factor v q hv hq
  have hp := Rat.mul_nonneg (show 0 ≤ 4*v-2 by grind) (show 0 ≤ q-1 by grind)
  have hid : (2-q)*(1-v) = (1-v)-(1-v)*(q-1) := by grind
  grind

-- Polynomial lower bound used in the symmetric layer-cake integral.
theorem layer_cake_coefficient (h d : Rat) (hh : 0 ≤ h) (hh' : h ≤ 1/4)
    (hd : 0 ≤ d) (hd' : d ≤ h) : 5/3 ≤ 2*(1-2*(h*h+d*d/3)) := by
  have h₁ := Rat.mul_nonneg hh (show 0 ≤ 1/4-h by grind)
  have hdq : d ≤ 1/4 := by grind
  have h₂ := Rat.mul_nonneg hd (show 0 ≤ 1/4-d by grind)
  have hsq : h*h ≤ 1/16 := by grind
  have dsq : d*d ≤ 1/16 := by grind
  grind

-- Exact charge-profile gate completion; larger activation indices only add
-- nonnegative terms when all newly gated ordinary scores vanish.
theorem pure_charge_gate (w r z : Rat) (hw : 0 ≤ w) (hwr : w ≤ 2*r)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) : 0 ≤ 2*r*w*z-(w*z)*(w*z) := by
  have hp := Rat.mul_nonneg hw (show 0 ≤ 1-z by grind)
  have hb : 0 ≤ 2*r-w*z := by grind
  have h := Rat.mul_nonneg (Rat.mul_nonneg hw hz) hb
  have hid : 2*r*w*z-(w*z)*(w*z) = (w*z)*(2*r-w*z) := by grind
  grind

-- A quadratic with nonpositive quadratic coefficient is at least its chord.
theorem concave_charge_endpoints (a b c t u : Rat) (ha : a ≤ 0)
    (ht : 0 ≤ t) (ht' : t ≤ 1) (hu : 0 ≤ u) :
    (1-t)*c+t*(a*u*u+b*u+c) ≤ a*(t*u)*(t*u)+b*(t*u)+c := by
  have h₁ := Rat.mul_nonneg (show 0 ≤ -a by grind) ht
  have h₂ := Rat.mul_nonneg h₁ (show 0 ≤ 1-t by grind)
  have h₃ := Rat.mul_nonneg h₂ (Rat.mul_nonneg hu hu)
  have hid : (a*(t*u)*(t*u)+b*(t*u)+c)-((1-t)*c+t*(a*u*u+b*u+c)) =
     ((-a)*t*(1-t))*(u*u) := by grind
  grind

-- With a nonnegative multiplier the lower tangent to a convex square is valid.
theorem convex_square_tangent (a b k : Rat) (hk : 0 ≤ k) :
    a+k*a*a+(1+2*k*a)*(b-a) ≤ b+k*b*b := by
  have h₁ : 0 ≤ (b-a)*(b-a) := by
    rcases (Rat.le_total : a ≤ b ∨ b ≤ a) with h | h
    · exact Rat.mul_nonneg (by grind) (by grind)
    · have h₀ := Rat.mul_nonneg (show 0 ≤ a-b by grind) (show 0 ≤ a-b by grind)
      have hid : (b-a)*(b-a) = (a-b)*(a-b) := by grind
      grind
  have hp := Rat.mul_nonneg hk h₁
  have hid : b+k*b*b-(a+k*a*a+(1+2*k*a)*(b-a)) = k*((b-a)*(b-a)) := by grind
  grind

-- The two endpoint comparisons imply every interpolated comparison strictly.
theorem affine_strict_cover (g0 g1 t : Rat) (hg0 : 0 < g0) (hg1 : 0 < g1)
    (ht : 0 ≤ t) (ht' : t ≤ 1) : 0 < (1-t)*g0+t*g1 := by
  by_cases he : t=0
  · grind
  · have htpos : 0 < t := by grind
    have hp := Rat.mul_pos htpos hg1
    have hn := Rat.mul_nonneg (show 0 ≤ 1-t by grind) (show 0 ≤ g0 by grind)
    grind

#print axioms bootstrap_mono
#print axioms bootstrap_increment
#print axioms reverse_threshold_factor
#print axioms reverse_threshold_slope_one
#print axioms layer_cake_coefficient
#print axioms pure_charge_gate
#print axioms concave_charge_endpoints
#print axioms convex_square_tangent
#print axioms affine_strict_cover
end MedialTangentReview110
