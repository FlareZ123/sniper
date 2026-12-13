import Std

set_option warningAsError true

namespace LeafExtrema66

-- Algebra for the exact activation clock. Probability and asymptotic arguments
-- in the manuscript are not kernel-formalized.
theorem normalizer_product (a b : Rat) (h : b*b-b-a*a=0) :
    (b-a)*(b+a)=b := by grind

theorem activation_equilibrium (a b : Rat) (h : b*b-b-a*a=0) :
    b*(1-(b-a))=a*(b-a) := by grind

theorem leaf_fraction (a b : Rat) (h : b*b-b-a*a=0) :
    (1-(b-a))*(a+b)=a := by grind

theorem population_characteristic (a x : Rat) :
    (x-a)*(x-1+a)-a=x*x-x-a*a := by grind

theorem conditional_square (e d n : Rat) :
    ((n+1)*e+d)^2 = (n+1)^2*e^2+2*(n+1)*e*d+d^2 := by grind

theorem clock_contraction_telescopes (m n : Rat) :
    (n+1-2)*m*(m-1)*n*(n+1)=
      m*(m-1)*(n+1)*n*(n-1) := by grind

theorem poisson_zero_factor (p : Rat) (hp : 0 <= p)  :
    (1-p)*(1+p)<=1 := by
  have hsq : 0 <= p*p := Rat.mul_nonneg hp hp
  grind

theorem critical_leaf_scale (b t : Rat) :
    4*b*(b*t*t/4)=b^2*t^2 := by grind

#print axioms normalizer_product
#print axioms activation_equilibrium
#print axioms leaf_fraction
#print axioms population_characteristic
#print axioms conditional_square
#print axioms clock_contraction_telescopes
#print axioms poisson_zero_factor
#print axioms critical_leaf_scale
end LeafExtrema66
