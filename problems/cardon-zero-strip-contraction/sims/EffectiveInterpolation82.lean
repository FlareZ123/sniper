import Lean

/-! Rational arithmetic in the explicit Cardon curvature interpolation bound.
The analytic inequalities (LP representation, interlacing, Rouche, phase Lipschitz)
are proved in the accompanying manuscript, not formalized here. -/

def eta82 : Rat := 1 / 10^28
def eps82 : Rat := 1 / 10^13
def del82 : Rat := 1 / 10^7

theorem phase_secant_bound :
    (2 / ((1/10:Rat)^2)) * (1/(1-(101/1000:Rat)^2)-1) < 207/100 := by decide +kernel

theorem fourth_moment_bound :
    ((207/100:Rat)-11/9)/90 = 763/81000 ∧ (763/81000:Rat) < 1/100 := by decide +kernel

theorem average_curvature_contradiction :
    (2/9:Rat)+del82+4*(763/81000)*(65/9) < 1/2 := by decide +kernel

theorem coalescence_scaling_margin :
    ((2/9:Rat)+del82)*(1-8*eps82) > 2/9+del82/2 := by decide +kernel

theorem rouche_tilt_bound :
    (20/32:Rat)+151/32^2 < 1 := by decide +kernel

theorem derivative_errors :
    (128:Rat)+(1027:Rat)*eps82 < 129 ∧
    (2062:Rat)+134*eps82 < 2063 ∧
    (816:Rat)+2470*eps82 < 817 := by decide +kernel

theorem curvature_errors :
    (2063:Rat)+64*129 = 10319 ∧
    (817:Rat)+1037*129 = 134590 ∧
    10319*eps82 < 1 ∧
    (10319:Rat)*129+134590 < 1500000 := by decide +kernel

theorem large_curvature_coalescence :
    1/(5*eta82)-2 > 1/eps82^2 := by decide +kernel

theorem final_positive_margin :
    3*del82 - 1500000*eps82 > eta82/9 := by decide +kernel

#print axioms phase_secant_bound
#print axioms fourth_moment_bound
#print axioms average_curvature_contradiction
#print axioms coalescence_scaling_margin
#print axioms rouche_tilt_bound
#print axioms derivative_errors
#print axioms curvature_errors
#print axioms large_curvature_coalescence
#print axioms final_positive_margin
