import Std

set_option warningAsError true

namespace CardioidMonodromy55

-- p = -mu/(d+mu) gives the intended multiplier, after clearing denominators.
theorem multiplier_identity (d mu p : Rat) (h : (d+mu)*p = -mu) :
    mu*(1+p) = -d*p := by grind

-- If r = (v-p)/(v+1+p), recover the signed displacement.
theorem defect_inversion (p v r : Rat) (h : v-p = r*(v+1+p)) :
    (v-p)*(1-r) = (1+2*p)*r := by grind

-- Commutation with the multiplier: coefficient of w^(k+1).
theorem commutation_coefficient (mu muk B : Rat) (h : mu*B = B*mu*muk)
    (hm : mu != 0) (hB : B != 0) : muk = 1 := by
  grind

-- Write x^k as u and let B be the first nonlinear coefficient.
-- At a double root of C+l*eta*x+B*x*u, eliminate eta.
theorem critical_elimination (C l eta B x u k : Rat)
    (hP : C+l*eta*x+B*x*u=0)
    (hD : l*eta+(k+1)*B*u=0) : C=k*B*x*u := by grind

-- Critical ray reduction, after multiplying through by k.
theorem critical_ray (k r v w : Rat) :
    k-(k+1)*r*v+w = w-(k+1)*r*v+k := by grind

-- The exact homogeneous-to-chromatic parameter substitution, basic factors.
theorem chromatic_parameter (q mu d : Rat) (h : (q-1)*mu = -d) :
    (q-2)*mu = -(d+mu) := by grind

#print axioms multiplier_identity
#print axioms defect_inversion
#print axioms commutation_coefficient
#print axioms critical_elimination
#print axioms critical_ray
#print axioms chromatic_parameter

end CardioidMonodromy55
