import Std

-- Scalar identities for the sharp thin-dual branch. The analytic orientation
-- existence, graphon measure inequalities and real algebraic root are not formalized.
theorem lambda_lower_clearing : (297 : Int)^3 - 6*297^2*50 + 2*50^3 = -14627 := by decide

theorem graph_area (d : Rat) :
  (d-1)^2 - (d-2)^2/2 = d^2/2-1 := by grind

theorem total_slack (d : Rat) :
  d^2/2-1-2*(d-1) = d^2/2-2*d+1 := by grind

theorem slack_threshold (d l : Rat) :
  4*(d^2/2-2*d+1) - (d-l/2)^2 = d^2+(l-8)*d+4-l^2/4 := by grind

theorem cut_optimization (e b : Rat) :
  2*(e*b-3*b^2/2)-b^2 = e^2/4-4*(b-e/4)^2 := by grind

theorem minimum_slack (b : Rat) :
  b^2 + 2*(3*b^2/2) = (4*b)^2/4 := by grind

theorem helper_balance (b v : Rat) :
  b+(b-v)/3+8*(b-v)/3 = 4*b-3*v := by grind

theorem strip_width_bound (d z : Rat) :
  z-(2*z-2*d+3) = 2*d-3-z ∧ z-(1+(z-d+1))=d-2 := by grind

theorem high_strip_cutoff (d : Rat) :
  (2*d+4)/3-d=(4-d)/3 ∧ (2*d+4)/6-1=(d-1)/3 := by grind

theorem diagonal_strip_bound (d : Rat) :
  (d-1)/3-(4-d)/6=(d-2)/2 := by grind

theorem central_mass (p l : Rat) :
  p^2/2+l*p/2-1-(p-1)=p*(p+l-2)/2 := by grind

theorem dual_domain (p l : Rat) :
  (p^2+l*p+2*l)/2-(2*p+l)=p*(p+l-4)/2 := by grind

theorem degree_cut (l h : Rat) :
  2*l+l^2+16*h/5-2*l*h-h^2-2*(l+h)=l^2+6*h/5-2*l*h-h^2 := by grind

theorem degree_cut_square (l h : Rat) :
  2*h*(2*(l+h)-h)-(l+h)^2 = 2*l*h+h^2-l^2 := by grind

theorem scalar_reserves :
  (7 : Rat)/11+13/100 < 4/5 ∧ (11 : Rat)/4+20/147 < 29/10 ∧
  (7 : Rat)/100 > 6-297/50 ∧ ((7 : Rat)/5)^2 < 2 := by grind

#print axioms lambda_lower_clearing
#print axioms graph_area
#print axioms total_slack
#print axioms slack_threshold
#print axioms cut_optimization
#print axioms minimum_slack
#print axioms helper_balance
#print axioms strip_width_bound
#print axioms high_strip_cutoff
#print axioms diagonal_strip_bound
#print axioms central_mass
#print axioms dual_domain
#print axioms degree_cut
#print axioms degree_cut_square
#print axioms scalar_reserves
