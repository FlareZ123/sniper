import Std
namespace SymmetricFullMiddleWedge61

theorem two_power_capacity (k : Nat) : k+1 ≤ 2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
      simp only [Nat.pow_succ, Nat.succ_eq_add_one]
      omega

theorem six_power_capacity (k : Nat) : (k+1)^2*(k+2) ≤ 2*6^k := by
  induction k with
  | zero => decide
  | succ k ih =>
      have hid : 6*((k+1)^2*(k+2)) =
          (k+2)^2*(k+3)+(k+2)*k*(5*k+7) := by grind
      have hs : (k+2)^2*(k+3) ≤ 6*((k+1)^2*(k+2)) := by omega
      have hm := Nat.mul_le_mul_left 6 ih
      have ht := Nat.le_trans hs hm
      simpa only [Nat.pow_succ, Nat.succ_eq_add_one, Nat.add_assoc,
        Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using ht

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_constants :
    (958/64-1 : Rat)>12 ∧ (127/1915 : Rat)<1/10 ∧
    (((39/10)^2-2)/2 : Rat)>5 ∧
    (1000*1916^2 : Nat)<2*6^127 ∧
    (9/4 : Rat)<6^63 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem multiplier_bounds :
    (2/(2-1/320)^3 : Rat)<13/50 ∧
    (641/640 : Rat)*(13/50)^2/4<9/500 ∧
    (1/(3-2/320)^4 : Rat)<3/200 ∧
    (1/(3-2/320-1/640) : Rat)<8/23 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem kernel_bounds :
    (1+1/640^2+2*(641/640)/1915^2 : Rat)<101/100 ∧
    (3*(641/640) : Rat)<31/10 ∧
    (2*(641/640) : Rat)<21/10 ∧
    (2+1/320 : Rat)<21/10 ∧
    (1-2/320-3*(641/640)/1915 : Rat)>0 ∧
    (3-1/320-(1/320)^2-4*(641/640)/1915 : Rat)>0 ∧
    (1-1/320-(1/320)^2-6*(641/640)/1915 : Rat)>9/10 ∧
    (1-2/320-2/1915 : Rat)>9/10 ∧
    (1+(641/640)/1915^2 : Rat)<101/100 ∧
    (641/640 : Rat)<21/20 ∧
    (2-2/320-(1/320)^2-2*(641/640)/1915 : Rat)>0 ∧
    (2-2/320-(2+1/320)/1915 : Rat)>0 ∧
    (5-8/320-3/640 : Rat)>0 ∧
    (1-12/320-6*(1/320)^2-30*(641/640)/1915 : Rat)>0 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem positive_reserves :
    (9/500 : Rat)*2*3*(21/10)<3/10 ∧
    (1/2-1/3200-17/150 : Rat)>1/3 ∧
    (15/23-(7/25)*(8/23)/1000 : Rat)>3/5 ∧
    (1-7/125-83/300 : Rat)>3/5 ∧
    (9/40-(4/25+19/100)/3 : Rat)>1/10 := by decide +kernel

theorem cross_kernel (m r t s : Rat) :
    (2*m-r+2)*(m+1)*t*(t+s)-m*(m+1)*(t+s)*(t-2*s)
      +(r-1)*(m+1)*t*(t-2*s)-(r-1)*(2*m-r+2)*t*(t-s) =
      (m^2-2*m*r+4*m+r^2-3*r+3)*t^2
      +(3*m^2-m*r+5*m-r^2+2)*t*s+2*m*(m+1)*s^2 := by grind

theorem square_kernel (m r t s : Rat) :
    (2*m-r+2)*(t+s)-(r-1)*(t-2*s) =
      (2*m-2*r+3)*t+(2*m+r)*s := by grind

theorem last_kernel (m r t s : Rat) :
    m*(m+1)*(t+s)^2-2*(r-1)*(m+1)*t*(t+s)+(r-1)^2*t*(t-s) =
      (m^2-2*m*r+3*m+r^2-4*r+3)*t^2
      +(2*m^2-2*m*r+4*m-r^2+1)*t*s+m*(m+1)*s^2 := by grind

theorem quartic_kernel (m r A : Rat) :
    6*((2*m^2-2*m*r+4*m-r^2+1)*A-2*m*(m+1))
      -(11*A+18)*m*(m+1) =
      A*(m^2-12*m*r+13*m-6*r^2+6)-30*m*(m+1) := by grind

end SymmetricFullMiddleWedge61
#print axioms SymmetricFullMiddleWedge61.two_power_capacity
#print axioms SymmetricFullMiddleWedge61.six_power_capacity
#print axioms SymmetricFullMiddleWedge61.root_constants
#print axioms SymmetricFullMiddleWedge61.multiplier_bounds
#print axioms SymmetricFullMiddleWedge61.kernel_bounds
#print axioms SymmetricFullMiddleWedge61.positive_reserves
#print axioms SymmetricFullMiddleWedge61.cross_kernel
#print axioms SymmetricFullMiddleWedge61.square_kernel
#print axioms SymmetricFullMiddleWedge61.last_kernel
#print axioms SymmetricFullMiddleWedge61.quartic_kernel
