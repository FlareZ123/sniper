import Std
namespace EdgePerturb82
set_option maxHeartbeats 2000000

-- The q-difference equations use these denominator-cleared backward shifts:
-- fm = Q*F(u/Q), fmm = Q^3*F(u/Q^2), fp = F(Qu).
def fm (Q E u f fp : Rat) : Rat := (Q-(E-1)*u)*f+E*u^2*fp
def fmm (Q E u f fp : Rat) : Rat := (Q^2-(E-1)*u)*fm Q E u f fp+E*u^2*f

theorem firstNumerator (Q E u f fp : Rat) :
    Q^2*f-Q*fm Q E u f fp+u^2*fp =
      (E-1)*Q*u*f+(1-E*Q)*u^2*fp := by
  unfold fm
  grind

-- E times the common-denominator numerator of the second Taylor coefficient.
def secondNumE (Q E u f fp : Rat) : Rat :=
  E*(Q^2*fmm Q E u f fp-(Q^4+Q^3)*fm Q E u f fp+Q^4*f
     +(1+Q)*(-Q*u^2*f+Q^2*u^2*fp))
  + Q*u^2*(f-(1-(E-1)*u)*fp)

theorem secondNumerator (Q E u f fp : Rat) :
    secondNumE Q E u f fp = u^2*(Q*(E-1)*(Q*E^2-1)*f+
      (E*Q^2-E*(E-1)*Q^3-Q+(E-1)*u*(Q-E^2*Q^2))*fp) := by
  unfold secondNumE fmm fm
  grind

theorem resonantFirst (Q E u f fp : Rat) (h : E*Q=1) :
    Q^2*f-Q*fm Q E u f fp+u^2*fp=(1-Q)*u*f := by
  rw [firstNumerator]
  grind

theorem resonantSecond (Q E u f fp : Rat) (h : E*Q=1) :
    Q*secondNumE Q E u f fp =
      (1-Q)*u^2*((1-Q)*f-(Q^2+(1-Q)*u)*fp) := by
  rw [secondNumerator]
  grind

-- Exact coordinate map: z=-delta*u gives normalized spectral value 1/u+delta^2*u.
-- Clear the denominators rather than making an analytic assertion in Lean.
theorem coordinateMap (delta u z : Rat) (h : z = -delta*u) :
    1+z^2 = 1+delta^2*u^2 := by grind

-- Derivation of the finite product recurrence in the analytic parameter.
theorem dimerFactor (E Q d : Rat) :
    (1-d)*(d+E*Q)=E*Q+(1-E*Q)*d-d^2 := by grind

#print axioms firstNumerator
#print axioms secondNumerator
#print axioms resonantFirst
#print axioms resonantSecond
#print axioms coordinateMap
#print axioms dimerFactor
end EdgePerturb82
