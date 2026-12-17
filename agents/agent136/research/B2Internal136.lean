import Lean

def rr : Rat := 257/256
def dd : Rat := 9/(8*256)
def meanErr : Rat := (1+81/64)/512+1/256+rr*dd/2+
    2*rr*(81/(64*256)+(1/25+3*dd)^2/2)

theorem mean_error_budget : meanErr < 1/40 := by unfold meanErr rr dd; grind
theorem rq_error_budget : (1:Rat)/128+2/(3*128^2)<1/120 := by grind
theorem large_total_gap : (16:Rat)/27-1/3-17/128>1/30 := by grind
theorem near_x_ge_one : (1:Rat)/9-1/384-((1+5/256)^2-1)/2>1/30 := by grind
theorem near_x_le_one : (7:Rat)/96-1/384-129/8192>1/30 := by grind
theorem low_y_x_le_one : (7:Rat)/18>1/30 := by grind
theorem low_y_x_ge_one : (4:Rat)/3-8*rr/9>1/30 := by unfold rr; grind

theorem positive_s_coefficient (h : Rat) (hh : 256 ≤ h) : 0 ≤ h/6-34/9 := by grind
theorem positive_u_coefficient (h u : Rat) (hh : 256 ≤ h) (hu' : u ≤ h/25) :
    0 ≤ h/2-u/6-34/9 := by grind

theorem chain_even_variance (m d j : Rat) :
    ((m-(j-3)*d)/2)^2+((m-(j-1)*d)/2)^2 = ((m-(j-2)*d)^2+d^2)/2 := by grind

#print axioms mean_error_budget
#print axioms rq_error_budget
#print axioms large_total_gap
#print axioms near_x_ge_one
#print axioms near_x_le_one
#print axioms low_y_x_le_one
#print axioms low_y_x_ge_one
#print axioms positive_s_coefficient
#print axioms positive_u_coefficient
#print axioms chain_even_variance
