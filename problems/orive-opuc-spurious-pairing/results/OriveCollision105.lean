import Std

/-! Supporting scalar algebra only: not a formalization of OPUC, IFT,
Baire category, or complex-analytic root convergence. -/
namespace OriveCollision105

-- Cancellation in the electrostatic-partner expression. The variables N,N1,
-- L,L1,F,F1 stand for polynomial values and their derivatives. This verifies
-- the numerator identity after clearing the common denominators.
theorem wronskianCancellation (N N1 L L1 F F1 q : Rat) :
    N * (F * L1 - q * F * L) - (F * N1 - N * F1) * L -
      (F1 - q * F) * N * L = F * (N * L1 - N1 * L) := by
  grind

-- The high block contributes precisely a logarithmic derivative. V is the
-- value of z^q; z V' = q V.
theorem highBlockCancellation (z q L L1 H H1 V : Rat) :
    z * ((L + V * H) * L1) - (z * L1 + q * V * H + z * V * H1) * L =
      V * (z * H * L1 - z * H1 * L - q * H * L) := by
  grind

-- At the regular four-point configuration f=x^4+1, the remainder of
-- x^3 f'(x) modulo f is -4*x^2.
theorem baseRemainder (x : Rat) :
    4*x^6 = 4*x^2*(x^4+1)-4*x^2 := by
  grind

-- The denominator cancels at each zero a of f, using the two equations
-- from the double vanishing of the numerator at a, with v=a^q nonzero.
theorem partnerAtNode (a q L L1 H H1 v : Rat)
    (_hv : v ≠ 0) (h0 : L + v*H = 0)
    (h1 : a*L1 + q*v*H + a*v*H1 = 0) :
    q*H*L - a*H*L1 + a*H1*L = 0 := by
  have h : v*(q*H*L - a*H*L1 + a*H1*L) = 0 := by grind
  grind

-- The determinant of the real two-phase Jacobian is 4*s, s=sqrt(2).
theorem phaseJacobian (s : Rat) : (2 : Rat) * s - (-2) * s = 4 * s := by
  grind

theorem phaseJacobianNonzero (s : Rat) (hs : s ≠ 0) :
    (2 : Rat) * s - (-2) * s ≠ 0 := by
  rw [phaseJacobian]
  grind

-- This is the scaled quadratic ghost polynomial; r is the nonzero collision
-- location and t is the n-scaled displacement.
theorem ghostFactors (t r : Rat) : t*t - 2*r*t = t*(t-2*r) := by
  grind

theorem ghostAtRequiredShift (r : Rat) : r*r - 2*r*r = -(r*r) := by
  grind

theorem ghostAtRequiredShiftNonzero (r : Rat) (hr : r ≠ 0) :
    r*r - 2*r*r ≠ 0 := by
  rw [ghostAtRequiredShift]
  grind

-- Frobenius coefficient at zero in the one-point OPUC ODE, when a=4.
theorem onePointOriginCoefficient (n k : Int) (hk : 1 ≤ k) (hkn : k ≤ n) :
    -(k*(k-1)) + (n+3)*k > 0 := by
  have heq : -(k*(k-1)) + (n+3)*k = k*(n+4-k) := by grind
  rw [heq]
  exact Int.mul_pos (by omega) (by omega)

-- Frobenius coefficient at one in the same equation.
theorem onePointOneCoefficient (k : Int) (hk : 1 ≤ k) :
    k*(k-1) + 9*k > 0 := by
  have heq : k*(k-1) + 9*k = k*(k+8) := by grind
  rw [heq]
  exact Int.mul_pos (by omega) (by omega)

#print axioms wronskianCancellation
#print axioms highBlockCancellation
#print axioms baseRemainder
#print axioms partnerAtNode
#print axioms phaseJacobian
#print axioms phaseJacobianNonzero
#print axioms ghostFactors
#print axioms ghostAtRequiredShift
#print axioms ghostAtRequiredShiftNonzero
#print axioms onePointOriginCoefficient
#print axioms onePointOneCoefficient
end OriveCollision105
