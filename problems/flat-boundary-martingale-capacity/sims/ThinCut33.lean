import Std

-- Scalar algebra for the cut-perturbed paired dual; geometric integrals
-- and measure-theoretic duality are proved in the accompanying note.
theorem old_balance (l p : Rat) :
  l*((p+l/2+1)*(p+l/2)-(p^2/2+p*l/2+l^2/6)) -
  (l*(p^2+l*p+2*l+2*p)-1)/2-1/3 = (l^3-6*l^2+2)/12 := by grind

theorem cut_defect (d l b : Rat) :
  (d-1)-(l/2+1)*b-b^2/2-
  (d^2/2-1-2*b*(d-1)+b^2)/2+2*b-b^2 =
  -(d^2/2-2*d+1)/2+(d-l/2)*b-2*b^2 := by grind

theorem optimal_cut (d l : Rat) :
  -(d^2/2-2*d+1)/2+(d-l/2)*(d-l/2)/4-2*((d-l/2)/4)^2 =
  (d-l/2)^2/8-(d^2/2-2*d+1)/2 := by grind

theorem overlap_sum (k : Rat) :
  5*k^3/1536+k^3/4608=k^3/288 := by grind

theorem overlap_rescale (d : Rat) :
  (4-2*d)^3/288=(2-d)^3/36 := by grind

theorem cc_truncation (e h : Rat) :
  h*e^2/4-e^3/12+(e-h)^3/12=e*h^2/4-h^3/12 := by grind

theorem raw_error (d b e c : Rat) :
  2*b*e^2+(1-b)*e^2-c/6+(d-2)*e^2/4-e^3/12+c/12+
  (d-1-b)*e^2/2+e^3/6=(3*d/4+b/2)*e^2+e^3/12-c/12 := by grind

theorem raw_error_zero_cut (d e c : Rat) :
  e^2-c/6+(d-2)*e^2/4-e^3/12+c/12+(d-1)*e^2/2 =
  3*d*e^2/4-e^3/12-c/12 := by grind

theorem lower_band_gain (b e : Rat) :
  e^3/24+5*e^3/24+e^2*(-3*e+2*b)/4+2*e^3/9+e^3/9 = b*e^2/2-e^3/6 := by grind

theorem upper_band_gain (e : Rat) :
  2*(e^2-e^2/2-e^3/2+e^3/6)=e^2-2*e^3/3 := by grind

theorem multiplier_mass (b e : Rat) :
  2*(e^2/8+(b-e)*e/2+3*e^2/8)+e^2=b*e+e^2 := by grind

theorem optimized_error (d b e c : Rat) :
  (3*d/4+b/2)*e^2+e^3/12-c/12 -
  ((1+b/2)*e^2-5*e^3/6)+c/12 = (3*d/4-1)*e^2+11*e^3/12 := by grind

theorem optimized_zero_cut_error (d e c : Rat) :
  3*d*e^2/4-e^3/12-c/12-(e^2-2*e^3/3)+c/12 =
  (3*d/4-1)*e^2+7*e^3/12 := by grind

theorem gap_trial (g A e : Rat) (h : 2*A*e=g) :
  g*e-A*e^2=g*e/2 := by grind

#print axioms old_balance
#print axioms cut_defect
#print axioms optimal_cut
#print axioms overlap_sum
#print axioms overlap_rescale
#print axioms cc_truncation
#print axioms raw_error
#print axioms raw_error_zero_cut
#print axioms lower_band_gain
#print axioms upper_band_gain
#print axioms multiplier_mass
#print axioms optimized_error
#print axioms optimized_zero_cut_error
#print axioms gap_trial
