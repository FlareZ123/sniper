import Std

/-! Algebraic checks for the signed min-plus logarithmic-correction proof.
    These do not assert formalization of transcendental analysis, probability,
    the crossing-kernel integrals, or the limiting argument. -/
namespace SignedBulk68

theorem sqNonnegative (x : Rat) : 0 <= x*x := by
  by_cases h : 0 <= x
  · exact Rat.mul_nonneg h h
  · have hn : 0 <= -x := by grind
    have hs := Rat.mul_nonneg hn hn
    grind

/-- The signed separated numerator cancels the entire reaction term. -/
theorem separatedResidual (b C t tp : Rat) (ht : tp = 1-b*t) :
    b*C*(t-C)+tp*C = C*(1-b*C) := by grind

/-- Deforming only the spatial coordinate has precisely this residual. -/
theorem warpedResidual (a g C b d : Rat)
    (h : a*g*g = C*(1-b*C)) :
    a*(g*d)*(g*d)-C*(1-b*C)=a*g*g*(d*d-1) := by grind

/-- A monotone numerator residual at a short moving-front step. -/
theorem frontIncrement (b t z : Rat) :
    (t+z)*(1-b*(t+z))-t*(1-b*t)=z*(1-2*b*t-b*z) := by grind

theorem frontIncrementNonnegative (b t z : Rat)
    (hz : 0 <= z) (h : 2*b*t+b*z <= 1) :
    t*(1-b*t) <= (t+z)*(1-b*(t+z)) := by
  have h1 : 0 <= z*(1-2*b*t-b*z) := Rat.mul_nonneg hz (by grind)
  grind

/-- The temporal derivative of t'/t^2 has sign b-2/t. -/
theorem temporalNumerator (b t : Rat) :
    -b*t*(1-b*t)-2*(1-b*t)*(1-b*t) = (1-b*t)*(b*t-2) := by grind

/-- The clipped products used in the kernel first-moment estimate. -/
theorem clippedProductUpper (d u v : Rat)
    (hd : 0 <= d) (hu : 0 <= u) (hv : 0 <= v) :
    max 0 (d-u)*max 0 (d-v) <= d*d-d*(u+v)+(u+v)*(u+v) := by
  have hs : 0 <= (d-(u+v))*(d-(u+v)) := sqNonnegative _
  have huv : 0 <= u*v := Rat.mul_nonneg hu hv
  have hduv : 0 <= d*(u+v) := Rat.mul_nonneg hd (by grind)
  have hu2 : 0 <= u*u := Rat.mul_nonneg hu hu
  have hv2 : 0 <= v*v := Rat.mul_nonneg hv hv
  by_cases h1 : 0 <= d-u
  · by_cases h2 : 0 <= d-v
    · simp only [Rat.max_def,ite_eq_left h1,ite_eq_left h2]
      grind
    · have h2' : d-v <= 0 := by grind
      simp only [Rat.max_def,ite_eq_left h1,ite_eq_right h2]
      grind
  · have h1' : d-u <= 0 := by grind
    simp only [Rat.max_def,ite_eq_right h1]
    grind

theorem clippedProductLower (d u v : Rat)
    (hd : 0 <= d) (hu : 0 <= u) (hv : 0 <= v) :
    d*d-d*(u+v) <= max 0 (d-u)*max 0 (d-v) := by
  have huv : 0 <= u*v := Rat.mul_nonneg hu hv
  by_cases h1 : 0 <= d-u
  · by_cases h2 : 0 <= d-v
    · simp only [Rat.max_def,ite_eq_left h1,ite_eq_left h2]
      grind
    · have h2' : d-v <= 0 := by grind
      simp only [Rat.max_def,ite_eq_left h1,ite_eq_right h2]
      have h : 0 <= d*(u+v-d) := Rat.mul_nonneg hd (by grind)
      grind
  · have h1' : d-u <= 0 := by grind
    simp only [Rat.max_def,ite_eq_right h1]
    have h : 0 <= d*(u+v-d) := Rat.mul_nonneg hd (by grind)
    grind

