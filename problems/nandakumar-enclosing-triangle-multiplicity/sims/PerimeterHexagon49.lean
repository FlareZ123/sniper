import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace PerimeterHexagon49

/-- Numerator of ell after putting q=(1-U*p)/(U+p). -/
def ellNum (U p : Rat) := U*p*(1-p^2)*(U+p)-p*(1-U*p)*(1+p^2)

/-- The polynomial numerator used in the one-peak projection lemma. -/
def N0 (U p : Rat) :=
  U*(U^2-3)*(U^2+1)+p*(3*U^4+2*U^2-1)
    +U*p^2*(2*U^4-4*U^2-2)+4*U^4*p^3

/-- Exact cross-multiplied form of
2*ell*k*p - h*(1-k^2*p^2) = 2*U*p^2*N0/((U+p)(1+U^2)^2(1+p^2)),
where q=(1-U*p)/(U+p), k=2U^2/(1+U^2),
h=2U*p^2/(1+p^2), ell=U*p*(1-p^2)/(1+p^2)-p*q.
No division or untrusted axiom is used in this polynomial identity. -/
theorem projection_numerator (U p : Rat) :
  4*U^2*p*ellNum U p*(1+U^2)
    - 2*U*p^2*(U+p)*((1+U^2)^2-4*U^4*p^2)
    = 2*U*p^2*N0 U p := by
  unfold ellNum N0
  grind

/-- The first reduction of N0 exposes precisely the high-base margin. -/
theorem N0_high_margin (U p : Rat) :
  N0 U p - (p*(3*U^4+2*U^2-1)
    + U*p^2*(U^4-6*U^2-3)+4*U^4*p^3)
    = U*(U^2+1)*(U^2-3+(U^2+1)*p^2) := by
  unfold N0
  grind

/-- The remaining lower-bound reductions are exact polynomial identities. -/
theorem N0_coefficient_margin (T : Rat) :
  (T^2-6*T-3)+(6*T+3)=T^2 := by grind

theorem N0_final_margin (T : Rat) :
  3*T^2+2*T-1-(6*T+3)=3*T^2-4*T-4 := by grind

theorem N0_final_factor (T : Rat) :
  3*T^2-4*T-4=(3*T+2)*(T-2) := by grind

theorem high_base_margin_identity (T p : Rat) :
  (1+T)*(1+p^2)-4=T-3+(T+1)*p^2 := by grind

/-- The cubic threshold substitution s=(1-v)/(1+v), cross-multiplied. -/
theorem peak_threshold_cubic (v : Rat) :
  2*(1-v)^3 + 2*(1-v)^2*(1+v)
    - 2*(1-v)*(1+v)^2 - (1+v)^3
    = v^3+3*v^2-13*v+1 := by grind

/-- Diameter-barrier factorization used to compare the two cotangents. -/
theorem diameter_factor (t : Rat) :
  (t^2-1)^2-t^2=(t^2-t-1)*(t^2+t-1) := by grind

/-- The extouch geometry uses y+z=1-x and yz=u^2*x. -/
theorem extouch_squared_offset (u x y z : Rat)
    (hs : y+z=1-x) (hp : y*z=u^2*x) :
    (y-z)^2+4*u^2*x^2=(1-x)^2-4*u^2*x*(1-x) := by
  grind

/-- Cross-multiplied cotangent numerator in the extouch-angle formula. -/
theorem extouch_cotangent_numerator (u x y z : Rat)
    (hs : y+z=1-x) (hp : y*z=u^2*x) :
    (y-z)^2+4*u^2*x^2-u^4*(1-x)^2
      = ((1-u^4)*(1-x)-4*u^2*x)*(1-x) := by
  have h := extouch_squared_offset u x y z hs hp
  grind

end PerimeterHexagon49
