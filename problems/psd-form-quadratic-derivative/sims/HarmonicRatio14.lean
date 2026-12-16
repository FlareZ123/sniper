import Lean

/- Integer-cleared gates for the sharp harmonic-mean sufficient criterion.
   The real calculus, normalization and moment construction are analytic. -/

theorem curvature_bounds :
    4*35^2*9^5 < 9*36^2*8^5 ∧ 49*32 < 25*64 := by decide
theorem tangent_integral : 3 + 5 = 8 := by decide

-- (5/8)*(4-2*41/27)-2/27 = 19/36 > 0.
theorem gain_constant :
    (5*(4*27-2*41)-2*8)*36 = 19*8*27 := by decide

-- Heavy change: gain > 4*(19/36), loss < 29/27.
theorem heavy_gain : 4*19*27 > 36*(29+27) := by decide

theorem rare_normalization :
    8659*2 > 13*1304 ∧ 163*54 < 8822 ∧
    5*54 > 8 ∧ 12*11 > 10*13 := by decide

theorem boundary_harmonic :
    1200*40 > 273*163 ∧ 49*200-6*63 > 11*4*200 := by decide

theorem central_reserve_conditions :
    5*1437 > 4*8*163 ∧ (5*54-8)*13 > 4*8*54 := by decide

theorem unbounded_ratio_example : 37*8*200 < 10000*7 := by decide

theorem two_extremes_product :
    25*8*163^2 < 4*1400*(1400-163) ∧
    (5*54-8)*5 > 3*8*54 ∧ 45 > 4*10 := by decide

#print axioms two_extremes_product
#print axioms curvature_bounds
#print axioms tangent_integral
#print axioms gain_constant
#print axioms heavy_gain
#print axioms rare_normalization
#print axioms boundary_harmonic
#print axioms central_reserve_conditions
#print axioms unbounded_ratio_example
