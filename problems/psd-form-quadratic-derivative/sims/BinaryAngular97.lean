import Std

abbrev Q := Rat

-- All denominators in the sharp binary reserve formula are cleared here.
theorem reserve_radial_coeff (k : Q) :
    (3/4 : Q) * (15*(1+k)) - (5/8)*(18+10*k) = 5*k := by grind

theorem reserve_harmonic_coeff (k : Q) :
    (k/4) * (15*(1+k)) - (3*k/8)*(18+10*k) = -3*k := by grind

theorem shifted_pair (x y : Q) :
    (x+y)^6 + (x-y)^6 = 5*(x*x+y*y)^3 - 3*(x*x+y*y)*(x^4-6*x*x*y*y+y^4) := by grind

theorem invariant_I (k : Q) :
    ((3+k)/4)^2 + 3*((1-k)/4)^2 = (3+k*k)/4 := by grind

theorem invariant_J (k : Q) :
    ((1-k)/4) * (((3+k)/4)^2 - ((1-k)/4)^2) = (1-k*k)/8 := by grind

theorem ratio_vertex_compare (r : Q) :
    r*(r+2)^3 - (2*r+1)^3 = (r-1)^3*(r+1) := by grind

theorem triangle_I (a b c : Q) :
    (a+c)*(b+c) - 4*c*c + 3*c*c = a*b+a*c+b*c := by grind

theorem triangle_J (a b c : Q) :
    (a+c)*c*(b+c) + 2*c^3 - (a+c)*c*c - (b+c)*c*c - c^3 = a*b*c := by grind

theorem cost_bound (k : Q) :
    5*(5+3*k)-3*8*(1+k) = 1-9*k := by grind

theorem one_biased_cost_bound (k : Q) :
    9*(5+3*k)-5*8*(1+k) = 5-13*k := by grind

theorem weight_thresholds :
    (4/3 : Q) / (4/3+2)^3 > 8100/226981 ∧
    (3 : Q) / (3+2)^3 > 54756/2352637 := by decide_cbv

theorem sharp_cost_checks :
    (8:Q)*(1+0)/(5+3*0) = 8/5 ∧
    (8:Q)*(1+(1/9:Q))/(5+3*(1/9:Q)) = 5/3 ∧
    (8:Q)*(1+(5/13:Q))/(5+3*(5/13:Q)) = 9/5 ∧
    (8:Q)*(1+1)/(5+3*1) = 2 := by refine ⟨?_, ?_, ?_, ?_⟩ <;> decide_cbv

theorem matching_budgets :
    (3:Q)*(8/5:Q)+11 = 79/5 ∧ (79:Q)/5 < 16 ∧
    (3:Q)*(5/3:Q)+11 = 16 ∧ (2:Q)*(8/5:Q)+9/5+11 = 16 := by repeat' constructor <;> decide_cbv

theorem invariant_thresholds :
    ((1:Q)-(1/9:Q)^2)^2/(3+(1/9:Q)^2)^3 = 8100/226981 ∧
    ((1:Q)-(5/13:Q)^2)^2/(3+(5/13:Q)^2)^3 = 54756/2352637 := by constructor <;> decide_cbv

#print axioms reserve_radial_coeff
#print axioms reserve_harmonic_coeff
#print axioms shifted_pair
#print axioms invariant_I
#print axioms invariant_J
#print axioms ratio_vertex_compare
#print axioms triangle_I
#print axioms triangle_J
#print axioms cost_bound
#print axioms one_biased_cost_bound
#print axioms weight_thresholds
#print axioms sharp_cost_checks
#print axioms matching_budgets
#print axioms invariant_thresholds
