import Std

/-! Algebraic checks for the shifted discrete eigenfunction drift and
second-order large-K amplitude. Real analytic remainders and reservoir
concentration are established in the accompanying manuscript, not here. -/
namespace HuangAmplitude38

/-- The shifted state at step j-1 implements the exact tie convention. -/
theorem shifted_maturity (j i sigma : Nat) (hj : 1 <= j) (_hi : 1 <= i)
    (_hs : sigma <= 1) : j > 2*i-sigma ↔ j-1+sigma >= 2*i := by omega

/-- No maturity threshold lies strictly inside a shifted integer cell. -/
theorem no_interior_crossing (j i sigma : Nat) (hj : 1 <= j)
    (h : j-1+sigma < 2*i) : j+sigma <= 2*i := by omega

/-- The exact fresh reset factor contributes only at second order. The
leading j^-2 coefficient of the logarithmic drift, after terms O(a),
is reduced here with D = M-S. -/
theorem drift_coefficient (M S sigma : Rat) :
    (M-S)*(1-sigma) + sigma*M - (M-S) - S*S/2 - M*(1/2-sigma)
      = sigma*(M+S) - M/2 - S*S/2 := by grind

/-- At the critical exponent M=1/2 the deterministic reservoir mean is
S=(1-d)/2, with d=log 2 in the real proof. -/
theorem critical_drift (d sigma : Rat) :
    sigma*(1/2+(1-d)/2)-1/4-((1-d)/2)*((1-d)/2)/2
      = sigma*(1-d/2)-1/4-(1-d)*(1-d)/8 := by grind

/-- The endpoint Riemann correction, second-order eigenfunction
integral, shift of the initial clock, and drift correction combine. -/
theorem prefix_coefficient (d sigma : Rat) :
    sigma*d/2 - 1/4 + (d+d*d/2-1)/4 - sigma/2
      + sigma*(1-d/2) - 1/4 - (1-d)*(1-d)/8
    = -7/8+d/2+sigma/2 := by grind

/-- After multiplying the terminal renewal amplitudes, the gamma
ratio and the pole derivative, the next coefficient of log B_K is this. -/
theorem amplitude_coefficient (d : Rat) :
    -1/4 + (-7/8+d/2+1/2+d*d/8)
      + (-7/8+d/2+1/2+1/2+d*d/8) - (1-d)
    = -3/2+2*d+d*d/4 := by grind

/-- Conservative absolute drift constant: the four elementary errors
in the manuscript sum to less than 80. -/
theorem explicit_error_budget :
    (3/2 : Rat)*11 + 18*(3/2)*(3/2) + 63/4 + 4 + 1 < 80 := by grind

#print axioms shifted_maturity
#print axioms no_interior_crossing
#print axioms drift_coefficient
#print axioms critical_drift
#print axioms prefix_coefficient
#print axioms amplitude_coefficient
#print axioms explicit_error_budget
end HuangAmplitude38
