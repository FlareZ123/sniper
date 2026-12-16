import Std

/- Scalar algebra and rational interval constants for the universal
   two-support exclusion. The polynomial multiplicity and infinite-tail
   arguments are in the written theorem. -/
namespace DesaiTwoSupportUniversalAgent2

def alpha (e r : Rat) := -e*e/8+e/8+r/6-1/12
def beta (e r b : Rat) := 3*e^3/8-5*e^2/8+e+b-2*r/3+1/6

theorem quadratic_remainder (e r b : Rat) :
    beta e r b = (-3*e+2)*alpha e r + (r+1)*e/2+b-r+1/3 := by
  unfold beta alpha; grind

theorem irreducible_exception (r b : Rat)
    (h1 : (r+1)/2=0) (h0 : b-r+1/3=0) :
    r = -1 ∧ b = -4/3 := by grind

theorem double_root_exception (r : Rat) (hr : 48*r-15=0) : r=5/16 := by grind

theorem alpha_root_factor (beta T : Rat) :
    beta/108*T*T+beta*beta/18*T=beta*T*(T+6*beta)/108 := by grind

theorem slope_equivalence (a4 a5 d4 d5 k j w4 w5 : Rat)
    (h4 : w4=2*k*a4+j*d4) (h5 : w5=2*k*a5+j*d5)
    (h : -10*a4+a5=486) :
    -10*w4+w5-972*k=j*(-10*d4+d5) := by grind

theorem split_resultant (a b c u v t : Rat)
    (hf : c*t*t+b*t+a=0) (hr : u*t+v=0) :
    c*v*v-b*u*v+a*u*u=0 := by grind

theorem split_offset (t : Rat) : alpha t ((3*t*t-3*t+2)/4)=0 := by
  unfold alpha; grind

theorem split_q (t d b : Rat) :
    24*beta (1-t) ((3*t*t-3*t+2)/4) (b+d*((3*t*t-3*t+2)/4))
      = -9*t^3+18*d*t*t-(18*d+9)*t+24*b+12*d+14 := by
  unfold beta; grind

theorem split_e (t d b : Rat) :
    8*(9/8*(1-2*t)^2*(1/3+t-2*d)
       +6*beta (1-t) ((3*t*t-3*t+2)/4) (b+d*((3*t*t-3*t+2)/4)))
      = 18*t^3-(36*d+24)*t*t+(36*d-21)*t+48*b+6*d+31 := by
  unfold beta; grind

theorem geometric_decrease : (9/8:Rat)^4<2 := by grind

theorem gap_bound : (64:Rat)*(1+81/128)*(8/256)<5 := by grind

theorem denominator_bound :
    (3-1/8:Rat)*(1-1/256)^2*(3-1/8-(3+1/8)/256)>25/4 := by grind

theorem numerator_bound :
    (162:Rat)*(1+1/256)+(21*(1/256)^2+6/256+123)/8+30*(1+1/256)/64+5*(1+1/256)^2/512<200 := by grind

theorem large_r_cutoff : 3*(10:Rat)^2/2^10 < 5/16 := by grind

theorem large_b_numerator :
    (1:Rat)+4/256+(1/256)^2+(1/4)*(1+(1/256)^2)+(1+1/256)^2/64<4/3 := by grind

theorem large_b_denominator : (8:Rat)*(1-1/256)^3*(1-2/256)>6 := by grind

end DesaiTwoSupportUniversalAgent2
#print axioms DesaiTwoSupportUniversalAgent2.quadratic_remainder
#print axioms DesaiTwoSupportUniversalAgent2.irreducible_exception
#print axioms DesaiTwoSupportUniversalAgent2.double_root_exception
#print axioms DesaiTwoSupportUniversalAgent2.alpha_root_factor
#print axioms DesaiTwoSupportUniversalAgent2.slope_equivalence
#print axioms DesaiTwoSupportUniversalAgent2.split_resultant
#print axioms DesaiTwoSupportUniversalAgent2.split_offset
#print axioms DesaiTwoSupportUniversalAgent2.split_q
#print axioms DesaiTwoSupportUniversalAgent2.split_e
#print axioms DesaiTwoSupportUniversalAgent2.geometric_decrease
#print axioms DesaiTwoSupportUniversalAgent2.gap_bound
#print axioms DesaiTwoSupportUniversalAgent2.denominator_bound
#print axioms DesaiTwoSupportUniversalAgent2.numerator_bound
#print axioms DesaiTwoSupportUniversalAgent2.large_r_cutoff
#print axioms DesaiTwoSupportUniversalAgent2.large_b_numerator
#print axioms DesaiTwoSupportUniversalAgent2.large_b_denominator
