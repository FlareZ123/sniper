import Lean
import Std

namespace MultiBicone105

-- The triangular adjacent-flow allocation preserves each type's two moments.
theorem affineMomentStep (g prevG prevH a prevA : Rat)
    (ha : a = g + prevG - prevH) (hp : prevA = prevG) :
    a + prevH - prevA = g := by grind

-- Equality of the total mass and first moment closes the final type.
theorem lastMoment (allG allH gN hN prevG prevH prevA : Rat)
    (hg : allG = gN + prevG) (hh : allH = hN + prevH)
    (hm : allG = allH) (ha : prevA = prevG) :
    hN + prevH - prevA = gN := by grind

-- Elimination of the second tail coefficient gives kappa times the slope denominator.
theorem tailDeterminant (a b M0 M1 Mn Mn1 Mn2 k N : Rat)
    (h0 : a*M0+b*Mn+Mn1 = 0)
    (h1 : a*M1+b*Mn1+Mn2 = 0)
    (hN : N = M0*Mn1-M1*Mn)
    (hk : k = Mn*Mn2-Mn1*Mn1) : a*N = k := by
  grind

-- Convexity of the affine-allocation density ratios reduces to nonnegative coefficients.
theorem affineOverComplement (x a0 a1 : Rat) (hx : x != 1) :
    (a0*(1-x)+a1*x)/(1-x) = a0-a1+a1/(1-x) := by
  grind

theorem complementAffineOverX (x a0 a1 : Rat) (hx : x != 0) :
    (1-(a0*(1-x)+a1*x))/x = a0-a1+(1-a0)/x := by
  grind

-- The regression line endpoints and slope enforce admissible allocation.
theorem affineEndpointBox (c delta l0 l1 : Rat)
    (hc : 0 <= c) (hc1 : c <= 1) (hd : 0 <= delta)
    (hl0 : 0 <= l0) (hl1 : l1 <= 0)
    (hs : -(delta*l1) <= c-delta*l0) :
    0 <= -(delta*l1) /\ -(delta*l1) <= 1 /\
    0 <= c-delta*l0 /\ c-delta*l0 <= 1 := by
  have hneg : 0 <= -l1 := by grind
  have hmul := Rat.mul_nonneg hd hneg
  have hmul0 := Rat.mul_nonneg hd hl0
  grind

-- Weight rescaling for the variance determinant, avoiding any division.
theorem scaledVariance (D b0 b1 b2 : Rat) :
    (D+1)*b0*b2-(D+2)*b1*b1 =
      (D+1)*b0*b2 - (D+2)*(b1*b1) := by grind

-- Flat extreme-point mixture weights reconstruct every coordinate fraction.
theorem flatMix (q q0 w z : Rat)
    (hw : q = q0+w*z) (hSum : z+q0 = 1) :
    w*(z+q0)+(1-w)*q0 = q := by grind

#print axioms affineMomentStep
#print axioms lastMoment
#print axioms tailDeterminant
#print axioms affineOverComplement
#print axioms complementAffineOverX
#print axioms affineEndpointBox
#print axioms scaledVariance
#print axioms flatMix
end MultiBicone105
