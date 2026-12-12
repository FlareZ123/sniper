import Std
namespace JacobiCritical42

def a : Rat := 5/6

def lo : Rat := 57/50

def hi : Rat := 23/20

def term (c x : Rat) (n : Nat) : Rat :=
  (List.range n).foldl (fun p j => p * (-x) / ((j+1 : Nat) * (c+j))) 1

def psum (c x : Rat) (n : Nat) : Rat :=
  (List.range (n+1)).foldl (fun p j => p+term c x j) 0

-- Alternating-series lower at 57/50 and upper at 23/20.
theorem lower_root : psum a lo 3 > 0 := by decide +kernel
theorem upper_root : psum a hi 4 < 0 := by decide +kernel
theorem derivative_positive : 1-hi/(a+1)>0 := by decide +kernel
theorem ratio_bound : hi/(2*(a+1))<1 := by decide +kernel

def kUpper : Rat := hi/a *
  (1-lo/(a+1)+hi^2/(2*(a+1)*(a+2))
  -lo^3/(6*(a+1)*(a+2)*(a+3))
  +hi^4/(24*(a+1)*(a+2)*(a+3)*(a+4)))

theorem k_bound : kUpper < 69/100 := by decide +kernel
-- With b=5/4, s=1/12 and pi>157/50 the amplitude is too small.
theorem amplitude : (2*(a+5/4-2))*(69/100) < (157/50 : Rat)/27 := by decide +kernel
-- Verify this point passes the earlier product and square-trace necessary tests.
theorem product : a*(5/4)>1 := by decide +kernel
theorem traceA : (3*(5/4 : Rat)^2-5/4)/4 > 1/(a^2*(a+1)) := by decide +kernel
theorem traceB : (3*a^2-a)/4 > 1/((5/4 : Rat)^2*(5/4+1)) := by decide +kernel
#print axioms lower_root
#print axioms upper_root
#print axioms derivative_positive
#print axioms ratio_bound
#print axioms k_bound
#print axioms amplitude
#print axioms product
#print axioms traceA
#print axioms traceB
end JacobiCritical42
