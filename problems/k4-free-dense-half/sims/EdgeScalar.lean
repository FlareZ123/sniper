import Lean
namespace EdgeScalar

theorem endpoint_low :
  6498 * (256*4176*10000 - 229*4176^2 : Nat) < 425*1024*10000^2 := by decide

theorem endpoint_high :
  6498 * (10000^2*4617 - (20000-4477)*4617^2 : Nat) < 425*2*10000^3 := by decide

theorem endpoint_high_derivative :
  10000^2 < 2*(20000-4477)*4617 := by decide

theorem constant_margin : (6498 : Nat) < 425*16 := by decide
#print axioms endpoint_low
#print axioms endpoint_high
#print axioms endpoint_high_derivative
#print axioms constant_margin
end EdgeScalar
