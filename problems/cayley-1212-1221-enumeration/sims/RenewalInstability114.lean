import Std

namespace RenewalInstability114

-- Only scalar guards, not the analytic Taylor/entropy argument or recurrence.
-- Hlo=58308/100000, Mhi=98601/100000, Clo=2162/100000,
-- Vlo=19103/100000. Cross-multiplication of
-- Hlo - (Mhi/2-Clo)^2/(2*Vlo) > 1/1000.
theorem curvature_margin :
    (1000 : Nat) * (8*19103*58308 - (98601-2*2162)^2) > 8*19103*100000 := by decide

theorem derivative_penalty : (98601 : Nat)^2 < 6*19103*100000 := by decide

theorem positive_difference : (98600 : Nat) > 2*2164 := by decide

theorem triangle_margin : (200 : Nat)^2 > 1000*3*12 := by decide

#print axioms curvature_margin
#print axioms derivative_penalty
#print axioms positive_difference
#print axioms triangle_margin

end RenewalInstability114
