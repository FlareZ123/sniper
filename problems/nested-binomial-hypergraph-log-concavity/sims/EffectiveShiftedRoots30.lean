import Std

set_option maxHeartbeats 0

-- Exact scalar core of the effective gamma-Laplace argument. The complex
-- analytic, Gamma-integral and sign-count arguments remain in the manuscript.
theorem square_at_least_sixteen (t : Nat) (ht : 4 <= t) : 16 <= t*t := by
  exact Nat.mul_le_mul ht ht

theorem log_disk_bounds (t : Nat) (ht : 4 <= t) :
    25*8*t*t + 24*625 <= 24*8*6*t*t ∧
    49*8*t*t + 24*2401 <= 24*8*21*t*t ∧
    25*t*t + 6*1250 <= 6*83*t*t := by
  have h := square_at_least_sixteen t ht
  have e1 : 25*8*t*t = (25*8)*(t*t) := by grind
  have e2 : 24*8*6*t*t = (24*8*6)*(t*t) := by grind
  have e3 : 49*8*t*t = (49*8)*(t*t) := by grind
  have e4 : 24*8*21*t*t = (24*8*21)*(t*t) := by grind
  have e5 : 25*t*t = 25*(t*t) := by grind
  have e6 : 6*83*t*t = (6*83)*(t*t) := by grind
  rw [e1,e2,e3,e4,e5,e6]
  omega

theorem quartic_root_bound (u j : Int) :
    (u^2-1)*(u^2-9)-384*j = u^4-10*u^2+9-384*j := by grind

theorem root_radius_constants :
    (35 : Nat)^4 < 6400*4^4 ∧ 9*100 < 13*70 ∧
    35*100 < 13*288 ∧ 13*200 + 5*100 < 16*200 := by decide +kernel

theorem gamma_tail_endpoint :
    (11*273 : Nat)*100 < 4*1000*99 ∧
    9*(360000+273^2)*100^2 < 4*1000^2*99^2 := by decide +kernel

theorem exp08_upper :
    -- Taylor through degree 3 plus geometric majorant beginning at degree 4.
    -- 1+4/5+8/25+32/375 + (32/1875)/(1-4/25) < 9/4.
    (375 + 300 + 120 + 32 : Nat)*4*1575 + 32*4*375 < 9*375*1575 := by decide +kernel

theorem derivative_bounds :
    (1717 : Nat)*50 < 9*9600 ∧
    14739*5 < 9*8192 ∧
    99*100 = 2*50*99 ∧
    2688 < 23*121 := by decide +kernel

theorem first_pole_real_margin :
    (23 : Nat)*65^2*50 < 11*2*12^2*100*16 ∧
    39*119*100 > 31*50*288 := by decide +kernel

theorem near_pole_exponent :
    (2075 : Nat)*25 < 36*100*16 ∧
    (25*200*10 - 9*162*10 : Nat) > 162*200 := by decide +kernel

theorem quadratic_spacing (l : Nat) (hl : 1 <= l) : 4*l <= l*(l+1)+2 := by
  cases l with
  | zero => omega
  | succ k =>
    cases k with
    | zero => decide +kernel
    | succ k =>
      have h : (k+2)*(k+3)+2 = 4*(k+2)+k*(k+1) := by grind
      change 4*(k+2) <= (k+2)*(k+3)+2
      rw [h]
      omega

theorem far_pole_bounds :
    (8*125 - 42*21 : Nat)*25 > 21*125 ∧
    143*25600*5 < 3*250*25599 := by decide +kernel

theorem extreme_curvature (d : Nat) (hd : 21 <= d) : 7*(2*d+3) <= 15*d := by omega

theorem extreme_taylor : (6000 + 4200 + 1470 + 343 : Nat) > 2*6000 := by decide +kernel

theorem seam_identity (m a : Int) : m*(a+1)-(m+1)*a=m-a := by grind

theorem binomial_curvature (n t : Int) :
    (n+t)*(n+1)-n*(n+t+1)=t := by grind

#print axioms square_at_least_sixteen
#print axioms log_disk_bounds
#print axioms quartic_root_bound
#print axioms root_radius_constants
#print axioms gamma_tail_endpoint
#print axioms exp08_upper
#print axioms derivative_bounds
#print axioms first_pole_real_margin
#print axioms near_pole_exponent
#print axioms quadratic_spacing
#print axioms far_pole_bounds
#print axioms extreme_curvature
#print axioms extreme_taylor
#print axioms seam_identity
#print axioms binomial_curvature
