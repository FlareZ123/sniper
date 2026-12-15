import Std

namespace MLExplicit86

/-- Boundary constants at L=100. For larger real L the corresponding
    x^k exp(-c*x) functions decrease; this real-calculus step is separate.
    eta = exp(-L/5) <= (3/8)^20, epsilon = exp(-L) <= (3/8)^100,
    using e > 8/3. -/
theorem boundaryConstants :
    let L : Rat := 100
    let eta : Rat := (3/8)^20
    let eps : Rat := (3/8)^100
    4*L*eta < 1 ∧
    8*eta^3 < 1 ∧
    160*eps*L^2 < 1 ∧
    52*L^3*eta < 1 ∧
    1200*eps*L^3 < 1 ∧
    128*L^4*(3/8)^30+32*L^3*eps < 1 := by
  decide +kernel

/-- Exact rational check that the final residual and derivative constants
    imply the advertised error constant 17. -/
theorem residualConstants :
    (107 : Rat) ≤ 7*4^2 ∧
    (21/10 : Rat)^2 + (8+4*(21/10))/4 ≤ 9 ∧
    (16 : Rat)/(97/100) < 17 ∧
    1-2/(100 : Rat)-4/(100 : Rat)^2 > 97/100 ∧
    4+80/(100 : Rat) < 5 ∧
    5/(100 : Rat) < 1/2 := by decide +kernel

/-- Cleared numerator for the low-frequency Taylor remainder. -/
theorem lowTaylorIdentity (u : Rat) :
    1-(1+2*u)*(1-u)^2 = (3-2*u)*u^2 := by grind

/-- On the omitted tail u >= 1/2, 1+2u <= 8u^2. -/
theorem lowTail (u : Rat) (h : 1/2 ≤ u) :
    1+2*u ≤ 8*u^2 := by
  have hu : 0 ≤ u-1/2 := by grind
  have hv : 0 ≤ 8*u+2 := by grind
  have hp := Rat.mul_nonneg hu hv
  grind

/-- The remaining rational constants in the log-linearization. -/
theorem logConstants :
    (80 : Rat)+5^2+2 = 107 ∧ 4*107 = (428 : Rat) ∧
    (2 : Rat)+4/100 < 21/10 ∧ (3 : Rat)^4 < 100 := by decide +kernel

#print axioms boundaryConstants
#print axioms residualConstants
#print axioms lowTaylorIdentity
#print axioms lowTail
#print axioms logConstants
end MLExplicit86
