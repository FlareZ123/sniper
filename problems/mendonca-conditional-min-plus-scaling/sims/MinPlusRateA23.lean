import Std

-- The exact logistic-survival comparison after clearing positive denominators.
-- A=exp(y/epsilon), x=exp(-v), y=exp(-w); x+y>=1 on the crossing kernel.
theorem logisticDenominator (A x y : Rat)
    (hA : 0 <= A) (hx : 0 <= x) (hy : 0 <= y) (hs : 1 <= x+y) :
    1+A <= (1+A*x)*(1+A*y) := by
  have h1 : 0 <= A*(x+y-1) := Rat.mul_nonneg hA (by grind)
  have h2 : 0 <= (A*A)*(x*y) := Rat.mul_nonneg (Rat.mul_nonneg hA hA) (Rat.mul_nonneg hx hy)
  grind

-- Conditional logistic excess survival (1+A)/(1+A*E) is decreasing in A
-- when E>=1; denominator-cleared form used for the common-quantile coupling.
theorem logisticExcessMonotone (A B E : Rat)
    (hAB : A <= B) (hE : 1 <= E) :
    (1+B)*(1+A*E) <= (1+A)*(1+B*E) := by
  have h : 0 <= (B-A)*(E-1) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- The one-sided front error absorption, after multiplying by 4*c.
theorem frontYoung (c C x y : Rat) (_hc : 0 <= c) :
    4*c*(-c*x*x+C*x*y) <= C*C*y*y := by
  have h : 0 <= (2*c*x-C*y)*(2*c*x-C*y) := by
    by_cases hz : 0 <= 2*c*x-C*y
    · exact Rat.mul_nonneg hz hz
    · have hneg : 0 <= -(2*c*x-C*y) := by grind
      have hs := Rat.mul_nonneg hneg hneg
      grind
  grind

-- For nonnegative d,a,b, the clipped product lower estimate used at the left
-- edge is valid. In the nontrivial case a+b<d, neither positive part clips.
def posPart (x : Rat) : Rat := if x <= 0 then 0 else x

theorem positivePartProduct (d a b : Rat) (hd : 0 <= d)
    (ha : 0 <= a) (hb : 0 <= b) :
    d*d-d*(a+b) <= posPart (d-a)*posPart (d-b) := by
  by_cases h : d <= a+b
  · have h1 : 0 <= d*(a+b-d) := Rat.mul_nonneg hd (by grind)
    have hp : 0 <= posPart (d-a)*posPart (d-b) := by
      apply Rat.mul_nonneg
      · unfold posPart; split <;> grind
      · unfold posPart; split <;> grind
    grind
  · have hda : Not (d-a <= 0) := by grind
    have hdb : Not (d-b <= 0) := by grind
    have hab := Rat.mul_nonneg ha hb
    simp only [posPart, ite_eq_right hda, ite_eq_right hdb]
    grind

-- Exact scale comparison: if l<=h=epsilon^2 and t>=h, then
-- l/epsilon <= epsilon (cleared), and l<=t. The first is used in the
-- optimized moving-front margin, the second in integrating the partition.
theorem timeStepScale (l t e : Rat) (hl : l <= e*e) (ht : e*e <= t) :
    l <= t := by grind

#print axioms logisticDenominator
#print axioms logisticExcessMonotone
#print axioms frontYoung
#print axioms positivePartProduct
#print axioms timeStepScale
