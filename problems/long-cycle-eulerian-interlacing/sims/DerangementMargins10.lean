import Std

namespace DerangementMargins10

-- Pure rational scalar inequalities for the analytic proof; not complex analysis.
private def v : Rat := 4/5
private def V : Rat := 9/10
private def m : Nat := 128
private def n : Nat := 129
private def CUpper (y : Rat) : Rat :=
  ((List.range 99).foldl (fun s i => s + y^(i+1)/((i+2 : Nat) : Rat)) 0) +
  y^100/(101*(1-y))
private def EUpper (x : Rat) : Rat := (1-x/256)^(-256 : Int)

set_option maxHeartbeats 0 in
theorem logarithmic_majorants : CUpper v < 102/100 ∧ CUpper V < 16/10 := by decide +kernel
set_option maxHeartbeats 0 in
theorem exponential_majorants : EUpper (102/100) < 14/5 ∧ EUpper (16/10) < 5 ∧ EUpper (1/2) < 5/3 := by decide +kernel

theorem coefficient_mass : (3/2:Rat)*(9/5)+3*(8/9:Rat)^64*4 < 3 := by decide +kernel

theorem central_cancellation : 3*((10/7:Rat)*(4/3)*(2/25)+1/1000) < 4/5 := by decide +kernel

theorem leading_normalization : (3:Rat)/(1*2*3*4*5*6*7) < 1/1000 := by decide +kernel

-- f* truncation and the polynomial derivative for real q >= n.
theorem reverse_remainder : (3:Rat)*129*131/(2:Rat)^130 < 1/1000 ∧
  (130:Rat)*132 < 2*129*131 := by decide +kernel

theorem distant_derivative : 3/((4/5:Rat)*129)^2 < 1/1000 ∧
  2/((4/5:Rat)*129) < 1 := by decide +kernel

-- Both continuous-model derivative bounds survive normalization by p/e^-1
-- and a two-endpoint truncation error at most 2/1000.
theorem forward_increments : (3/5:Rat)/(1001/1000) > 1/2 ∧
  (3/2:Rat)/(999/1000) < 3 ∧
  (71/72:Rat)/(1001/1000) > 9/10 ∧
  (13/12:Rat)/(999/1000) < 11/10 := by decide +kernel

theorem reverse_increments : (2/3:Rat)/(1001/1000)-2/1000 > 1/2 ∧
  (4/3:Rat)/(999/1000)+2/1000 < 3 ∧
  (1-((2/3:Rat)+1/4)/16-1/(6*64))/(1001/1000)-2/1000 > 9/10 ∧
  (15/14:Rat)/(999/1000)+2/1000 < 11/10 := by decide +kernel

theorem alphabet_one : (16/9:Rat)-1/1000 > 1/2 ∧
  (8/3:Rat)+1/1000 < 3 ∧ (2/9:Rat)-1/1000 > 1/5 ∧
  (1/3:Rat)+1/1000 < 1/2 := by decide +kernel

private def r : Rat := (7/8:Rat)^128
-- sum_{j>=1}(j+1) r^j and sum_{j>=1}(j+2) r^j.
private def tail1 (x : Rat) : Rat := x/(1-x)^2+x/(1-x)
private def tail2 (x : Rat) : Rat := x/(1-x)^2+2*x/(1-x)

theorem exceptional_tail : (3:Rat)/4 < (7/8:Rat)^2 ∧ 0 < r ∧ r < 1 ∧
  3*tail1 r < 1/5 ∧ tail1 r < 1/2 ∧
  3*r+3*tail2 r < 1 ∧ 2*r+tail1 r < 1 := by decide +kernel

#print axioms logarithmic_majorants
#print axioms exponential_majorants
#print axioms coefficient_mass
#print axioms central_cancellation
#print axioms leading_normalization
#print axioms reverse_remainder
#print axioms distant_derivative
#print axioms forward_increments
#print axioms reverse_increments
#print axioms alphabet_one
#print axioms exceptional_tail

end DerangementMargins10
