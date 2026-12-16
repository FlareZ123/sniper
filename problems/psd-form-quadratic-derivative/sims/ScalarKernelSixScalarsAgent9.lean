import Std
namespace ScalarKernelSixAgent9
theorem denominator (u v : Rat) : 3*u*u+3*v*v-2*u*v = 2*u*u+2*v*v+(u-v)*(u-v) := by grind
theorem numerator3 (u v : Rat) : 3*u*u+v*v-2*u*v = 2*u*u+(u-v)*(u-v) := by grind
theorem numerator5 (u v : Rat) : u*u+3*v*v-2*u*v = 2*v*v+(u-v)*(u-v) := by grind
theorem cancelA (u v : Rat) : v*v*u + (-u*v)*v = 0 := by grind
theorem cancelB (u v : Rat) : (-u*v)*u + u*u*v = 0 := by grind
theorem scaled0 (u v : Rat) : (3*u*u+3*v*v-2*u*v)+3*v*v+3*u*u-2*u*v = 2*(3*u*u+3*v*v-2*u*v) := by grind
theorem scaled1 (u v : Rat) : (3*u*u+3*v*v-2*u*v)-v*v-u*u-2*u*v = 2*(u-v)*(u-v) := by grind
theorem scaled2 (u v : Rat) : (3*u*u+3*v*v-2*u*v)-v*v-u*u+6*u*v = 2*(u+v)*(u+v) := by grind
theorem scaled3 (u v : Rat) : (3*u*u+3*v*v-2*u*v)-v*v+3*u*u-2*u*v = 2*(3*u*u+v*v-2*u*v) := by grind
theorem scaled4 (u v : Rat) : (3*u*u+3*v*v-2*u*v)-v*v-u*u+2*u*v = 2*(u*u+v*v) := by grind
theorem scaled5 (u v : Rat) : (3*u*u+3*v*v-2*u*v)+3*v*v-u*u-2*u*v = 2*(u*u+3*v*v-2*u*v) := by grind
#print axioms denominator
#print axioms numerator3
#print axioms numerator5
#print axioms cancelA
#print axioms cancelB
#print axioms scaled0
#print axioms scaled1
#print axioms scaled2
#print axioms scaled3
#print axioms scaled4
#print axioms scaled5
end ScalarKernelSixAgent9
