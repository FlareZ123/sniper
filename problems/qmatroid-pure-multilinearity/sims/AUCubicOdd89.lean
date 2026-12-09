import Std
open Lean.Grind
namespace AUCubicOdd89

variable {K : Type} [Field K]

def det3 (a b c d e f : K) : K := a*(d*f-e*e)-b*(b*f-c*e)+c*(b*e-c*d)
def adjQuad (a b c d e f x y z : K) : K :=
  (d*f-e*e)*x*x+(a*f-c*c)*y*y+(a*d-b*b)*z*z+
  2*(c*e-b*f)*x*y+2*(b*e-c*d)*x*z+2*(b*c-a*e)*y*z

theorem inverse_monomial_block (al be ro r : K) :
    det3 (-2*al) (-be) (ro*al) 0 (ro*be) (2*r) = -2*r*be^2 := by
  unfold det3; grind

theorem scalar_Q_monomial_block (c ro tau r : K) :
    det3 (-2*c) 0 ro 0 tau (2*r) = 2*c*tau^2 := by
  unfold det3; grind

theorem exceptional_residue (be0 be1 ro0 ro1 r0 h2 b : K) :
    -adjQuad 0 (-be0) 0 0 (ro0*be0) (2*r0)
        (-be1) (-(b*be1+be0)) (h2+b*ro1*be1) =
      be0^2*(h2-ro0*be1+b*ro1*be1)^2-4*r0*be0*be1*(b*be1+be0) := by
  unfold adjQuad; grind

theorem residue_at_zero (al detc p b : K) (ha : al ≠ 0)
    (hd : detc ≠ 0) (h2 : (2:K) ≠ 0) (hb : b = 0) :
    2*al*detc-b*p ≠ 0 := by
  subst b; grind

theorem mixed_boundary (beta gamma w1 w2 q1 q2 : K)
    (hb : beta ≠ 0) (hg : gamma ≠ 0) (hw : w1 ≠ 0 ∨ w2 ≠ 0)
    (h1 : beta*w1*q1 = 0) (h2 : gamma*w2*q2 = 0)
    (h3 : beta*w2*q1 + gamma*w1*q2 = 0) : q1=0 ∧ q2=0 := by
  rcases hw with hw|hw
  · have hq1 : q1=0 := by grind
    constructor
    · exact hq1
    · grind
  · have hq2 : q2=0 := by grind
    constructor
    · grind
    · exact hq2

theorem monomial_boundary (beta w1 w2 q1 : K)
    (hb : beta ≠ 0) (hw : w1 ≠ 0 ∨ w2 ≠ 0)
    (h1 : beta*w1*q1=0) (h2 : beta*w2*q1=0) : q1=0 := by
  rcases hw with hw|hw <;> grind

theorem geometric_series_coefficient (c0 c0s c1 c1s c2 : K)
    (h0 : c0 ≠ 0) (h0s : c0s ≠ 0)
    (h : c0s*c2 = c1s*c1) : c2 = c0*(c1/c0)*(c1s/c0s) := by grind

theorem inverse_series_cancellation (x mx m2x m3x n : K)
    (h : m3x=n*x) : (mx+m2x+m3x)-(x+mx+m2x)=(n-1)*x := by grind

-- q=159+t gives (q-20)^2-121*q = t^2+157*t+82.
theorem square_count_margin (t : Nat) :
    121*(159+t) < (139+t)*(139+t) := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

end AUCubicOdd89
#print axioms AUCubicOdd89.inverse_monomial_block
#print axioms AUCubicOdd89.scalar_Q_monomial_block
#print axioms AUCubicOdd89.exceptional_residue
#print axioms AUCubicOdd89.residue_at_zero
#print axioms AUCubicOdd89.mixed_boundary
#print axioms AUCubicOdd89.monomial_boundary
#print axioms AUCubicOdd89.geometric_series_coefficient
#print axioms AUCubicOdd89.inverse_series_cancellation
#print axioms AUCubicOdd89.square_count_margin
