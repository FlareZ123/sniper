import Std
namespace EllipseCrossing10

-- All numbers here are rational and checked by the kernel.
theorem second_q_bounds :
    let r : Rat := 9/20
    (1+3*r*r)/(2*(1-r*r)^3) < 2 /\
    (1/2 : Rat)+r*r*(1+r*r)/(1-r*r)^3 < 1 := by decide +kernel

theorem fourth_degree_tail : ((122 : Rat)^4/121^4)*(9/16)<1 := by decide +kernel
theorem geometric_second_tail_coefficient (n k : Rat) :
    (n+2*k)*(n+2*k-1)=n*(n-1)+(4*n-2)*k+4*k*k := by grind

-- The first two Fourier terms are h_1=5r/2+O(r^3),
-- h_2=111r^2/40+O(r^4); h_rr(0,0)=-111/10.
theorem circle_coefficients :
    (15:Rat)/3/2=5/2 /\
    (63:Rat)/15/8 + (63:Rat)/35/2*(5/2)=111/40 /\
    (4:Rat)*(111/40)=111/10 /\
    (111:Rat)/10/5=111/50 /\
    (111:Rat)/20/5=111/100 := by decide +kernel

-- Scalar algebra behind the exact second derivative residual identity.
theorem second_residual_identity (A Ap App e ep epp Rpp : Rat)
    (h : Rpp=App*e+2*Ap*ep+A*epp) : A*epp=Rpp-2*Ap*ep-App*e := by grind

theorem instantaneous_crossing_slope (hrz hrr : Rat)
    (hz : 0 < hrz) (hrrneg : hrr < 0) : 0 < -hrr/hrz := by
  apply (Rat.lt_div_iff hz).2
  grind

theorem pair_crossing_slopes (D u v : Rat)
    (hD : 0 < D) (hu : 0 < u) (hv : v < 0) :
    0 < u/D /\ 0 < -v/D := by
  constructor
  · apply (Rat.lt_div_iff hD).2
    grind
  · apply (Rat.lt_div_iff hD).2
    grind

-- At a density equality h1=h2=h>0, the positive derivative of the ratio
-- gives the positive spatial derivative of their difference.
theorem crossing_derivative_transfer (h dz1 dz2 : Rat)
    (hh : 0 < h) (hd : 0 < h*dz2-h*dz1) : 0 < dz2-dz1 := by
  have ht : 0 < h*(dz2-dz1) := by grind
  exact (Rat.mul_lt_mul_left hh).1 (by simpa using ht)

#print axioms second_q_bounds
#print axioms fourth_degree_tail
#print axioms geometric_second_tail_coefficient
#print axioms circle_coefficients
#print axioms second_residual_identity
#print axioms instantaneous_crossing_slope
#print axioms pair_crossing_slopes
#print axioms crossing_derivative_transfer
end EllipseCrossing10
