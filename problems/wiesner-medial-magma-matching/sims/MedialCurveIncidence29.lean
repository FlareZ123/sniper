import Std
open Lean.Grind

namespace MedialCurveIncidence29
variable {K : Type} [Field K]

-- If k is the secant slope of F-G, the G curve with affine part
-- (s+k,b+F(x)-G(x)-x*k) contains both points of the F curve.
theorem chord_bridge (x h s b f0 f1 g0 g1 k : K)
    (hk : h*k=(f1-g1)-(f0-g0)) :
    g0+(s+k)*x+(b+f0-g0-x*k)=f0+s*x+b ∧
    g1+(s+k)*(x+h)+(b+f0-g0-x*k)=f1+s*(x+h)+b := by
  constructor <;> grind

-- Pull the G incidence back through the bijection which matches its point
-- and tangent derivative with an F incidence.  The two corrected F
-- coordinate triples must refer to the SAME G curve.
theorem tangent_bridge (x h s b f0 f1 g0 g1 k d0 d1 : K)
    (hk : h*k=(f1-g1)-(f0-g0)) :
    s+(k-d0)+d0=s+k ∧
    b-x*(k-d0)+f0-g0-x*d0=b+f0-g0-x*k ∧
    s+(k-d1)+d1=s+k ∧
    b-(x+h)*(k-d1)+f1-g1-(x+h)*d1=b+f0-g0-x*k := by
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

-- The degree-two case of the finite-difference quotient: the constant
-- term is the formal derivative, and the correction vanishes at h=0.
theorem quadratic_difference (c d e x h : K) :
    (c*(x+h)^2+d*(x+h)+e)-(c*x^2+d*x+e)=h*(2*c*x+d+c*h) := by
  grind

-- The corresponding cubic identity, including characteristic three.
theorem cubic_difference (c d e f x h : K) :
    (c*(x+h)^3+d*(x+h)^2+e*(x+h)+f)-(c*x^3+d*x^2+e*x+f)
      = h*(3*c*x^2+2*d*x+e+(3*c*x+d)*h+c*h^2) := by
  grind

-- Two distinct shared points with both rows' weights above half the
-- overlap allowance are forbidden. Integer version for histogram counts.
theorem high_two_hits (a b c d T : Nat)
    (ha : T < 2*a) (hb : T < 2*b) (hc : T < 2*c) (hd : T < 2*d) :
    T < min a b + min c d := by omega

-- Per-incidence excess is at most the number of conflicting pairs.
theorem multiplicity_excess (k : Nat) (hk : 0 < k) :
    2*(k-1) ≤ k*(k-1) := by
  by_cases h : k=1
  · simp [h]
  · have hh : 2 ≤ k := by omega
    exact Nat.mul_le_mul_right (k-1) hh

#print axioms chord_bridge
#print axioms tangent_bridge
#print axioms quadratic_difference
#print axioms cubic_difference
#print axioms high_two_hits
#print axioms multiplicity_excess
end MedialCurveIncidence29