/-- Strict logistic cutoff: lower bound on the denominator gap. -/
theorem logisticGap (A u v c : Rat) (hA : 0 <= A)
    (h1 : c <= u+v-1) (h2 : c <= u*v) :
    c*A*(1+A) <= (1+A*u)*(1+A*v)-(1+A) := by
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 hA
  have h4 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.mul_nonneg hA hA)
  grind

/-- The conditional kernel product gap decomposes into two nonnegative pieces. -/
theorem conditionalGap (K Kv Kw m mv mw : Rat) :
    K*m*m-Kv*Kw*mv*mw=(K-Kv*Kw)*m*m+Kv*Kw*(m*m-mv*mw) := by grind

theorem conditionalProduct (m dv dw : Rat) :
    m*m-(m-dv)*(m-dw)=m*(dv+dw)-dv*dw := by grind

/-- Right-front lower margin, after extracting the common term. -/
theorem rightMargin (K m0 B dL Ld c0 m : Rat) :
    c0*(1-K)*m+K*m0*B*(1-dL-(1+Ld)*(1-K)) =
      m0*B*(1-dL)+(1-K)*(c0*m-m0*B*((1-dL)+K*(1+Ld))) := by grind

/-- If the true gap is nonnegative, the smaller positive weight may also
    multiply a potentially negative lower bound. -/
theorem weightedLowerBound (w W x y : Rat)
    (hw : 0 <= w) (hW : w <= W) (hx : 0 <= x) (hy : y <= x) :
    w*y <= W*x := by
  calc
    w*y <= w*x := by
      have hh := Rat.mul_le_mul_of_nonneg_right hy hw
      grind
    _ <= W*x := Rat.mul_le_mul_of_nonneg_right hW hx

/-- Cubic front-strip optimization, no maximization premise. -/
theorem cubicFront (z c : Rat) (hz : 0 <= z) (hc : 0 <= c) :
    -z*z*z+c*z*z <= 4*c*c*c/27 := by
  have hsq : 0 <= (z-2*c/3)*(z-2*c/3) := sqNonnegative _
  have hprod : 0 <= (z-2*c/3)*(z-2*c/3)*(z+c/3) := Rat.mul_nonneg hsq (by grind)
  grind

/-- The later-phase square-root strip is absorbed by completing the square. -/
theorem squareFront (a z c : Rat) :
    4*a*(-a*z*z+c*z) <= c*c := by
  have hsq : 0 <= (2*a*z-c)*(2*a*z-c) := sqNonnegative _
  grind

/-- The covariance identity underlying the smoothed left-front margin. -/
theorem covariancePair (x xp y yp : Rat) :
    (x-xp)*(y-yp)=x*y+xp*yp-x*yp-xp*y := by grind

/-- A nonnegative slope difference supplies the needed product lower bound. -/
theorem covarianceSign (x xp y yp : Rat) (h1 : xp <= x) (h2 : yp <= y) :
    0 <= (x-xp)*(y-yp) := Rat.mul_nonneg (by grind) (by grind)

/-- The signed averaged reaction differs by exactly minus b times variance. -/
theorem averagedReaction (b m q : Rat) :
    b*(m-q)=b*m*(1-m)-b*(q-m*m) := by grind

#print axioms sqNonnegative
#print axioms separatedResidual
#print axioms warpedResidual
#print axioms frontIncrement
#print axioms frontIncrementNonnegative
#print axioms temporalNumerator
#print axioms clippedProductUpper
#print axioms clippedProductLower
#print axioms logisticGap
#print axioms conditionalGap
#print axioms conditionalProduct
#print axioms rightMargin
#print axioms weightedLowerBound
#print axioms cubicFront
#print axioms squareFront
#print axioms covariancePair
#print axioms covarianceSign
#print axioms averagedReaction
end SignedBulk68
