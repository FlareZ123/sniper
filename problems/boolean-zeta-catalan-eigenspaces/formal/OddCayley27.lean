import Lean

namespace OddCayley27

-- All identities are over integers and do not use numerical eigenvalues.
theorem racah_detailed_balance (n x : Int) :
    (x+1)*(n-x)*(n+x+2)=(x+1)*((n+1)^2-(x+1)^2) := by grind

-- Cleared recurrence for the Racah difference operator, after factoring F_(a-1).
theorem racah_difference (n x a : Int) :
    a*((x+1)*(n-x)*(n+x+2)*(x+a)-x*((n+1)^2-x^2)*(x-a+1)) =
      (2*x+1)*(-a*(a+1)*(x*(x+1)-(a-1)*a)+a^2*(n-a+1)*(n+a+1)) := by grind

theorem racah_eigen_coefficient (i a : Int) :
    i*(i+1)-a*(a+1)=(i-a)*(i+a+1) := by grind

theorem factorial_step (n a : Int) :
    (n-a)*(n+a+2)=(n+1)^2-(a+1)^2 := by grind

theorem rising_factor (x a : Int) :
    x*(x+1)-a*(a-1)=(x-a+1)*(x+a) := by grind

theorem rising_forward (x a : Int) :
    (x+a+1)*(x+a)-(x-a+1)*(x+a)=2*a*(x+a) := by grind

theorem rising_backward (x a : Int) :
    (x-a)*(x-a+1)-(x-a+1)*(x+a)= -2*a*(x-a+1) := by grind

-- Single indexing scheme for all four parity/reversal cases.
theorem high_index (n p h0 h delta : Int)
    (hd : 2*h0=n+1-p+delta) :
    2*(h0+h)+p=n+1+delta+2*h ∧
      2*n+1-2*(h0+h)-p=n-delta-2*h := by omega

theorem low_index (n p h0 l delta : Int)
    (hd : 2*h0=n+1-p+delta) :
    2*(n+1-p-h0-l)+p=n+1-delta-2*l ∧
      2*n+1-2*(n+1-p-h0-l)-p=n+delta+2*l := by omega

theorem cross_index (n p h0 h l : Int) :
    (n+1-p-h0-l)+(h0+h)-(n+1-p)=h-l := by omega

theorem lower_block_zero (r i j h0 delta : Int)
    (hd : 2*h0=r+delta) (hdelta : delta≤1) (hi : i<h0) (hj : j<h0) :
    i+j-r<0 := by omega

-- Two distinct rational transformations have exactly the claimed Möbius
-- endpoints; these are cleared-denominator equalities.
theorem cayley_endpoint_three : (2:Int)*(3-1)=1*(3+1) := by decide

theorem cayley_endpoint_third : (2:Int)*(1-3)=(-1)*(1+3) := by decide

#print axioms racah_detailed_balance
#print axioms racah_difference
#print axioms racah_eigen_coefficient
#print axioms factorial_step
#print axioms rising_factor
#print axioms rising_forward
#print axioms rising_backward
#print axioms high_index
#print axioms low_index
#print axioms cross_index
#print axioms lower_block_zero
#print axioms cayley_endpoint_three
#print axioms cayley_endpoint_third

end OddCayley27
