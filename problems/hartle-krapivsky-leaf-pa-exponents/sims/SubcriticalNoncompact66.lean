import Std

set_option warningAsError true

namespace SubcriticalNoncompact66

-- Scalar algebra only. The spectral, saddle and probability proofs are analytic.
theorem edge_distance (a h : Rat) (hh : h = a-1) (ha : a != 0) :
    ((a+1)/2)^2/a = 1+h^2/(4*a) := by grind

theorem factored_boundary (a c y w : Rat) (ha : a != 0) (hy : y != 0) :
    c-y*(c*c+w*w)/a = y/a*(c*(a/y-c)-w*w) := by grind

theorem root_square_difference (a : Rat) :
    ((a+1)/2)^2-((a-1)/2)^2 = a := by grind

theorem log_q_variance (a h : Rat) (hh : h = a-1) (hn : h != 0) :
    1/h+1/h^2+2*a/h^3 = a*(a+1)/h^3 := by grind

theorem spectral_phase_derivative (a mu y d w : Rat) :
    (-mu)*(a/(y*y*(d*d+w*w))) = -a*mu/(y*y*(d*d+w*w)) := by grind

#print axioms edge_distance
#print axioms factored_boundary
#print axioms root_square_difference
#print axioms log_q_variance
#print axioms spectral_phase_derivative
end SubcriticalNoncompact66
