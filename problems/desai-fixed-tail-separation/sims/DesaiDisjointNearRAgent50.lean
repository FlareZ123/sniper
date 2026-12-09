import Std

namespace DesaiDisjointNearRAgent50

-- The exact cleared singleton base numerator. Here T=p*l+2*p+e,
-- H=(p-1)*l+2*p+e, and D,E are the two linear-factor coefficients.
theorem baseFactor (p e l : Rat) :
    let a := 2*p+e
    let t := p*l+a
    let h := (p-1)*l+a
    let d := (p-1)*e+p*p+1
    let v := e*e+3*e*p-2*e+2*p*p-p+1
    h*t*(t-1)-(p-1)*(h-2)*(l+1)*(t-1)-p*(h-4)*(l+1)*(l+2)
      = ((p+1)*l+a+2)*(d*l+v) := by
  dsimp
  grind

-- e=2: endpoints for the two adjacent even integer lengths.
theorem offsetTwoEndpoint (p : Rat) :
    let n := fun l => -l^3*p+l^3+l^2*p^3+3*l^2*p^2-4*l^2*p+4*l^2+
      4*l*p^3+15*l*p^2+4*l*p+5*l+4*p^3+18*p^2+18*p+8
    n (p^2+4*p+4) = 7*p^4+52*p^3+163*p^2+246*p+156 ∧
    n (p^2+4*p+6) = -2*p^5-7*p^4+4*p^3+121*p^2+326*p+398 := by
  dsimp
  grind

theorem offsetTwoNumerator (p : Rat) (hp : 6 ≤ p) :
    4*p^3+121*p^2+326*p+398 ≤ p^5 ∧ p^3+4*p^2+8*p+2 < 2*p^3 := by
  have h : 0 ≤ p-6 := by grind
  have h2 : 0 ≤ (p-6)^2 := by rw [Rat.pow_succ,Rat.pow_one]; exact Rat.mul_nonneg h h
  have h3 : 0 ≤ (p-6)^3 := by rw [Rat.pow_succ]; exact Rat.mul_nonneg h2 h
  have h4 : 0 ≤ (p-6)^4 := by rw [Rat.pow_succ]; exact Rat.mul_nonneg h3 h
  have h5 : 0 ≤ (p-6)^5 := by rw [Rat.pow_succ]; exact Rat.mul_nonneg h4 h
  grind

-- Constants for the large-e analytic expansion and rational-grid bounds.
theorem largeOffsetMargins :
    (2:Nat)*2^64 > 5*128*71^4 ∧
    4^64 > 2*256000*4^6*71^12 ∧
    312500000*64^9 < 2^86 ∧
    4*71^12 > 72^12 ∧ 2*71^4 > 72^4 ∧ 8*64^9 > 66^9 := by decide

theorem firstCoefficientLower (j : Rat) (hj : 32 ≤ j) :
    (3/8)*j^2-(55/24)*j ≥ j^2/4 := by
  have h0 : 0 ≤ j-32 := by grind
  have h2 : 0 ≤ (j-32)^2 := by rw [Rat.pow_succ,Rat.pow_one]; exact Rat.mul_nonneg h0 h0
  grind

theorem secondCoefficientLower (j : Rat) (hj : 32 ≤ j) :
    j^4/32-j^3/2 ≥ j^4/64 := by
  have h0 : 0 ≤ j-32 := by grind
  have hj0 : 0 ≤ j := by grind
  have hj2 : 0 ≤ j^2 := by rw [Rat.pow_succ,Rat.pow_one]; exact Rat.mul_nonneg hj0 hj0
  have hj3 : 0 ≤ j^3 := by rw [Rat.pow_succ]; exact Rat.mul_nonneg hj2 hj0
  have hh := Rat.mul_nonneg hj3 h0
  grind

theorem negativeSecondCorrection (e v u a b : Rat) (he : 64 ≤ e)
    (hv : v ≤ 7*e^2) (hu : u ≤ 0) (ha : 0 ≤ a) (hb : e^4/64 ≤ b) :
    v-u^2+u*a-b ≤ -(e^4/128) := by
  have h0 : 0 ≤ e-64 := by grind
  have he0 : 0 ≤ e := by grind
  have he2 : 0 ≤ e^2 := by rw [Rat.pow_succ,Rat.pow_one]; exact Rat.mul_nonneg he0 he0
  have h1 : 0 ≤ (e-64)*(e+64) := Rat.mul_nonneg h0 (by grind)
  have h2 := Rat.mul_nonneg he2 h1
  have hu2 : 0 ≤ u*u := by
    have h := Rat.mul_nonneg (show 0 ≤ -u by grind) (show 0 ≤ -u by grind)
    grind
  have hua := Rat.mul_nonneg (show 0 ≤ -u by grind) ha
  grind

theorem stripCorrectionBound (e : Rat) (he : 64 ≤ e) :
    e^4/8+21*(e^2/2+1)+10*e+900+441+1 < e^4/4 := by
  have h0 : 0 ≤ e-64 := by grind
  have h1 : 0 ≤ (e-64)^2 := by rw [Rat.pow_succ,Rat.pow_one]; exact Rat.mul_nonneg h0 h0
  have h2 : 0 ≤ (e-64)^3 := by rw [Rat.pow_succ]; exact Rat.mul_nonneg h1 h0
  have h3 : 0 ≤ (e-64)^4 := by rw [Rat.pow_succ]; exact Rat.mul_nonneg h2 h0
  grind

theorem largeCountError (p : Rat) (hp : 256 ≤ p) :
    2817612+800*p+2*p^2 < p^3 := by
  have h0 : 0 ≤ p-256 := by grind
  have h1 : 0 ≤ (p-256)^2 := by rw [Rat.pow_succ,Rat.pow_one]; exact Rat.mul_nonneg h0 h0
  have h2 : 0 ≤ (p-256)^3 := by rw [Rat.pow_succ]; exact Rat.mul_nonneg h1 h0
  grind

-- The strip's leading and second-order shifts cannot cancel when k>=3.
theorem stripSeparation (p : Rat) (hp : 40 ≤ p) : 44 < p^2 ∧ 9*p < p^2/3 := by
  have h0 : 0 ≤ p-40 := by grind
  have h1 : 0 ≤ (p-40)^2 := by rw [Rat.pow_succ,Rat.pow_one]; exact Rat.mul_nonneg h0 h0
  grind

end DesaiDisjointNearRAgent50

#print axioms DesaiDisjointNearRAgent50.baseFactor
#print axioms DesaiDisjointNearRAgent50.offsetTwoEndpoint
#print axioms DesaiDisjointNearRAgent50.offsetTwoNumerator
#print axioms DesaiDisjointNearRAgent50.largeOffsetMargins
#print axioms DesaiDisjointNearRAgent50.firstCoefficientLower
#print axioms DesaiDisjointNearRAgent50.secondCoefficientLower
#print axioms DesaiDisjointNearRAgent50.negativeSecondCorrection
#print axioms DesaiDisjointNearRAgent50.stripCorrectionBound
#print axioms DesaiDisjointNearRAgent50.largeCountError
#print axioms DesaiDisjointNearRAgent50.stripSeparation
