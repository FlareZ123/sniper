import Std.Tactic
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace AbelianPoisson78

-- U and V are the two (unnormalized) Bregman laws. Clearing the
-- positive marginal mass shows their difference is f''-(f')^2/f.
theorem marginal_gap_num (f g h : Rat) :
    f*(h+2*g+f)-(g+f)^2 = f*h-g^2 := by grind

-- At the identity, the squared convolution generator has coefficient
-- (nu*nu)(0)+1 because nu(0)=0.
theorem identity_coeff (a b : Rat) (hb : b=0) : a-2*b+1=a+1 := by grind

-- Total variation of a signed mass of total zero is twice its positive part.
theorem abs_sum_zero (pos neg : Rat) (h : pos-neg=0) : pos+neg=2*pos := by grind

-- The exact identity behind the Hellinger/Cauchy bound.
theorem diff_squares (u v : Rat) : (u-v)*(u+v)=u^2-v^2 := by grind

theorem hellinger_sum_bound (u v : Rat) :
    2*(u^2+v^2)-(u+v)^2=(u-v)^2 := by grind

-- General threshold proof: multiply by the positive denominators.
-- D >= I^2/[2(1+I)] or D >= (2r-I)^2/[2(2+I)].
-- At threshold I=0.9 r, 0<r<=1, these rational coefficients suffice.
theorem threshold_low_const : (11/10:Rat)^2 / (2*(2+9/10)) = 121/580 := by decide +kernel
theorem threshold_high_const : (9/10:Rat)^2 / (2*(1+9/10)) = 81/380 := by decide +kernel
theorem threshold_low_margin : (121/580:Rat)>1/5 := by decide +kernel
theorem threshold_high_margin : (81/380:Rat)>1/5 := by decide +kernel

-- Polynomial torsion-free bound: e<11/4 and e>2 give e^-4/[2(1+e^-2)]>1/150.
theorem exp_upper_gate : (1+1+1/2+1/6+5/96:Rat)<11/4 := by decide +kernel
theorem free_margin : ((4/11:Rat)^4)/(2*(1+1/4))>1/150 := by decide +kernel
theorem small_time_free_margin : 16*(4/11:Rat)^4/5>1/150 := by decide +kernel

-- Scaled p derivative from t=np/q; clearing denominators.
theorem chain_pq (p n t q : Rat) (ht : t*q=n*p) :
    p*q*n^2 = n*t*q^2 := by grind

-- Poisson score numerator, with k integer in the analytic application.
theorem poisson_score (k t : Rat) : (k-t)^2-k=k*(k-1)-2*t*k+t^2 := by grind

-- For K~Poisson(t), use E K=t, E K^2=t^2+t,
-- E K^3=t^3+3t^2+t, E K^4=t^4+6t^3+7t^2+t.
theorem score_fourth_moment (t : Rat) :
  (t^4+6*t^3+7*t^2+t)-4*t*(t^3+3*t^2+t)+6*t^2*(t^2+t)-4*t^3*t+t^4
    =3*t^2+t := by grind

theorem second_score_square_moment (t : Rat) :
  (t^4+6*t^3+7*t^2+t)-(4*t+2)*(t^3+3*t^2+t)+(6*t^2+4*t+1)*(t^2+t)
     -(4*t^3+2*t^2)*t+t^4=2*t^2 := by grind

#print axioms marginal_gap_num
#print axioms identity_coeff
#print axioms abs_sum_zero
#print axioms diff_squares
#print axioms hellinger_sum_bound
#print axioms threshold_low_const
#print axioms threshold_high_const
#print axioms threshold_low_margin
#print axioms threshold_high_margin
#print axioms exp_upper_gate
#print axioms free_margin
#print axioms small_time_free_margin
#print axioms chain_pq
#print axioms poisson_score
#print axioms score_fourth_moment
#print axioms second_score_square_moment
end AbelianPoisson78
