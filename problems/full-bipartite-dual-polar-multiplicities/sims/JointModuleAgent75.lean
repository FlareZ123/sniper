import Std

/- Scalar arithmetic core for the joint module law and moving edge.
   Infinite products, alternating-series and Gaussian lattice arguments are analytic. -/
namespace JointModuleAgent75

theorem ratioBound (a x y : Rat) (ha0 : 0 ≤ a) (ha : a ≤ 1/2)
    (hx : x ≤ 1/2) (hy : y ≤ 1/2) : a*a ≤ (1-x)*(1-y) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right ha ha0
  have h2 := Rat.mul_le_mul_of_nonneg_left ha (by grind : (0:Rat) ≤ 1/2)
  have h3 := Rat.mul_le_mul_of_nonneg_right (by grind : (1/2:Rat) ≤ 1-x)
    (by grind : 0 ≤ 1-y)
  have h4 := Rat.mul_le_mul_of_nonneg_left (by grind : (1/2:Rat) ≤ 1-y)
    (by grind : (0:Rat) ≤ 1/2)
  grind

theorem gaussianStep (x y : Rat) (h : y ≤ x) : 1-x ≤ 1-y := by grind

-- d2/d1 in the adjacent-pair sign-alternating regime q>E.
theorem gapOne (a Q : Rat) (ha : a ≤ 1/2) (hQ : Q ≤ 1/3)
    (hQ0 : 0 < Q) (h : a-Q = a*Q) :
    a-Q+(1-Q) < 1-Q*Q := by
  have h1 := Rat.mul_le_mul_of_nonneg_right ha (by grind : 0 ≤ Q)
  have h2 := Rat.mul_le_mul_of_nonneg_right hQ (by grind : 0 ≤ Q)
  grind

theorem gapAtLeastTwo (a Q u : Rat) (ha : a ≤ 1/2)
    (hQ0 : 0 < Q) (hQ : Q ≤ 1/3) (hu : u ≤ (1-Q)/2) :
    a-Q+u < 1-Q*Q := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hQ (by grind : 0 ≤ Q)
  grind

theorem recurrenceInduction (a Q delta p r : Rat)
    (ha : a ≤ 1/2) (hd : delta = a-Q) (hp : p ≤ delta)
    (hr : delta+p ≤ r) : 2*p ≤ r ∧ delta+1/2 ≤ 1-Q := by
  constructor <;> grind

theorem residueFactor (Q a : Rat) (hQ : 0 ≤ Q) (ha : 0 ≤ a) :
    Q*Q ≤ Q*(a+Q) := by
  have h := Rat.mul_nonneg hQ ha
  grind

theorem lowerProduct : (1/2:Rat)*(3/4)*(3/4) > 1/4 := by grind

theorem uniformRBounds : (3/4:Rat)*(1/4) = 3/16 ∧
    (3/2:Rat) = 8*(3/16) := by constructor <;> grind

theorem tiltedMomentConstant : (1:Rat)+4+16*(4/15) < 10 := by grind

theorem relativeConstants : (3:Rat)*3*10+8 ≤ 100 ∧
    (3:Rat)*(3/2)*(4/3)=6 ∧ 8*(4/3:Rat)=32/3 := by
  constructor
  · grind
  constructor <;> grind

theorem thetaConstant : (4:Rat)*(2+6+10/4+7/31) < 44 := by grind

theorem equalParameterPlus (Q b u : Rat)
    (hb : 2*(1+Q)*b=Q) (hu : 2*(1-Q)*u = -Q) :
    2*(1-Q)*(1+Q)*(u+b) = -2*Q*Q := by
  have h1 := congrArg (fun z : Rat => z*(1-Q)) hb
  have h2 := congrArg (fun z : Rat => z*(1+Q)) hu
  grind

theorem equalParameterMinus (Q b u : Rat)
    (hb : 2*(1+Q)*b=Q) (hu : 2*(1-Q)*u = -Q) :
    2*(1-Q)*(1+Q)*(u-b) = -2*Q := by
  have h1 := congrArg (fun z : Rat => z*(1-Q)) hb
  have h2 := congrArg (fun z : Rat => z*(1+Q)) hu
  grind

#print axioms ratioBound
#print axioms gaussianStep
#print axioms gapOne
#print axioms gapAtLeastTwo
#print axioms recurrenceInduction
#print axioms residueFactor
#print axioms lowerProduct
#print axioms uniformRBounds
#print axioms tiltedMomentConstant
#print axioms relativeConstants
#print axioms thetaConstant
#print axioms equalParameterPlus
#print axioms equalParameterMinus

end JointModuleAgent75
