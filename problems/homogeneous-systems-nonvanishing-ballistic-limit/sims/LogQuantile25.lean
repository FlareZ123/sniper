import Std

namespace LogQuantile25

-- The mass at minus infinity is conserved under the balanced OR/AND rule.
theorem defect_mass (alpha : Rat) :
    (alpha*alpha + (2*alpha-alpha*alpha))/2 = alpha := by grind

-- H/(u-alpha) is the derivative of the logarithmic rank term.
-- These identities and inequalities are the division-free derivative core:
-- Q'=(H+t*c*s)/s, Q''=-H/s^2; f=s/(H+t*c*s),
-- and |(log f)'|=H/(H+t*c*s)^2 <= 1/H.
theorem derivative_core (H t c s : Rat) (hH : 0 < H)
    (ht : 0 <= t) (hc : 0 <= c) (hs : 0 < s) (hs1 : s <= 1) :
    0 < H+t*c*s ∧ H*s <= H+t*c*s ∧
      H*H <= (H+t*c*s)*(H+t*c*s) := by
  have htc := Rat.mul_nonneg ht hc
  have hq := Rat.mul_nonneg htc (show 0 <= s by grind)
  have hd : H <= H+t*c*s := by grind
  have hp : 0 <= H+t*c*s := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hs1 (show 0 <= H by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left hd (show 0 <= H by grind)
  have h3 := Rat.mul_le_mul_of_nonneg_right hd hp
  grind

-- Upper clipping at CDF=1 can only improve the one-sided upper estimate;
-- it cannot increase distance from the reference rank in [0,1].
theorem upper_clip (x u : Rat) (hu : u <= 1) :
    min 1 x-u <= x-u ∧
      min 1 x-u <= max (x-u) (u-x) ∧
      u-min 1 x <= max (x-u) (u-x) := by
  grind

-- This is the exact balanced-sign CDF polynomial, for arbitrary absolute
-- rank u, including nonzero conserved atoms at minus infinity.
theorem balanced_expansion (u X Y : Rat) :
    (X*X+2*Y-Y*Y)/2 =
    u+u*(X-u)+(1-u)*(Y-u)+((X-u)*(X-u)-(Y-u)*(Y-u))/2 := by grind

-- One-sided linear increments, a square error, and an independent
-- small-gap crossing error suffice for the actual CDF comparison.
theorem cdf_upper (u X Y f S T e q cross : Rat)
    (hu0 : 0 <= u) (hu1 : u <= 1)
    (hx : X-u <= f*(S+e)) (hy : Y-u <= f*(T+e))
    (hq : (X-u)*(X-u) <= q) :
    (X*X+2*Y-Y*Y)/2 + cross <=
      u+f*(u*S+(1-u)*T+e)+q/2+cross := by
  have hx' := Rat.mul_le_mul_of_nonneg_left hx hu0
  have hy' := Rat.mul_le_mul_of_nonneg_left hy (show 0 <= 1-u by grind)
  have hy2 : 0 <= (Y-u)*(Y-u) := by
    by_cases h : 0 <= Y-u
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= u-Y := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  rw [balanced_expansion u X Y]
  grind

-- The two comparison terms: correction-at-R excess is at most eps/4;
-- derivative and squared-window errors consume at most eps/2.
theorem strict_margin (u f a b bR eps err E out : Rat)
    (hu0 : 0 <= u) (hu1 : u <= 1) (hf : 0 <= f)
    (hbr : bR-b <= eps/4) (he : err <= eps/2) (heps : 0 <= eps)
    (hv : E <= a*u-b*(1-u)-eps)
    (hout : out <= u+f*(E-a*u+bR*(1-u)+err)) :
    out <= u-f*eps/4 := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hbr (show 0 <= 1-u by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_left (show 1-u <= 1 by grind) (show 0 <= eps/4 by grind)
  have h3 : E-a*u+bR*(1-u)+err <= -eps/4 := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hf
  grind

-- The atom at minus infinity changes the rank domain, not the limiting
-- speed. Conditional finite rank w has absolute rank alpha+(1-alpha)w.
theorem conditional_velocity (alpha w a b : Rat) :
    (1-alpha)*(a*w-b*(1-w))+alpha*a =
      a*(alpha+(1-alpha)*w)-b*(1-(alpha+(1-alpha)*w)) := by grind

-- Quantitative H choice: if H >= 24 D^2/eps then the derivative bound
-- 3 D^2/H and quadratic bound 9 D^2/H together cost at most eps/2.
-- Division-free form makes the positivity assumptions explicit.
theorem quantitative_budget (H D eps : Rat)
    (_hH : 0 < H) (_hD : 0 <= D) (_heps : 0 < eps)
    (h : 24*D*D <= H*eps) :
    3*D*D + 9*D*D <= H*(eps/2) := by grind

-- Semantic bridge for any order-preserving CDF recursion (the domain X
-- is arbitrary, so the abstract induction does not require rational x).
theorem lower_barrier_induction {X : Type} (T : (X -> Rat) -> X -> Rat)
    (mono : ∀ F G : X -> Rat, (∀ x, F x <= G x) -> ∀ x, T F x <= T G x)
    (actual ref : Nat -> X -> Rat)
    (initial : ∀ x, actual 0 x <= ref 0 x)
    (step : ∀ n x, actual (n+1) x = T (actual n) x)
    (barrier : ∀ n x, T (ref n) x <= ref (n+1) x) :
    ∀ n x, actual n x <= ref n x := by
  intro n
  induction n with
  | zero => exact initial
  | succ n ih =>
    intro x
    rw [step]
    exact Rat.le_trans (mono (actual n) (ref n) ih x) (barrier n x)

end LogQuantile25

#print axioms LogQuantile25.defect_mass
#print axioms LogQuantile25.derivative_core
#print axioms LogQuantile25.upper_clip
#print axioms LogQuantile25.balanced_expansion
#print axioms LogQuantile25.cdf_upper
#print axioms LogQuantile25.strict_margin
#print axioms LogQuantile25.conditional_velocity
#print axioms LogQuantile25.quantitative_budget

#print axioms LogQuantile25.lower_barrier_induction
