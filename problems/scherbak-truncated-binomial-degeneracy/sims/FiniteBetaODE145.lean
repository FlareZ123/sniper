import Std

namespace FiniteBetaODE145

/-- The nonconstant coefficient of the cleared first-order finite-beta ODE. -/
theorem odeCoeff (a Q j cj cp : Int) :
    a * (Q - 1) * cj - a * Q * cp + a * j * cj + Q * (j - 1) * cp =
      a * (Q + j - 1) * cj - Q * (a - j + 1) * cp := by
  grind

/-- The exact coefficient recurrence kills each nonconstant ODE coefficient. -/
theorem odeCoeffZero (a Q j cj cp : Int)
    (h : a * (Q + j - 1) * cj = Q * (a - j + 1) * cp) :
    a * (Q - 1) * cj - a * Q * cp + a * j * cj + Q * (j - 1) * cp = 0 := by
  rw [odeCoeff, h]
  omega

/-- The top coefficient is zero at the terminal index j=a+1. -/
theorem terminalCoeff (a Q cp : Int) :
    -a * Q * cp + Q * ((a + 1) - 1) * cp = 0 := by
  grind

/-- The multiplier of the k-th derivative after differentiating the ODE k times. -/
theorem derivativeMultiplier (a Q k w : Int) :
    (a * Q * (1 - w) - a) + k * (a + 2 * Q * w) =
      a * Q * (1 - w) + (k - 1) * a + 2 * k * Q * w := by
  grind

/-- The lower derivative coefficient in the differentiated equation. -/
theorem derivativeLower (a Q k : Int) :
    k * a * Q - k * (k - 1) * Q = k * Q * (a - k + 1) := by
  grind

/-- Exact cancellation in (1-w)(L G-wG')+wG at index j. -/
theorem geometricNumeratorCoeff (L j gj gp : Int) :
    (L - j) * gj - (L - (j - 1)) * gp + gp =
      (L - j) * (gj - gp) := by
  grind

/-- The coefficient of degree L vanishes identically. -/
theorem geometricNumeratorTop (L gp : Int) :
    -(L - (L - 1)) * gp + gp = 0 := by
  grind

/-- First differential identity at the geometric reference, with denominators cleared. -/
theorem referenceResidual (Q w : Int) :
    (Q - 1) * (1 - w) - (Q * (1 - w) - 1) = w := by
  grind

end FiniteBetaODE145

#print axioms FiniteBetaODE145.odeCoeff
#print axioms FiniteBetaODE145.odeCoeffZero
#print axioms FiniteBetaODE145.terminalCoeff
#print axioms FiniteBetaODE145.derivativeMultiplier
#print axioms FiniteBetaODE145.derivativeLower
#print axioms FiniteBetaODE145.geometricNumeratorCoeff
#print axioms FiniteBetaODE145.geometricNumeratorTop
#print axioms FiniteBetaODE145.referenceResidual
