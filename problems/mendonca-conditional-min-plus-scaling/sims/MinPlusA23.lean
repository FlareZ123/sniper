import Std

-- Algebraic certificates for the signed separated min-plus profile.
-- f/g is the CDF on the interior of its support. The analytic input is
-- g' = lam*(1-g), a*(f')^2 = lam*f*(1-f). Denominators are cleared.
theorem separatedPDE (lam f g gt afx2 : Int)
    (hg : gt = lam * (1 - g))
    (hf : afx2 = lam * f * (1 - f)) :
    -f * gt = lam * f * (g - f) - afx2 := by
  subst gt
  subst afx2
  grind

-- The exact universal second-order coefficient polynomial is nonnegative.
theorem secondCoefficient (u : Int) :
    144*u*u - 240*u + 100 = 4*(6*u-5)*(6*u-5) := by grind

-- Integrated coefficients (mean normalized by sqrt(a)), denominators cleared.
theorem firstMeanCoefficient : (-(1:Rat)/2)*(2/3)+(1/3)*(2/5) = -1/5 := by grind

theorem secondMeanCoefficient :
    ((5:Rat)/48)*(2/3)-(1/4)*(2/5)+(3/20)*(2/7) = 31/2520 := by grind

theorem secondCoefficientFactorization (u : Rat) :
    5/48-u/4+3*u*u/20 = (3/20)*(u-5/6)*(u-5/6) := by grind

-- Scalar inequalities used in the Gamma comparison, independent of N.
theorem gammaConstant : (10:Rat)/256 <= 1/16 := by grind

theorem gammaStep (s r : Nat) (hr : r <= 1) : 1+s+r <= 2*(1+s) := by omega

-- Multiplicative stability factor, with b=|1-2p| (cases p<=1/2, p>=1/2).
-- Here p, b and R are rationals; the coefficient of discarded mass is <=0.
theorem clippingCoefficientLow (p R : Rat)
    (hp : p <= 1/2) (hR0 : 0 <= R) (hR1 : R <= 1) :
    -1-R*(1-2*p)+2*R*p <= 0 := by
  have h : 0 <= R*(2-4*p) := Rat.mul_nonneg hR0 (by grind)
  grind

theorem clippingCoefficientHigh (p R : Rat) (hR1 : R <= 1) :
    -1-R*(2*p-1)+2*R*p <= 0 := by grind

#print axioms separatedPDE
#print axioms secondCoefficient
#print axioms firstMeanCoefficient
#print axioms secondMeanCoefficient
#print axioms secondCoefficientFactorization
#print axioms gammaConstant
#print axioms gammaStep
#print axioms clippingCoefficientLow
#print axioms clippingCoefficientHigh
