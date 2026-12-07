import Lean

namespace DenseHalf

def C : Rat := 425/6498
def pstar : Rat := 25/57
def f (p h : Rat) : Rat := p*(1-p)/4 + h*p*p
def g (p rho : Rat) : Rat := p/2 - (1-rho/2)*p*p

-- All exact comparisons are evaluated by the kernel on integer cross-products.
theorem sharp_f : f pstar (1/50) = C := by decide +kernel
theorem sharp_g : g pstar (2/5) = C := by decide +kernel
theorem low_f : f (5/12) (27/1024) < C - 1/20000 := by rw [Rat.lt_iff]; decide +kernel
theorem low_g : g (5/12) (10/29) < C - 1/20000 := by rw [Rat.lt_iff]; decide +kernel
theorem large_f : f (71/100) (27/1024) < C - 1/20000 := by rw [Rat.lt_iff]; decide +kernel
theorem boundary_A : (609/10000 : Rat) + (71/100)*(71/100)/125 < C - 1/20000 := by rw [Rat.lt_iff]; decide +kernel
theorem boundary_B : (3/80 : Rat) + (71/100)*(71/100)/125 < C - 1/20000 := by rw [Rat.lt_iff]; decide +kernel
theorem independent_boundary : (1/16 : Rat) < C - 1/20000 := by rw [Rat.lt_iff]; decide +kernel
theorem t_interval1 : (9/400 : Rat)*(19/50)/(32/25) < 1/125 := by rw [Rat.lt_iff]; decide +kernel
theorem t_interval2 : (1/50 : Rat)*(2/5)/(9/8) < 1/125 := by rw [Rat.lt_iff]; decide +kernel
theorem t_interval3 : (1/80 : Rat)*(21/50)/(49/50) < 1/125 := by rw [Rat.lt_iff]; decide +kernel
theorem f_slope : (1/25 : Rat) < 1/4 - (23/50)*pstar := by rw [Rat.lt_iff]; decide +kernel
theorem g_slope : (1/5 : Rat) < (8/5)*pstar - 1/2 := by rw [Rat.lt_iff]; decide +kernel
theorem p_lower : (2/5 : Rat) < pstar - 25/20000 := by rw [Rat.lt_iff]; decide +kernel
theorem delta_constant : (17/2 : Rat) / ((2/5)*(2/5)/2) < 110 := by rw [Rat.lt_iff]; decide +kernel

#print axioms sharp_f
#print axioms sharp_g
#print axioms low_f
#print axioms low_g
#print axioms large_f
#print axioms boundary_A
#print axioms boundary_B
#print axioms independent_boundary
#print axioms t_interval1
#print axioms t_interval2
#print axioms t_interval3
#print axioms f_slope
#print axioms g_slope
#print axioms p_lower
#print axioms delta_constant
end DenseHalf
