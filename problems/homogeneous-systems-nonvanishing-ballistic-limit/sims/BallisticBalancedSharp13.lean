import Std

namespace BallisticBalancedSharp13

-- Critical-wave amplitude modulation.  q=-W_x, D=|W_x| W_xx.
-- The reaction obeys R W (1-R W) - R^2 W(1-W) = R(1-R)W.
theorem amplitude_subsolution (R W q D c v Rp : Rat)
    (hR : 0 ≤ R) (hW : 0 ≤ W) (hq : 0 ≤ q)
    (hwave : D+W*(1-W) = c*q)
    (hspeed : v ≤ R*c) (hamp : Rp ≤ R*(1-R)) :
    Rp*W+v*R*q ≤ R*R*D+R*W*(1-R*W) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hamp hW
  have h2 := Rat.mul_le_mul_of_nonneg_right hspeed (Rat.mul_nonneg hR hq)
  have he := congrArg (fun x : Rat => R*R*x) hwave
  grind

-- Truncating a survival wave at mass 1-eta and renormalizing.
-- Multiplication by the positive denominator squared gives the exact margin.
theorem truncated_wave_margin (eta U q dq c : Rat)
    (he0 : 0 ≤ eta) (hU0 : 0 ≤ U) (_hU1 : U ≤ 1-eta)
    (hwave : U*(1-U) ≤ c*q-q*q*dq) :
    U*(1-eta-U) ≤ c*q-q*q*dq := by
  have h1 := Rat.mul_nonneg he0 hU0
  grind

-- The rank-linear exponential tail q=k U admits a strict speed margin.
theorem linear_tail_margin (U k c e : Rat)
    (hU : 0 ≤ U) (_hk : 0 ≤ k)
    (hmargin : e*k ≤ c*k-1+(1-k*k*k)*U) :
    U*(1-U)+e*(k*U) ≤ c*(k*U)-(k*U)*(k*U)*k := by
  have h := Rat.mul_le_mul_of_nonneg_right hmargin hU
  grind

-- Product Taylor identity for the two local density factors.
theorem product_taylor (f fp s t es et : Rat) :
    (f+s*fp+es)*(f+t*fp+et) =
      f*f+(s+t)*f*fp+s*t*fp*fp+es*(f+t*fp+et)+et*(f+s*fp) := by
  grind

-- Exact cancellation in the balanced regime I_plus=I_minus.
theorem balanced_cancellation (delta I Hp Hm f fp : Rat) :
    -(1+delta)*(I*f*f-Hp*f*fp)+(1-delta)*(I*f*f+Hm*f*fp) =
      (Hp+Hm)*f*fp+delta*(Hp-Hm)*f*fp-2*delta*I*f*f := by
  grind

-- Convert normalized differential wave inequality to the discrete-scale one,
-- using f=eps*w and fp=eps^2*wp, delta=a*eps^3.
theorem scale_margin (a eps w wp C u : Rat)
    (ha : 0 ≤ a) (he : 0 ≤ eps)
    (hw : u*(1-u) ≤ C*w+w*wp) :
    a*eps*eps*eps*(-u*(1-u))+a*(eps*w)*(eps*eps*wp) ≥
      -(C*a*eps*eps)*(eps*w) := by
  have h0 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg ha he) he) he
  have h := Rat.mul_le_mul_of_nonneg_left hw h0
  grind

-- An O(relative) density error is absorbed by the available speed margin.
theorem absorb_error (F T target f Cscale err v lower : Rat)
    (hf : 0 ≤ f) (hT : F-(Cscale+err)*f ≤ T)
    (hdiff : lower*v*f ≤ F-target) (hmargin : Cscale+err ≤ lower*v) :
    target ≤ T := by
  have h := Rat.mul_le_mul_of_nonneg_right hmargin hf
  grind

end BallisticBalancedSharp13

#print axioms BallisticBalancedSharp13.amplitude_subsolution
#print axioms BallisticBalancedSharp13.truncated_wave_margin
#print axioms BallisticBalancedSharp13.linear_tail_margin
#print axioms BallisticBalancedSharp13.product_taylor
#print axioms BallisticBalancedSharp13.balanced_cancellation
#print axioms BallisticBalancedSharp13.scale_margin
#print axioms BallisticBalancedSharp13.absorb_error
