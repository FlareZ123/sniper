import Lean
import Std

namespace EndpointCap5

-- Cross-multiplied strict harmonic-chord inequality.
theorem harmonic_gap (b x f : Rat)
    (h : b < ((1-x)*b+x)*f) :
    b*(1-f) < (1-b)*x*f := by grind

-- The endpoint cap upper bound is the weighted combination of the two
-- normalized harmonic inequalities. No integration is encoded here.
theorem combined_gap (a b i j : Rat)
    (ha : 0 < a) (ha1 : a <= 1)
    (hhalf : b < 2*j) (hharm : b*(1-i) < (1-b)*j) :
    b*(1-a*i) < (2-a*(1+b))*j := by
  have p := Rat.mul_nonneg (show 0 <= 1-a by grind) (show 0 <= 2*j-b by grind)
  have q := Rat.mul_pos ha (show 0 < (1-b)*j-b*(1-i) by grind)
  have e : (2-a*(1+b))*j-b*(1-a*i) =
      (1-a)*(2*j-b)+a*((1-b)*j-b*(1-i)) := by grind
  grind

-- In the right tail, subtracting its volume moment makes the vertical
-- variation contribution nonpositive when lambda < the chord span.
theorem tail_cancellation (l t p q : Rat)
    (hlt : l <= t) (hp : 0 <= p) :
    l*p+l*q-t*p <= l*q := by
  have h := Rat.mul_nonneg (show 0 <= t-l by grind) hp
  grind

-- The right-tail extension must supply a strictly positive moment gap.
theorem clearance (u j e : Rat)
    (hu : 0 < u) (hgap : u < j)
    (h : j <= u+u*e) : 0 < e := by
  have p : 0 < u*e := by grind
  by_cases he : 0 < e
  · exact he
  · have hn : e <= 0 := by grind
    have hp := Rat.mul_nonneg (Rat.le_of_lt hu) (show 0 <= -e by grind)
    grind

#print axioms harmonic_gap
#print axioms combined_gap
#print axioms tail_cancellation
#print axioms clearance
end EndpointCap5
